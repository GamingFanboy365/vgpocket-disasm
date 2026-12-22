; Road Works -- bank $17C, file $2F8000-$2F9FFF, CPU $A000-$BFFF
; code 6472 bytes, CPU data 99, graphics 0, untouched 1752
.segment "BANK_17C"

; data region $2F8000-$2F8000 (unused): bank 17C $A000: bank number byte $04 (Road Works numbers its banks 0-7 and stores the number itself, e.g. LDA #$04 / STA AddrA000Bank at $D933 maps this bank); nothing reads the byte
    .byte $04
B17C_A001:
    .byte $80
B17C_A002:
    .byte $03
B17C_A003:
    .byte $86
B17C_A004:
    .byte $03
B17C_A005:
    .byte $8C
B17C_A006:
    .byte $03
B17C_A007:
    .byte $92
B17C_A008:
    .byte $03
B17C_A009:
    .byte $14
B17C_A00A:
    .byte $00
B17C_A00B:
    .byte $16
B17C_A00C:
    .byte $00
B17C_A00D:
    .byte $18
B17C_A00E:
    .byte $00
B17C_A00F:
    .byte $1A
B17C_A010:
    .byte $00
B17C_A011:
    .byte $1C
B17C_A012:
    .byte $00
B17C_A013:
    .byte $1E
B17C_A014:
    .byte $00,$6C,$00
B17C_A017:
    .byte $98
B17C_A018:
    .byte $03
B17C_A019:
    .byte $22
B17C_A01A:
    .byte $03
B17C_A01B:
    .byte $26
B17C_A01C:
    .byte $03
B17C_A01D:
    .byte $2A
B17C_A01E:
    .byte $03
B17C_A01F:
    .byte $2E
B17C_A020:
    .byte $03
B17C_A021:
    .byte $32
B17C_A022:
    .byte $03
B17C_A023:
    .byte $36
B17C_A024:
    .byte $03
B17C_A025:
    .byte $3A
B17C_A026:
    .byte $03
; data region $2F8027-$2F8028 (unused): bank 17C $A027-$A028: the word $033A again, the same as the word $A025 before it (read at $B9BF/$B9C4); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $3A,$03
B17C_A029:
    .byte $0A
B17C_A02A:
    .byte $00
; data region $2F802B-$2F803F (unused): bank 17C $A02B-$A03F: the words $000B-$0013 that continue the word $000A at $A029 (the base for the piece count digits), then $0000 and an $FF end byte: a list of the digit numbers that the code computes instead as $A029 plus PieceCounts ($ADC9-$ADCD, $ADDC-$ADE0); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $0B,$00,$0C,$00,$0D,$00,$0E,$00,$0F,$00,$10,$00,$11,$00,$12,$00
    .byte $13,$00,$00,$00,$FF
B17C_A040:
    .byte $9A
B17C_A041:
    .byte $03
; data region $2F8042-$2F8042 (unused): bank 17C $A042: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A043:
    .byte $9C
B17C_A044:
    .byte $03
; data region $2F8045-$2F8045 (unused): bank 17C $A045: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A046:
    .byte $9E
B17C_A047:
    .byte $03
; data region $2F8048-$2F8048 (unused): bank 17C $A048: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A049:
    .byte $22
B17C_A04A:
    .byte $02
; data region $2F804B-$2F804B (unused): bank 17C $A04B: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A04C:
    .byte $A2
B17C_A04D:
    .byte $02
; data region $2F804E-$2F804E (unused): bank 17C $A04E: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A04F:
    .byte $62
B17C_A050:
    .byte $01
B17C_A051:
    .byte $63
B17C_A052:
    .byte $01
B17C_A053:
    .byte $65
B17C_A054:
    .byte $01
B17C_A055:
    .byte $66
B17C_A056:
    .byte $01
; data region $2F8057-$2F8057 (unused): bank 17C $A057: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A058:
    .byte $E2
B17C_A059:
    .byte $01
B17C_A05A:
    .byte $E3
B17C_A05B:
    .byte $01
B17C_A05C:
    .byte $E4
B17C_A05D:
    .byte $01
B17C_A05E:
    .byte $E5
B17C_A05F:
    .byte $01
B17C_A060:
    .byte $E6
B17C_A061:
    .byte $01
B17C_A062:
    .byte $E7
B17C_A063:
    .byte $01
; data region $2F8064-$2F8064 (unused): bank 17C $A064: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A065:
    .byte $22
B17C_A066:
    .byte $03
; data region $2F8067-$2F8067 (unused): bank 17C $A067: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A068:
    .byte $6A
B17C_A069:
    .byte $00
; data region $2F806A-$2F806A (unused): bank 17C $A06A: an $FF end byte after a word group of this table (the words before it are read with fixed LDA abs pairs, e.g. $A040/$A041 at $AC73/$AC79, $A043/$A044 at $A843/$A849); no instruction refers to it: bank 17C $A001-$A06A is read only by fixed LDA abs instructions on the word bytes (labels B17C_A001 to B17C_A069) and by two indexed reads, LDA $A009,X / $A00A,X with X = HeldPiece * 2 ($A85D, $AE53; HeldPiece is 0-6 or $0B by every store: $A7BA-$A814, $AA4B, $AE7F, $B114, $B5DF-$B639, $DA34 putting back the value pushed from it, $DB2D-$DBAB, so at most $A020) and LDA $A06B,X ($DC16)
    .byte $FF
B17C_A06B:
    .byte $09,$05,$0A,$06,$03,$0C,$00
; data region $2F8072-$2F807C (unused): bank 17C $A072-$A07C: bytes $12,$E0,$23,$F0,$26,$E0,$63,$E0,$85,$E0,$FF after the 7-entry piece-to-cell table $A06B (cell codes $09,$05,$0A,$06,$03,$0C,$00 for HeldPiece 0-6): five byte pairs and an $FF end byte, the layout of the $FF-ended groups of the table before it; never read: its only indexed reader LDA $A06B,X at $DC16 runs with X = HeldPiece < 7 (CMP #$07 / BCC at $DBBE; LDC10 is reached only from $DC05 and the fall-through at $DC08 below that test, and PushPlacementUndo $DC10 does not store HeldPiece), the other indexed reads LDA $A009,X / $A00A,X ($A85D, $AE53) stop at $A020, and no operand or pointer in the module gives $A072-$A07C
    .byte $12,$E0,$23,$F0,$26,$E0,$63,$E0,$85,$E0,$FF
; data region $2F807D-$2F8097 (unused): code: bank 17C $A07D-$A097, the start of the routine $A07D (INC $06A3 with decimal carry into $06A4-$06A6: add 100 to player 1's score; its end $A098-$A0B9 is identified as a copy), part of an unused two-player score library; its only caller is the player dispatcher $A311 (JSR $A07D at $A31C), which nothing calls (no JSR/JMP, jump table word or operand for $A311 in Road Works' code banks; word matches only in the data banks 179/17B and inside other instructions' operands in bank 17F)
    .byte $EE,$A3,$06,$AD,$A3,$06,$C9,$0A,$D0,$32,$A9,$00,$8D,$A3,$06,$EE
    .byte $A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$A4,$06,$EE,$A5
    .byte $06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5,$06,$EE,$A6,$06
    .byte $AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06,$60,$AD
; data region $2F80BB-$2F80D9 (unused): code: bank 17C $A0BB-$A0D9, inside the routine $A0BA (LDA $06A3 / CLC / ADC #$05 with carry into $06A4-$06A6: add 500 to player 1's score), called only from the unused dispatcher $A320 (JSR $A0BA at $A325)
    .byte $A3,$06,$18,$69,$05,$8D,$A3,$06,$AD,$A3,$06,$38,$E9,$0A,$90,$30
    .byte $8D,$A3,$06,$EE,$A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D
    .byte $A4,$06,$EE,$A5,$06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5
    .byte $06,$EE,$A6,$06,$AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06
    .byte $60
; data region $2F80FC-$2F8107 (unused): code: bank 17C $A0FC-$A107, the start of the routine $A0FC (INC $06A4 with carry into $06A5/$06A6: add 1000 to player 1's score), called only from the unused dispatcher $A33E (JSR $A0FC at $A343)
    .byte $EE,$A4,$06,$AD,$A4,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$A4,$06,$EE
    .byte $A5,$06,$AD,$A5,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$A5,$06,$EE,$A6
    .byte $06,$AD,$A6,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$A6,$06,$60
Add5000ToScore:
; adds 5 to score digit $06A4 with carry into $06A5/$06A6 (digits $06A1-$06A6, $06A6 highest)
    LDA ScoreDigits+3           ; A12A
    CLC                         ; A12D
    ADC #$05                    ; A12E
    STA ScoreDigits+3           ; A130
    LDA ScoreDigits+3           ; A133
    SEC                         ; A136
    SBC #$0A                    ; A137
    BCC B17C_A15C               ; A139
    STA ScoreDigits+3           ; A13B
    INC ScoreDigits+4           ; A13E
    LDA ScoreDigits+4           ; A141
    CMP #$0A                    ; A144
    BNE B17C_A15C               ; A146
    LDA #$00                    ; A148
    STA ScoreDigits+4           ; A14A
    INC ScoreDigits+5           ; A14D
    LDA ScoreDigits+5           ; A150
    CMP #$0A                    ; A153
    BNE B17C_A15C               ; A155
    LDA #$00                    ; A157
    STA ScoreDigits+5           ; A159
B17C_A15C:
    RTS                         ; A15C
; data region $2F815D-$2F8177 (unused): code: bank 17C $A15D-$A177, a routine that takes 1 from player 1's score digit $06A1 with borrow from $06A2 (LDA $06A1 / BEQ / DEC $06A1 / JMP $A1B9; LDA $06A2 / BEQ / DEC $06A2 / LDA #$09 / STA $06A1 / JMP $A1B9), called only from the unused dispatcher $A32F (JSR $A15D at $A334); Subtract100FromScore follows at $A178
    .byte $AD,$A1,$06,$F0,$06,$CE,$A1,$06,$4C,$B9,$A1,$AD,$A2,$06,$F0,$0B
    .byte $CE,$A2,$06,$A9,$09,$8D,$A1,$06,$4C,$B9,$A1
Subtract100FromScore:
; placing a piece (HandleAButton): takes 1 from score digit $06A3 with borrow from $06A4-$06A6 (digits stay at 0 when all are 0)
    LDA ScoreDigits+2           ; A178
    BEQ B17C_A183               ; A17B
    DEC ScoreDigits+2           ; A17D
    JMP B17C_A1B9               ; A180
B17C_A183:
    LDA ScoreDigits+3           ; A183
    BEQ B17C_A193               ; A186
    DEC ScoreDigits+3           ; A188
    LDA #$09                    ; A18B
    STA ScoreDigits+2           ; A18D
    JMP B17C_A1B9               ; A190
B17C_A193:
    LDA ScoreDigits+4           ; A193
    BEQ B17C_A1A6               ; A196
    DEC ScoreDigits+4           ; A198
    LDA #$09                    ; A19B
    STA ScoreDigits+2           ; A19D
    STA ScoreDigits+3           ; A1A0
    JMP B17C_A1B9               ; A1A3
B17C_A1A6:
    LDA ScoreDigits+5           ; A1A6
    BEQ B17C_A1B9               ; A1A9
    DEC ScoreDigits+5           ; A1AB
    LDA #$09                    ; A1AE
    STA ScoreDigits+2           ; A1B0
    STA ScoreDigits+3           ; A1B3
    STA ScoreDigits+4           ; A1B6
B17C_A1B9:
    RTS                         ; A1B9
; data region $2F81BA-$2F8322 (unused): code: bank 17C $A1BA-$A322, the player 2 half of the unused two-player score library and its first dispatcher; decodes on instruction boundaries from $A1BA into the region at $A323: $A1BA INC $06A9 with decimal carry into $06AA-$06AC, RTS $A1F6 (add 100 to player 2's score, the routine $A07D on the digits $06A7-$06AC); $A1F7 ADC #$05 on $06A9 with carry, RTS $A238 (add 500); $A239 INC $06AA with carry, RTS $A266 (add 1000); $A267 ADC #$05 on $06AA with carry, RTS $A299 (add 5000); $A29A takes 1 from $06A7 with borrow through $06A8-$06AC, RTS $A310 (the player 2 form of $A15D); $A311 LDA $06B6 / BEQ / JSR $A1BA / JMP $A31F / JSR $A07D / RTS (add 100 for the current player) and LDA $06B6, the first instruction of the dispatcher $A320. Nothing reaches them: the only operands for $A1BA, $A1F7, $A239, $A267 and $A29A are the JSRs of the unused dispatchers ($A316, $A32B, $A349, $A358, $A33A), no JSR/JMP, jump table word or lo/hi immediate pair gives $A311 or $A320, and no decoded instruction in Road Works reads or writes $06A7-$06AC or $06B6. The CPU-read flags on $A1BA and $A322 are discarded reads (after the RTS at $A1B9; the taken BNE at $A3EE to $A422 reads $A322); no other byte is flagged
    .byte $EE,$A9,$06,$AD,$A9,$06,$C9,$0A,$D0,$32,$A9,$00,$8D,$A9,$06,$EE
    .byte $AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06,$EE,$AB
    .byte $06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE,$AC,$06
    .byte $AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$AD,$A9,$06
    .byte $18,$69,$05,$8D,$A9,$06,$AD,$A9,$06,$38,$E9,$0A,$90,$30,$8D,$A9
    .byte $06,$EE,$AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06
    .byte $EE,$AB,$06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE
    .byte $AC,$06,$AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$EE
    .byte $AA,$06,$AD,$AA,$06,$C9,$0A,$D0,$23,$A9,$00,$8D,$AA,$06,$EE,$AB
    .byte $06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06,$EE,$AC,$06
    .byte $AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60,$AD,$AA,$06
    .byte $18,$69,$05,$8D,$AA,$06,$AD,$AA,$06,$38,$E9,$0A,$90,$21,$8D,$AA
    .byte $06,$EE,$AB,$06,$AD,$AB,$06,$C9,$0A,$D0,$14,$A9,$00,$8D,$AB,$06
    .byte $EE,$AC,$06,$AD,$AC,$06,$C9,$0A,$D0,$05,$A9,$00,$8D,$AC,$06,$60
    .byte $AD,$A7,$06,$F0,$06,$CE,$A7,$06,$4C,$10,$A3,$AD,$A8,$06,$F0,$0B
    .byte $CE,$A8,$06,$A9,$09,$8D,$A7,$06,$4C,$10,$A3,$AD,$A9,$06,$F0,$0E
    .byte $CE,$A9,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$4C,$10,$A3,$AD,$AA
    .byte $06,$F0,$11,$CE,$AA,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$8D,$A9
    .byte $06,$4C,$10,$A3,$AD,$AB,$06,$F0,$14,$CE,$AB,$06,$A9,$09,$8D,$A7
    .byte $06,$8D,$A8,$06,$8D,$A9,$06,$8D,$AA,$06,$4C,$10,$A3,$AD,$AC,$06
    .byte $F0,$14,$CE,$AC,$06,$A9,$09,$8D,$A7,$06,$8D,$A8,$06,$8D,$A9,$06
    .byte $8D,$AA,$06,$8D,$AB,$06,$60,$AD,$B6,$06,$F0,$06,$20,$BA,$A1,$4C
    .byte $1F,$A3,$20,$7D,$A0,$60,$AD,$B6,$06
; data region $2F8323-$2F83E5 (unused): code: bank 17C $A323-$A3E5, the rest of the two-player dispatchers $A311-$A3E5: each loads the player number $06B6 and branches to the player 1 or player 2 version ($A320: $A0BA/$A1F7, $A32F: $A15D/$A29A, $A33E: $A0FC/$A239, $A34D: Add5000ToScore $A12A/$A267, $A35C: DEC $06AF/$06B0, $A36B: INC $06AD/$06AE, $A37A and $A39B: copy $06B1/$06B2 or $06B3/$06B4 to and from $06B7/$06B8, $A3BC and $A3D1: $06AD/$06AE to and from $06B5); no JSR/JMP, jump table word or operand for any of $A311-$A3E5 in Road Works' code banks (word matches only in data banks 179/17B); no decoded instruction in Road Works reads or writes $06B6, and the game calls the player 1 routines Add5000ToScore and Subtract100FromScore directly ($B58C, $DC24)
    .byte $D0,$06,$20,$BA,$A0,$4C,$2E,$A3,$20,$F7,$A1,$60,$AD,$B6,$06,$D0
    .byte $06,$20,$5D,$A1,$4C,$3D,$A3,$20,$9A,$A2,$60,$AD,$B6,$06,$D0,$06
    .byte $20,$FC,$A0,$4C,$4C,$A3,$20,$39,$A2,$60,$AD,$B6,$06,$D0,$06,$20
    .byte $2A,$A1,$4C,$5B,$A3,$20,$67,$A2,$60,$AD,$B6,$06,$D0,$06,$CE,$AF
    .byte $06,$4C,$6A,$A3,$CE,$B0,$06,$60,$AD,$B6,$06,$D0,$06,$EE,$AD,$06
    .byte $4C,$79,$A3,$EE,$AE,$06,$60,$AD,$B6,$06,$D0,$0F,$AD,$B1,$06,$8D
    .byte $B7,$06,$AD,$B2,$06,$8D,$B8,$06,$4C,$9A,$A3,$AD,$B3,$06,$8D,$B7
    .byte $06,$AD,$B4,$06,$8D,$B8,$06,$60,$AD,$B6,$06,$D0,$0F,$AD,$B7,$06
    .byte $8D,$B1,$06,$AD,$B8,$06,$8D,$B2,$06,$4C,$BB,$A3,$AD,$B7,$06,$8D
    .byte $B3,$06,$AD,$B8,$06,$8D,$B4,$06,$60,$AD,$B6,$06,$D0,$09,$AD,$AD
    .byte $06,$8D,$B5,$06,$4C,$D0,$A3,$AD,$AE,$06,$8D,$B5,$06,$60,$AD,$B6
    .byte $06,$D0,$09,$AD,$B5,$06,$8D,$AD,$06,$4C,$E5,$A3,$AD,$B5,$06,$8D
    .byte $AE,$06,$60
CountUpTime:
; time digits $06B9 (0-9), $06BA (0-5), $06BB (0-9), $06BC (0-5): mm:ss
    INC TimeDigits              ; A3E6
    LDA TimeDigits              ; A3E9
    CMP #$0A                    ; A3EC
    BNE B17C_A422               ; A3EE
    LDA #$00                    ; A3F0
    STA TimeDigits              ; A3F2
    INC TimeDigits+1            ; A3F5
    LDA TimeDigits+1            ; A3F8
    CMP #$06                    ; A3FB
    BNE B17C_A422               ; A3FD
    LDA #$00                    ; A3FF
    STA TimeDigits+1            ; A401
    INC TimeDigits+2            ; A404
    LDA TimeDigits+2            ; A407
    CMP #$0A                    ; A40A
    BNE B17C_A422               ; A40C
    LDA #$00                    ; A40E
    STA TimeDigits+2            ; A410
    INC TimeDigits+3            ; A413
    LDA TimeDigits+3            ; A416
    CMP #$06                    ; A419
    BNE B17C_A422               ; A41B
    LDA #$00                    ; A41D
    STA TimeDigits+3            ; A41F
B17C_A422:
    RTS                         ; A422
ResetGameVars:
; title (StateMajor2): clears flags, time $06B9-$06BC, score $06A1-$06A6 and level $06B5, score 5000 ($06A4 = 5), placed range $061C/$061D = $62/1, demo timing $0631/$0632, $0626 = 0
    LDA #$00                    ; A423
    STA $0622                   ; A425
    STA LevelRunning            ; A428
    STA TimeDigits              ; A42B
    STA TimeDigits+1            ; A42E
    STA TimeDigits+2            ; A431
    STA TimeDigits+3            ; A434
    STA ScoreDigits+5           ; A437
    STA ScoreDigits+4           ; A43A
    STA ScoreDigits+3           ; A43D
    STA ScoreDigits+2           ; A440
    STA ScoreDigits+1           ; A443
    STA ScoreDigits             ; A446
    STA Level                   ; A449
    STA DemoTimer+1             ; A44C
    STA DemoTimer               ; A44F
    LDA #$05                    ; A452
    STA ScoreDigits+3           ; A454
    LDA #$62                    ; A457
    STA PlacedRangeEnd          ; A459
    LDA #$01                    ; A45C
    STA PlacedRangeStart        ; A45E
    LDA #$2F                    ; A461
    STA DemoWait                ; A463
    LDA #$4F                    ; A466
    STA DemoWaitReload          ; A468
    LDA #$00                    ; A46B
    STA DemoMode                ; A46D
    RTS                         ; A470
AdvanceLevel:
; $06B5 + 1, wrapping from 9 to 0; returns it in A
    LDA Level                   ; A471
    CMP #$09                    ; A474
    BCC B17C_A47D               ; A476
    LDA #$FF                    ; A478
    STA Level                   ; A47A
B17C_A47D:
    INC Level                   ; A47D
    LDA Level                   ; A480
    RTS                         ; A483
SetUpField0:
; level $06B5 = 0: piece counts $0683-$0689 = 4,2,2,3,3,4,9 and grid squares in $0700
    LDA #$04                    ; A484
    STA PieceCounts             ; A486
    LDA #$02                    ; A489
    STA PieceCounts+1           ; A48B
    LDA #$02                    ; A48E
    STA PieceCounts+2           ; A490
    LDA #$03                    ; A493
    STA PieceCounts+3           ; A495
    LDA #$03                    ; A498
    STA PieceCounts+4           ; A49A
    LDA #$04                    ; A49D
    STA PieceCounts+5           ; A49F
    LDA #$09                    ; A4A2
    STA PieceCounts+6           ; A4A4
    LDA #$E0                    ; A4A7
    STA FieldGrid+84            ; A4A9
    LDA #$F0                    ; A4AC
    STA FieldGrid+87            ; A4AE
    LDA #$09                    ; A4B1
    STA FieldGrid+41            ; A4B3
    LDA #$05                    ; A4B6
    STA FieldGrid+51            ; A4B8
    LDA #$0A                    ; A4BB
    STA FieldGrid+52            ; A4BD
    LDA #$06                    ; A4C0
    STA FieldGrid+42            ; A4C2
    LDA #$03                    ; A4C5
    STA FieldGrid+98            ; A4C7
    LDA #$0C                    ; A4CA
    STA FieldGrid+61            ; A4CC
    RTS                         ; A4CF
SetUpField1:
; level $06B5 = 1: piece counts and grid squares
    LDA #$04                    ; A4D0
    STA PieceCounts             ; A4D2
    LDA #$02                    ; A4D5
    STA PieceCounts+1           ; A4D7
    LDA #$02                    ; A4DA
    STA PieceCounts+2           ; A4DC
    LDA #$06                    ; A4DF
    STA PieceCounts+3           ; A4E1
    LDA #$00                    ; A4E4
    STA PieceCounts+4           ; A4E6
    LDA #$06                    ; A4E9
    STA PieceCounts+5           ; A4EB
    LDA #$09                    ; A4EE
    STA PieceCounts+6           ; A4F0
    LDA #$E0                    ; A4F3
    STA FieldGrid+2             ; A4F5
    LDA #$F0                    ; A4F8
    STA FieldGrid+45            ; A4FA
    STA FieldGrid+78            ; A4FD
    LDA #$09                    ; A500
    STA FieldGrid+14            ; A502
    STA FieldGrid+68            ; A505
    LDA #$06                    ; A508
    STA FieldGrid+46            ; A50A
    RTS                         ; A50D
SetUpField2:
; level $06B5 = 2: piece counts and grid squares
    LDA #$09                    ; A50E
    STA PieceCounts             ; A510
    LDA #$02                    ; A513
    STA PieceCounts+1           ; A515
    LDA #$02                    ; A518
    STA PieceCounts+2           ; A51A
    LDA #$09                    ; A51D
    STA PieceCounts+3           ; A51F
    LDA #$00                    ; A522
    STA PieceCounts+4           ; A524
    LDA #$00                    ; A527
    STA PieceCounts+5           ; A529
    LDA #$02                    ; A52C
    STA PieceCounts+6           ; A52E
    LDA #$E0                    ; A531
    STA FieldGrid+34            ; A533
    STA FieldGrid+44            ; A536
    STA FieldGrid+37            ; A539
    STA FieldGrid+52            ; A53C
    STA FieldGrid+76            ; A53F
    LDA #$F0                    ; A542
    STA FieldGrid+22            ; A544
    STA FieldGrid+98            ; A547
    STA FieldGrid+46            ; A54A
    STA FieldGrid+62            ; A54D
    STA FieldGrid+67            ; A550
    LDA #$03                    ; A553
    STA FieldGrid+89            ; A555
    RTS                         ; A558
SetUpField3:
; level $06B5 = 3 (the demo sets 3): counts 1,0,0,0,8,8,9 and grid squares
    LDA #$01                    ; A559
    STA PieceCounts             ; A55B
    LDA #$00                    ; A55E
    STA PieceCounts+1           ; A560
    LDA #$00                    ; A563
    STA PieceCounts+2           ; A565
    LDA #$00                    ; A568
    STA PieceCounts+3           ; A56A
    LDA #$08                    ; A56D
    STA PieceCounts+4           ; A56F
    LDA #$08                    ; A572
    STA PieceCounts+5           ; A574
    LDA #$09                    ; A577
    STA PieceCounts+6           ; A579
    LDA #$E0                    ; A57C
    STA FieldGrid+11            ; A57E
    STA FieldGrid+24            ; A581
    STA FieldGrid+84            ; A584
    LDA #$F0                    ; A587
    STA FieldGrid+65            ; A589
    RTS                         ; A58C
SetUpField4:
; level $06B5 = 4: piece counts $0683-$0689 = 3,1,1,2,7,5,1 and grid squares in $0700
    LDA #$03                    ; A58D
    STA PieceCounts             ; A58F
    LDA #$01                    ; A592
    STA PieceCounts+1           ; A594
    LDA #$01                    ; A597
    STA PieceCounts+2           ; A599
    LDA #$02                    ; A59C
    STA PieceCounts+3           ; A59E
    LDA #$07                    ; A5A1
    STA PieceCounts+4           ; A5A3
    LDA #$05                    ; A5A6
    STA PieceCounts+5           ; A5A8
    LDA #$01                    ; A5AB
    STA PieceCounts+6           ; A5AD
    LDA #$E0                    ; A5B0
    STA FieldGrid+10            ; A5B2
    STA FieldGrid+41            ; A5B5
    STA FieldGrid+62            ; A5B8
    STA FieldGrid+91            ; A5BB
    LDA #$F0                    ; A5BE
    STA FieldGrid+21            ; A5C0
    STA FieldGrid+71            ; A5C3
    STA FieldGrid+52            ; A5C6
    RTS                         ; A5C9
SetUpField5:
; level $06B5 = 5: piece counts 5,2,2,6,0,6,9 and grid squares
    LDA #$05                    ; A5CA
    STA PieceCounts             ; A5CC
    LDA #$02                    ; A5CF
    STA PieceCounts+1           ; A5D1
    LDA #$02                    ; A5D4
    STA PieceCounts+2           ; A5D6
    LDA #$06                    ; A5D9
    STA PieceCounts+3           ; A5DB
    LDA #$00                    ; A5DE
    STA PieceCounts+4           ; A5E0
    LDA #$06                    ; A5E3
    STA PieceCounts+5           ; A5E5
    LDA #$09                    ; A5E8
    STA PieceCounts+6           ; A5EA
    LDA #$E0                    ; A5ED
    STA FieldGrid+2             ; A5EF
    LDA #$F0                    ; A5F2
    STA FieldGrid+45            ; A5F4
    STA FieldGrid+78            ; A5F7
    LDA #$09                    ; A5FA
    STA FieldGrid+56            ; A5FC
    STA FieldGrid+68            ; A5FF
    LDA #$06                    ; A602
    STA FieldGrid+46            ; A604
    RTS                         ; A607
SetUpField6:
; level $06B5 = 6: piece counts 4,2,2,4,5,4,0 and grid squares
    LDA #$04                    ; A608
    STA PieceCounts             ; A60A
    LDA #$02                    ; A60D
    STA PieceCounts+1           ; A60F
    LDA #$02                    ; A612
    STA PieceCounts+2           ; A614
    LDA #$04                    ; A617
    STA PieceCounts+3           ; A619
    LDA #$05                    ; A61C
    STA PieceCounts+4           ; A61E
    LDA #$04                    ; A621
    STA PieceCounts+5           ; A623
    LDA #$00                    ; A626
    STA PieceCounts+6           ; A628
    LDA #$E0                    ; A62B
    STA FieldGrid+95            ; A62D
    STA FieldGrid+62            ; A630
    STA FieldGrid+76            ; A633
    STA FieldGrid+84            ; A636
    STA FieldGrid+40            ; A639
    STA FieldGrid+51            ; A63C
    STA FieldGrid+21            ; A63F
    LDA #$F0                    ; A642
    STA FieldGrid+20            ; A644
    STA FieldGrid+30            ; A647
    STA FieldGrid+72            ; A64A
    STA FieldGrid+34            ; A64D
    STA FieldGrid+46            ; A650
    STA FieldGrid+15            ; A653
    STA FieldGrid+43            ; A656
    STA FieldGrid+55            ; A659
    LDA #$03                    ; A65C
    STA FieldGrid+98            ; A65E
    LDA #$0C                    ; A661
    STA FieldGrid+61            ; A663
    RTS                         ; A666
SetUpField7:
; level $06B5 = 7: piece counts 3,2,2,3,8,3,1 and grid squares
    LDA #$03                    ; A667
    STA PieceCounts             ; A669
    LDA #$02                    ; A66C
    STA PieceCounts+1           ; A66E
    LDA #$02                    ; A671
    STA PieceCounts+2           ; A673
    LDA #$03                    ; A676
    STA PieceCounts+3           ; A678
    LDA #$08                    ; A67B
    STA PieceCounts+4           ; A67D
    LDA #$03                    ; A680
    STA PieceCounts+5           ; A682
    LDA #$01                    ; A685
    STA PieceCounts+6           ; A687
    LDA #$E0                    ; A68A
    STA FieldGrid+12            ; A68C
    STA FieldGrid+32            ; A68F
    STA FieldGrid+78            ; A692
    STA FieldGrid+80            ; A695
    STA FieldGrid+72            ; A698
    STA FieldGrid+67            ; A69B
    STA FieldGrid+59            ; A69E
    STA FieldGrid+40            ; A6A1
    STA FieldGrid+52            ; A6A4
    LDA #$F0                    ; A6A7
    STA FieldGrid+22            ; A6A9
    STA FieldGrid+98            ; A6AC
    STA FieldGrid+35            ; A6AF
    STA FieldGrid+50            ; A6B2
    STA FieldGrid+42            ; A6B5
    STA FieldGrid+69            ; A6B8
    STA FieldGrid+57            ; A6BB
    STA FieldGrid+49            ; A6BE
    STA FieldGrid+47            ; A6C1
    STA FieldGrid+82            ; A6C4
    STA FieldGrid+70            ; A6C7
    LDA #$09                    ; A6CA
    STA FieldGrid+91            ; A6CC
    LDA #$06                    ; A6CF
    STA FieldGrid+18            ; A6D1
    STA FieldGrid+79            ; A6D4
    LDA #$0C                    ; A6D7
    STA FieldGrid+28            ; A6D9
    STA FieldGrid+38            ; A6DC
    STA FieldGrid+61            ; A6DF
    RTS                         ; A6E2
SetUpField8:
; level $06B5 = 8: piece counts 3,2,2,3,5,6,9 only (no grid squares)
    LDA #$03                    ; A6E3
    STA PieceCounts             ; A6E5
    LDA #$02                    ; A6E8
    STA PieceCounts+1           ; A6EA
    LDA #$02                    ; A6ED
    STA PieceCounts+2           ; A6EF
    LDA #$03                    ; A6F2
    STA PieceCounts+3           ; A6F4
    LDA #$05                    ; A6F7
    STA PieceCounts+4           ; A6F9
    LDA #$06                    ; A6FC
    STA PieceCounts+5           ; A6FE
    LDA #$09                    ; A701
    STA PieceCounts+6           ; A703
    RTS                         ; A706
SetUpField9:
; level $06B5 = 9: piece counts 6,3,3,7,1,3,3 and grid squares
    LDA #$06                    ; A707
    STA PieceCounts             ; A709
    LDA #$03                    ; A70C
    STA PieceCounts+1           ; A70E
    LDA #$03                    ; A711
    STA PieceCounts+2           ; A713
    LDA #$07                    ; A716
    STA PieceCounts+3           ; A718
    LDA #$01                    ; A71B
    STA PieceCounts+4           ; A71D
    LDA #$03                    ; A720
    STA PieceCounts+5           ; A722
    LDA #$03                    ; A725
    STA PieceCounts+6           ; A727
    LDA #$E0                    ; A72A
    STA FieldGrid+2             ; A72C
    STA FieldGrid+14            ; A72F
    STA FieldGrid+29            ; A732
    STA FieldGrid+32            ; A735
    STA FieldGrid+38            ; A738
    STA FieldGrid+41            ; A73B
    STA FieldGrid+46            ; A73E
    STA FieldGrid+53            ; A741
    STA FieldGrid+59            ; A744
    STA FieldGrid+60            ; A747
    STA FieldGrid+63            ; A74A
    STA FieldGrid+68            ; A74D
    STA FieldGrid+73            ; A750
    STA FieldGrid+76            ; A753
    STA FieldGrid+79            ; A756
    STA FieldGrid+81            ; A759
    STA FieldGrid+84            ; A75C
    STA FieldGrid+92            ; A75F
    STA FieldGrid+98            ; A762
    STA FieldGrid+95            ; A765
    LDA #$F0                    ; A768
    STA FieldGrid+4             ; A76A
    STA FieldGrid+7             ; A76D
    STA FieldGrid+21            ; A770
    STA FieldGrid+18            ; A773
    STA FieldGrid+23            ; A776
    STA FieldGrid+27            ; A779
    STA FieldGrid+33            ; A77C
    STA FieldGrid+35            ; A77F
    STA FieldGrid+44            ; A782
    STA FieldGrid+49            ; A785
    STA FieldGrid+51            ; A788
    STA FieldGrid+57            ; A78B
    STA FieldGrid+60            ; A78E
    STA FieldGrid+66            ; A791
    STA FieldGrid+78            ; A794
    STA FieldGrid+82            ; A797
    STA FieldGrid+86            ; A79A
    STA FieldGrid+94            ; A79D
    RTS                         ; A7A0
RedrawGridSquareFromCell:
; grid square $061D: its cell code in $0700 picks the piece $0642 (9,5,$0A,6,3,$0C,0 -> 0-6) or the $E0/$F0 block, DrawGridSquare; clears $0612/$061B
    LDA PlacedRangeStart        ; A7A1
    STA RoadSquare              ; A7A4
    LDA RoadSquare              ; A7A7
    TAX                         ; A7AA
    LDA FieldGrid,X             ; A7AB
    STA CellCode                ; A7AE
    LDA CellCode                ; A7B1
    CMP #$09                    ; A7B4
    BNE B17C_A7C0               ; A7B6
    LDA #$00                    ; A7B8
    STA HeldPiece               ; A7BA
    JMP B17C_A855               ; A7BD
B17C_A7C0:
    LDA CellCode                ; A7C0
    CMP #$05                    ; A7C3
    BNE B17C_A7CF               ; A7C5
    LDA #$01                    ; A7C7
    STA HeldPiece               ; A7C9
    JMP B17C_A855               ; A7CC
B17C_A7CF:
    LDA CellCode                ; A7CF
    CMP #$0A                    ; A7D2
    BNE B17C_A7DE               ; A7D4
    LDA #$02                    ; A7D6
    STA HeldPiece               ; A7D8
    JMP B17C_A855               ; A7DB
B17C_A7DE:
    LDA CellCode                ; A7DE
    CMP #$06                    ; A7E1
    BNE B17C_A7ED               ; A7E3
    LDA #$03                    ; A7E5
    STA HeldPiece               ; A7E7
    JMP B17C_A855               ; A7EA
B17C_A7ED:
    LDA CellCode                ; A7ED
    CMP #$03                    ; A7F0
    BNE B17C_A7FC               ; A7F2
    LDA #$04                    ; A7F4
    STA HeldPiece               ; A7F6
    JMP B17C_A855               ; A7F9
B17C_A7FC:
    LDA CellCode                ; A7FC
    CMP #$0C                    ; A7FF
    BNE B17C_A80B               ; A801
    LDA #$05                    ; A803
    STA HeldPiece               ; A805
    JMP B17C_A855               ; A808
B17C_A80B:
    LDA CellCode                ; A80B
    CMP #$00                    ; A80E
    BNE B17C_A81A               ; A810
    LDA #$06                    ; A812
    STA HeldPiece               ; A814
    JMP B17C_A855               ; A817
B17C_A81A:
    LDA CellCode                ; A81A
    CMP #$E0                    ; A81D
    BEQ B17C_A82B               ; A81F
    LDA CellCode                ; A821
    CMP #$F0                    ; A824
    BEQ B17C_A840               ; A826
    JMP B17C_A876               ; A828
B17C_A82B:
    JSR SplitTensAndUnits       ; A82B
    LDA B17C_A046               ; A82E
    STA BlockPtr                ; A831
    LDA B17C_A047               ; A834
    STA BlockPtr+1              ; A837
    JSR DrawGridSquare          ; A83A
    JMP B17C_A876               ; A83D
B17C_A840:
    JSR SplitTensAndUnits       ; A840
    LDA B17C_A043               ; A843
    STA BlockPtr                ; A846
    LDA B17C_A044               ; A849
    STA BlockPtr+1              ; A84C
    JSR DrawGridSquare          ; A84F
    JMP B17C_A876               ; A852
B17C_A855:
    JSR SplitTensAndUnits       ; A855
    LDA HeldPiece               ; A858
    ASL A                       ; A85B
    TAX                         ; A85C
    LDA B17C_A009,X             ; A85D
    STA BlockPtr                ; A860
    LDA B17C_A00A,X             ; A863
    STA BlockPtr+1              ; A866
    JSR DrawGridSquare          ; A869
    LDA #$00                    ; A86C
    STA PlacePending            ; A86E
    LDA #$00                    ; A871
    STA CountsDrawn             ; A873
B17C_A876:
    RTS                         ; A876
PushPlacementUndo:
; GetGridIndex, then the old cell content, the grid index and piece $0642 with PushUndoByte
    JSR GetGridIndex            ; A877
    LDX GridIndex               ; A87A
    LDA FieldGrid,X             ; A87D
    STA UndoByte                ; A880
    JSR PushUndoByte            ; A883
    LDA GridIndex               ; A886
    STA UndoByte                ; A889
    JSR PushUndoByte            ; A88C
    LDA HeldPiece               ; A88F
    STA UndoByte                ; A892
    JSR PushUndoByte            ; A895
    RTS                         ; A898
PopPlacementUndo:
; when the undo stack $0769 is not empty: the piece's count $0683,X + 1, the cell restored from the popped bytes, placed range $061C/$061D set around it
    LDA UndoCount               ; A899
    BEQ B17C_A8C8               ; A89C
    JSR PopUndoByte             ; A89E
    LDA UndoByte                ; A8A1
    TAX                         ; A8A4
    LDA PieceCounts,X           ; A8A5
    CLC                         ; A8A8
    ADC #$01                    ; A8A9
    STA PieceCounts,X           ; A8AB
    JSR PopUndoByte             ; A8AE
    LDA UndoByte                ; A8B1
    TAX                         ; A8B4
    JSR PopUndoByte             ; A8B5
    LDA UndoByte                ; A8B8
    STA FieldGrid,X             ; A8BB
    TXA                         ; A8BE
    STA PlacedRangeStart        ; A8BF
    STA PlacedRangeEnd          ; A8C2
    INC PlacedRangeEnd          ; A8C5
B17C_A8C8:
    RTS                         ; A8C8
PushUndoByte:
; $076A -> $076B + $0769, $0769 + 1; keeps all registers and flags
    PHP                         ; A8C9
    PHA                         ; A8CA
    TXA                         ; A8CB
    PHA                         ; A8CC
    TYA                         ; A8CD
    PHA                         ; A8CE
    LDA UndoByte                ; A8CF
    LDX UndoCount               ; A8D2
    STA UndoStack,X             ; A8D5
    INC UndoCount               ; A8D8
    PLA                         ; A8DB
    TAY                         ; A8DC
    PLA                         ; A8DD
    TAX                         ; A8DE
    PLA                         ; A8DF
    PLP                         ; A8E0
    RTS                         ; A8E1
PopUndoByte:
; $0769 - 1, $076B + $0769 -> $076A (cleared); keeps all registers and flags
    PHP                         ; A8E2
    PHA                         ; A8E3
    TXA                         ; A8E4
    PHA                         ; A8E5
    TYA                         ; A8E6
    PHA                         ; A8E7
    DEC UndoCount               ; A8E8
    LDX UndoCount               ; A8EB
    LDA UndoStack,X             ; A8EE
    STA UndoByte                ; A8F1
    LDA #$00                    ; A8F4
    STA UndoStack,X             ; A8F6
    PLA                         ; A8F9
    TAY                         ; A8FA
    PLA                         ; A8FB
    TAX                         ; A8FC
    PLA                         ; A8FD
    PLP                         ; A8FE
    RTS                         ; A8FF
SetUpLevelField:
; ClearFieldGrid, then SetUpField0-SetUpField9 by level $06B5
    JSR ClearFieldGrid          ; A900
    LDA Level                   ; A903
    BEQ B17C_A94A               ; A906
    LDA Level                   ; A908
    CMP #$01                    ; A90B
    BEQ B17C_A950               ; A90D
    LDA Level                   ; A90F
    CMP #$02                    ; A912
    BEQ B17C_A956               ; A914
    LDA Level                   ; A916
    CMP #$03                    ; A919
    BEQ B17C_A95C               ; A91B
    LDA Level                   ; A91D
    CMP #$04                    ; A920
    BEQ B17C_A962               ; A922
    LDA Level                   ; A924
    CMP #$05                    ; A927
    BEQ B17C_A968               ; A929
    LDA Level                   ; A92B
    CMP #$06                    ; A92E
    BEQ B17C_A96E               ; A930
    LDA Level                   ; A932
    CMP #$07                    ; A935
    BEQ B17C_A974               ; A937
    LDA Level                   ; A939
    CMP #$08                    ; A93C
    BEQ B17C_A97A               ; A93E
    LDA Level                   ; A940
    CMP #$09                    ; A943
    BEQ B17C_A980               ; A945
    JMP B17C_A986               ; A947
B17C_A94A:
    JSR SetUpField0             ; A94A
    JMP B17C_A986               ; A94D
B17C_A950:
    JSR SetUpField1             ; A950
    JMP B17C_A986               ; A953
B17C_A956:
    JSR SetUpField2             ; A956
    JMP B17C_A986               ; A959
B17C_A95C:
    JSR SetUpField3             ; A95C
    JMP B17C_A986               ; A95F
B17C_A962:
; data region $2F8962-$2F8985 (code): bank 17C $A962-$A986: reached from the not-taken side of BEQ $A91B
    JSR SetUpField4             ; A962
    JMP B17C_A986               ; A965
B17C_A968:
    JSR SetUpField5             ; A968
    JMP B17C_A986               ; A96B
B17C_A96E:
    JSR SetUpField6             ; A96E
    JMP B17C_A986               ; A971
B17C_A974:
    JSR SetUpField7             ; A974
    JMP B17C_A986               ; A977
B17C_A97A:
    JSR SetUpField8             ; A97A
    JMP B17C_A986               ; A97D
B17C_A980:
    JSR SetUpField9             ; A980
    JMP B17C_A986               ; A983
B17C_A986:
    RTS                         ; A986
GetGridIndex:
; $061E = row $0610 * 10 + column $060F
    LDA GridColumn              ; A987
    STA GridIndex               ; A98A
    LDA GridRow                 ; A98D
    ASL A                       ; A990
    ASL A                       ; A991
    ASL A                       ; A992
    CLC                         ; A993
    ADC GridIndex               ; A994
    STA GridIndex               ; A997
    LDA GridRow                 ; A99A
    ASL A                       ; A99D
    CLC                         ; A99E
    ADC GridIndex               ; A99F
    STA GridIndex               ; A9A2
    RTS                         ; A9A5
ResetPlacedRange:
; unless $061F is set: placed range $061C = 2, $061D = 1
    LDA KeepPlacedRange         ; A9A6
    BNE B17C_A9B5               ; A9A9
    LDA #$02                    ; A9AB
    STA PlacedRangeEnd          ; A9AD
    LDA #$01                    ; A9B0
    STA PlacedRangeStart        ; A9B2
B17C_A9B5:
    RTS                         ; A9B5
; data region $2F89B6-$2F89B6 (unused): code: bank 17C $A9B6, the opcode of LDA $061F, first byte of the uncalled routine $A9B6-$A9C5 (see $2F89B7: unless KeepPlacedRange is set, PlacedRangeEnd = $62 and PlacedRangeStart = 1, RTS); its only CPU-read flag is the discarded read after the RTS at $A9B5 (end of ResetPlacedRange); no JSR/JMP operand, jump table word or lo/hi immediate pair for $A9B6 in banks 178-17F (the bytes $B6,$A9 occur once, inside the operand of JMP $B6A6 / LDA #$00 at $B5BE)
    .byte $AD
; data region $2F89B7-$2F89C5 (unused): code: bank 17C $A9B7-$A9C5, the routine $A9B6 after ResetPlacedRange (its first byte is the dummy read after that routine's RTS at $A9B5): unless KeepPlacedRange ($061F) is set, PlacedRangeEnd = $62 and PlacedRangeStart = 1 (ResetPlacedRange at $A9A6 does the same with $02/$01), RTS at $A9C5; no JSR/JMP, word or operand for $A9B6 in Road Works' banks
    .byte $1F,$06,$D0,$0A,$A9,$62,$8D,$1C,$06,$A9,$01,$8D,$1D,$06,$60
MoveCursorTowardTarget:
; steps the cursor right/left/down/up toward ($062B,$062C) from ($0629,$062A); $062E/$062F set within 8 px, $062D = both
    LDA DemoTargetX             ; A9C6
    SEC                         ; A9C9
    SBC DemoCursorX             ; A9CA
    BCS B17C_A9D2               ; A9CD
    JMP B17C_A9E4               ; A9CF
B17C_A9D2:
    LDA DemoTargetX             ; A9D2
    SEC                         ; A9D5
    SBC DemoCursorX             ; A9D6
    SEC                         ; A9D9
    SBC #$08                    ; A9DA
    BCC B17C_A9F6               ; A9DC
    JSR MoveCursorRight         ; A9DE
    JMP B17C_A9FB               ; A9E1
B17C_A9E4:
    LDA DemoCursorX             ; A9E4
    SEC                         ; A9E7
    SBC DemoTargetX             ; A9E8
    SEC                         ; A9EB
    SBC #$08                    ; A9EC
    BCC B17C_A9F6               ; A9EE
    JSR MoveCursorLeft          ; A9F0
    JMP B17C_A9FB               ; A9F3
B17C_A9F6:
    LDA #$01                    ; A9F6
    STA DemoAtTargetX           ; A9F8
B17C_A9FB:
    LDA DemoTargetY             ; A9FB
    SEC                         ; A9FE
    SBC DemoCursorY             ; A9FF
    BCS B17C_AA07               ; AA02
    JMP B17C_AA19               ; AA04
B17C_AA07:
    LDA DemoTargetY             ; AA07
    SEC                         ; AA0A
    SBC DemoCursorY             ; AA0B
    SEC                         ; AA0E
    SBC #$08                    ; AA0F
    BCC B17C_AA2B               ; AA11
    JSR MoveCursorDown          ; AA13
    JMP B17C_AA30               ; AA16
B17C_AA19:
    LDA DemoCursorY             ; AA19
    SEC                         ; AA1C
    SBC DemoTargetY             ; AA1D
    SEC                         ; AA20
    SBC #$08                    ; AA21
    BCC B17C_AA2B               ; AA23
    JSR MoveCursorUp            ; AA25
    JMP B17C_AA30               ; AA28
B17C_AA2B:
    LDA #$01                    ; AA2B
    STA DemoAtTargetY           ; AA2D
B17C_AA30:
    LDA DemoAtTargetX           ; AA30
    AND DemoAtTargetY           ; AA33
    STA DemoAtTarget            ; AA36
    RTS                         ; AA39
InitPlayState:
; cursor at ($80,$80) with no piece held ($0642 = $0B), cursor speeds, button and slot flags, undo stack, demo step $0630, time counter $0611 = $3C, van sprite $0658/$065A = ($58,$1D) frame 7, range $061C/$061D = 1/$62
    LDA #$01                    ; AA3A
    STA ScoreDrawPending        ; AA3C
    LDA #$0A                    ; AA3F
    STA PauseBlinkTimer         ; AA41
    LDA #$00                    ; AA44
    STA PauseBlinkPhase         ; AA46
    LDA #$0B                    ; AA49
    STA HeldPiece               ; AA4B
    STA CursorFrame             ; AA4E
    LDA #$08                    ; AA51
    STA CursorFrameDelay        ; AA53
    LDA #$80                    ; AA56
    STA CursorX                 ; AA58
    STA CursorY                 ; AA5B
    LDA #$30                    ; AA5E
    STA CursorXAccel            ; AA60
    STA CursorYAccel            ; AA63
    LDA #$00                    ; AA66
    STA Paused                  ; AA68
    STA $0619                   ; AA6B
    STA $0620                   ; AA6E
    STA NoFieldRedraw           ; AA71
    STA ExitToTitle             ; AA74
    STA CursorXSpeed            ; AA77
    STA CursorXSpeed+1          ; AA7A
    STA CursorYSpeed            ; AA7D
    STA CursorYSpeed+1          ; AA80
    STA CursorXAccel+1          ; AA83
    STA CursorYAccel+1          ; AA86
    STA ResetMarked             ; AA89
    STA OnExitButton            ; AA8C
    STA ExitMarked              ; AA8F
    STA PieceSlotFlags+1        ; AA92
    STA PieceSlotFlags          ; AA95
    STA PieceSlotFlags+3        ; AA98
    STA PieceSlotFlags+2        ; AA9B
    STA PieceSlotFlags+5        ; AA9E
    STA PieceSlotFlags+4        ; AAA1
    STA PieceSlotFlags+7        ; AAA4
    STA PieceSlotFlags+6        ; AAA7
    STA PieceSlotFlags+9        ; AAAA
    STA PieceSlotFlags+8        ; AAAD
    STA PieceSlotFlags+11       ; AAB0
    STA PieceSlotFlags+10       ; AAB3
    STA PieceSlotFlags+13       ; AAB6
    STA PieceSlotFlags+12       ; AAB9
    STA $0682                   ; AABC
    STA $0681                   ; AABF
    STA GridColumn              ; AAC2
    STA GridRow                 ; AAC5
    STA PlacePending            ; AAC8
    STA CornerDrawn             ; AACB
    STA RoadDone                ; AACE
    STA OnResetButton           ; AAD1
    STA UndoCount               ; AAD4
    STA UndoByte                ; AAD7
    STA DemoTimer+1             ; AADA
    STA DemoTimer               ; AADD
    STA DemoStep                ; AAE0
    LDA #$3C                    ; AAE3
    STA SecondTimer             ; AAE5
    LDA #$58                    ; AAE8
    STA VanX                    ; AAEA
    LDA #$1D                    ; AAED
    STA VanY                    ; AAEF
    LDA #$07                    ; AAF2
    STA VanFrame                ; AAF4
    LDA #$01                    ; AAF7
    STA CursorVisible           ; AAF9
    LDA #$00                    ; AAFC
    STA VanStepDelay            ; AAFE
    LDA #$00                    ; AB01
    STA KeepPlacedRange         ; AB03
    LDA #$01                    ; AB06
    STA PlacedRangeEnd          ; AB08
    LDA #$62                    ; AB0B
    STA PlacedRangeStart        ; AB0D
    RTS                         ; AB10
DrawScoreDigits:
; when $061A: queues the six score digits $06A6-$06A1 as single tiles
    LDA ScoreDrawPending        ; AB11
    BNE B17C_AB19               ; AB14
    JMP B17C_ABDB               ; AB16
B17C_AB19:
    LDA ScoreDigits+5           ; AB19
    STA $04                     ; AB1C
    LDA #$00                    ; AB1E
    STA $05                     ; AB20
    LDA B17C_A058               ; AB22
    STA $02                     ; AB25
    LDA B17C_A059               ; AB27
    STA $03                     ; AB2A
    LDA #$01                    ; AB2C
    STA $06                     ; AB2E
    LDA #$01                    ; AB30
    STA $07                     ; AB32
    JSR QueueScreenBlock        ; AB34
    LDA ScoreDigits+4           ; AB37
    STA $04                     ; AB3A
    LDA #$00                    ; AB3C
    STA $05                     ; AB3E
    LDA B17C_A05A               ; AB40
    STA $02                     ; AB43
    LDA B17C_A05B               ; AB45
    STA $03                     ; AB48
    LDA #$01                    ; AB4A
    STA $06                     ; AB4C
    LDA #$01                    ; AB4E
    STA $07                     ; AB50
    JSR QueueScreenBlock        ; AB52
    LDA ScoreDigits+3           ; AB55
    STA $04                     ; AB58
    LDA #$00                    ; AB5A
    STA $05                     ; AB5C
    LDA B17C_A05C               ; AB5E
    STA $02                     ; AB61
    LDA B17C_A05D               ; AB63
    STA $03                     ; AB66
    LDA #$01                    ; AB68
    STA $06                     ; AB6A
    LDA #$01                    ; AB6C
    STA $07                     ; AB6E
    JSR QueueScreenBlock        ; AB70
    LDA ScoreDigits+2           ; AB73
    STA $04                     ; AB76
    LDA #$00                    ; AB78
    STA $05                     ; AB7A
    LDA B17C_A05E               ; AB7C
    STA $02                     ; AB7F
    LDA B17C_A05F               ; AB81
    STA $03                     ; AB84
    LDA #$01                    ; AB86
    STA $06                     ; AB88
    LDA #$01                    ; AB8A
    STA $07                     ; AB8C
    JSR QueueScreenBlock        ; AB8E
    LDA ScoreDigits+1           ; AB91
    STA $04                     ; AB94
    LDA #$00                    ; AB96
    STA $05                     ; AB98
    LDA B17C_A060               ; AB9A
    STA $02                     ; AB9D
    LDA B17C_A061               ; AB9F
    STA $03                     ; ABA2
    LDA #$01                    ; ABA4
    STA $06                     ; ABA6
    LDA #$01                    ; ABA8
    STA $07                     ; ABAA
    JSR QueueScreenBlock        ; ABAC
    LDA ScoreDigits             ; ABAF
    STA $04                     ; ABB2
    LDA #$00                    ; ABB4
    STA $05                     ; ABB6
    LDA B17C_A062               ; ABB8
    STA $02                     ; ABBB
    LDA B17C_A063               ; ABBD
    STA $03                     ; ABC0
    LDA #$01                    ; ABC2
    STA $06                     ; ABC4
    LDA #$01                    ; ABC6
    STA $07                     ; ABC8
    JSR QueueScreenBlock        ; ABCA
    LDA NMIFlag                 ; ABCD
    AND #$7F                    ; ABCF
    STA NMIFlag                 ; ABD1
    JSR WaitNMI                 ; ABD3
    LDA #$00                    ; ABD6
    STA ScoreDrawPending        ; ABD8
B17C_ABDB:
    RTS                         ; ABDB
DrawTimeDigits:
; queues the four time digits $06BC-$06B9 as single tiles
    LDA TimeDigits+3            ; ABDC
    STA $04                     ; ABDF
    LDA #$00                    ; ABE1
    STA $05                     ; ABE3
    LDA B17C_A04F               ; ABE5
    STA $02                     ; ABE8
    LDA B17C_A050               ; ABEA
    STA $03                     ; ABED
    LDA #$01                    ; ABEF
    STA $06                     ; ABF1
    LDA #$01                    ; ABF3
    STA $07                     ; ABF5
    JSR QueueScreenBlock        ; ABF7
    LDA TimeDigits+2            ; ABFA
    STA $04                     ; ABFD
    LDA #$00                    ; ABFF
    STA $05                     ; AC01
    LDA B17C_A051               ; AC03
    STA $02                     ; AC06
    LDA B17C_A052               ; AC08
    STA $03                     ; AC0B
    LDA #$01                    ; AC0D
    STA $06                     ; AC0F
    LDA #$01                    ; AC11
    STA $07                     ; AC13
    JSR QueueScreenBlock        ; AC15
    LDA TimeDigits+1            ; AC18
    STA $04                     ; AC1B
    LDA #$00                    ; AC1D
    STA $05                     ; AC1F
    LDA B17C_A053               ; AC21
    STA $02                     ; AC24
    LDA B17C_A054               ; AC26
    STA $03                     ; AC29
    LDA #$01                    ; AC2B
    STA $06                     ; AC2D
    LDA #$01                    ; AC2F
    STA $07                     ; AC31
    JSR QueueScreenBlock        ; AC33
    LDA TimeDigits              ; AC36
    STA $04                     ; AC39
    LDA #$00                    ; AC3B
    STA $05                     ; AC3D
    LDA B17C_A055               ; AC3F
    STA $02                     ; AC42
    LDA B17C_A056               ; AC44
    STA $03                     ; AC47
    LDA #$01                    ; AC49
    STA $06                     ; AC4B
    LDA #$01                    ; AC4D
    STA $07                     ; AC4F
    JSR QueueScreenBlock        ; AC51
    RTS                         ; AC54
TickTimeCounter:
; every $3C frames ($0611) CountUpTime
    DEC SecondTimer             ; AC55
    LDA SecondTimer             ; AC58
    BNE B17C_AC65               ; AC5B
    LDA #$3C                    ; AC5D
    STA SecondTimer             ; AC5F
    JSR CountUpTime             ; AC62
B17C_AC65:
    RTS                         ; AC65
DrawCornerSquareOnce:
; once ($0613): draws block A040 at grid square 9,9 (DrawGridSquare)
    LDA CornerDrawn             ; AC66
    BNE B17C_AC87               ; AC69
    LDA #$09                    ; AC6B
    STA SplitUnits              ; AC6D
    STA SplitTens               ; AC70
    LDA B17C_A040               ; AC73
    STA BlockPtr                ; AC76
    LDA B17C_A041               ; AC79
    STA BlockPtr+1              ; AC7C
    JSR DrawGridSquare          ; AC7F
    LDA #$01                    ; AC82
    STA CornerDrawn             ; AC84
B17C_AC87:
    RTS                         ; AC87
CheckCursorOnPieceBar:
; with no piece held: cursor Y $C4-$D7 and X inside one of the seven slots ($0D-$23 ... $CD-$E3) sets that slot's flag $0674-$0680
    LDA #$00                    ; AC88
    STA PieceSlotFlags+1        ; AC8A
    STA PieceSlotFlags+3        ; AC8D
    STA PieceSlotFlags+5        ; AC90
    STA PieceSlotFlags+7        ; AC93
    STA PieceSlotFlags+9        ; AC96
    STA PieceSlotFlags+11       ; AC99
    STA PieceSlotFlags+13       ; AC9C
    LDA HeldPiece               ; AC9F
    CMP #$0B                    ; ACA2
    BEQ B17C_ACA9               ; ACA4
    JMP B17C_ADAC               ; ACA6
B17C_ACA9:
    LDA CursorX                 ; ACA9
    SEC                         ; ACAC
    SBC #$24                    ; ACAD
    BCS B17C_ACCE               ; ACAF
    LDA CursorX                 ; ACB1
    SEC                         ; ACB4
    SBC #$0D                    ; ACB5
    BCC B17C_ACCE               ; ACB7
    LDA CursorY                 ; ACB9
    SEC                         ; ACBC
    SBC #$C4                    ; ACBD
    BCC B17C_ACCE               ; ACBF
    LDA CursorY                 ; ACC1
    SEC                         ; ACC4
    SBC #$D8                    ; ACC5
    BCS B17C_ACCE               ; ACC7
    LDA #$01                    ; ACC9
    STA PieceSlotFlags+1        ; ACCB
B17C_ACCE:
    LDA CursorX                 ; ACCE
    SEC                         ; ACD1
    SBC #$44                    ; ACD2
    BCS B17C_ACF3               ; ACD4
    LDA CursorX                 ; ACD6
    SEC                         ; ACD9
    SBC #$2D                    ; ACDA
    BCC B17C_ACF3               ; ACDC
    LDA CursorY                 ; ACDE
    SEC                         ; ACE1
    SBC #$C4                    ; ACE2
    BCC B17C_ACF3               ; ACE4
    LDA CursorY                 ; ACE6
    SEC                         ; ACE9
    SBC #$D8                    ; ACEA
    BCS B17C_ACF3               ; ACEC
    LDA #$01                    ; ACEE
    STA PieceSlotFlags+3        ; ACF0
B17C_ACF3:
    LDA CursorX                 ; ACF3
    SEC                         ; ACF6
    SBC #$64                    ; ACF7
    BCS B17C_AD18               ; ACF9
    LDA CursorX                 ; ACFB
    SEC                         ; ACFE
    SBC #$4D                    ; ACFF
    BCC B17C_AD18               ; AD01
    LDA CursorY                 ; AD03
    SEC                         ; AD06
    SBC #$C4                    ; AD07
    BCC B17C_AD18               ; AD09
    LDA CursorY                 ; AD0B
    SEC                         ; AD0E
    SBC #$D8                    ; AD0F
    BCS B17C_AD18               ; AD11
    LDA #$01                    ; AD13
    STA PieceSlotFlags+5        ; AD15
B17C_AD18:
    LDA CursorX                 ; AD18
    SEC                         ; AD1B
    SBC #$84                    ; AD1C
    BCS B17C_AD3D               ; AD1E
    LDA CursorX                 ; AD20
    SEC                         ; AD23
    SBC #$6D                    ; AD24
    BCC B17C_AD3D               ; AD26
    LDA CursorY                 ; AD28
    SEC                         ; AD2B
    SBC #$C4                    ; AD2C
    BCC B17C_AD3D               ; AD2E
    LDA CursorY                 ; AD30
    SEC                         ; AD33
    SBC #$D8                    ; AD34
    BCS B17C_AD3D               ; AD36
    LDA #$01                    ; AD38
    STA PieceSlotFlags+7        ; AD3A
B17C_AD3D:
    LDA CursorX                 ; AD3D
    SEC                         ; AD40
    SBC #$A4                    ; AD41
    BCS B17C_AD62               ; AD43
    LDA CursorX                 ; AD45
    SEC                         ; AD48
    SBC #$8D                    ; AD49
    BCC B17C_AD62               ; AD4B
    LDA CursorY                 ; AD4D
    SEC                         ; AD50
    SBC #$C4                    ; AD51
    BCC B17C_AD62               ; AD53
    LDA CursorY                 ; AD55
    SEC                         ; AD58
    SBC #$D8                    ; AD59
    BCS B17C_AD62               ; AD5B
    LDA #$01                    ; AD5D
    STA PieceSlotFlags+9        ; AD5F
B17C_AD62:
    LDA CursorX                 ; AD62
    SEC                         ; AD65
    SBC #$C4                    ; AD66
    BCS B17C_AD87               ; AD68
    LDA CursorX                 ; AD6A
    SEC                         ; AD6D
    SBC #$AD                    ; AD6E
    BCC B17C_AD87               ; AD70
    LDA CursorY                 ; AD72
    SEC                         ; AD75
    SBC #$C4                    ; AD76
    BCC B17C_AD87               ; AD78
    LDA CursorY                 ; AD7A
    SEC                         ; AD7D
    SBC #$D8                    ; AD7E
    BCS B17C_AD87               ; AD80
    LDA #$01                    ; AD82
    STA PieceSlotFlags+11       ; AD84
B17C_AD87:
    LDA CursorX                 ; AD87
    SEC                         ; AD8A
    SBC #$E4                    ; AD8B
    BCS B17C_ADAC               ; AD8D
    LDA CursorX                 ; AD8F
    SEC                         ; AD92
    SBC #$CD                    ; AD93
    BCC B17C_ADAC               ; AD95
    LDA CursorY                 ; AD97
    SEC                         ; AD9A
    SBC #$C4                    ; AD9B
    BCC B17C_ADAC               ; AD9D
    LDA CursorY                 ; AD9F
    SEC                         ; ADA2
    SBC #$D8                    ; ADA3
    BCS B17C_ADAC               ; ADA5
    LDA #$01                    ; ADA7
    STA PieceSlotFlags+13       ; ADA9
B17C_ADAC:
    RTS                         ; ADAC
RedrawPieceCounts:
; when $061B = 0: draws sprites, waits for NMI, then redraws the counts of the 7 pieces $0683-$0689
    LDA CountsDrawn             ; ADAD
    BEQ B17C_ADB5               ; ADB0
    JMP B17C_AE39               ; ADB2
B17C_ADB5:
    JSR DrawSprites             ; ADB5
    LDA NMIFlag                 ; ADB8
    AND #$7F                    ; ADBA
    STA NMIFlag                 ; ADBC
    JSR WaitNMI                 ; ADBE
    LDX #$07                    ; ADC1
B17C_ADC3:
    DEX                         ; ADC3
    LDA PieceCounts,X           ; ADC4
    BEQ B17C_ADDC               ; ADC7
    LDA B17C_A029               ; ADC9
    CLC                         ; ADCC
    ADC PieceCounts,X           ; ADCD
    STA $04                     ; ADD0
    DEC $04                     ; ADD2
    LDA B17C_A02A               ; ADD4
    STA $05                     ; ADD7
    JMP B17C_ADE9               ; ADD9
B17C_ADDC:
    LDA B17C_A029               ; ADDC
    CLC                         ; ADDF
    ADC #$09                    ; ADE0
    STA $04                     ; ADE2
    LDA B17C_A02A               ; ADE4
    STA $05                     ; ADE7
B17C_ADE9:
    TXA                         ; ADE9
    TAY                         ; ADEA
    LDA B17C_A065               ; ADEB
    CLC                         ; ADEE
    ADC #$03                    ; ADEF
    STA $02                     ; ADF1
B17C_ADF3:
    TYA                         ; ADF3
    BEQ B17C_AE01               ; ADF4
    LDA $02                     ; ADF6
    CLC                         ; ADF8
    ADC #$04                    ; ADF9
    STA $02                     ; ADFB
    DEY                         ; ADFD
    JMP B17C_ADF3               ; ADFE
B17C_AE01:
    LDA B17C_A066               ; AE01
    STA $03                     ; AE04
    LDA #$01                    ; AE06
    STA $06                     ; AE08
    LDA #$02                    ; AE0A
    STA $07                     ; AE0C
    JSR QueueScreenBlock        ; AE0E
    TXA                         ; AE11
    CMP #$03                    ; AE12
    BEQ B17C_AE1C               ; AE14
    TXA                         ; AE16
    BEQ B17C_AE28               ; AE17
    JMP B17C_ADC3               ; AE19
B17C_AE1C:
    LDA NMIFlag                 ; AE1C
    AND #$7F                    ; AE1E
    STA NMIFlag                 ; AE20
    JSR WaitNMI                 ; AE22
    JMP B17C_ADC3               ; AE25
B17C_AE28:
    LDA #$01                    ; AE28
    STA CountsDrawn             ; AE2A
    JSR DrawSprites             ; AE2D
    LDA NMIFlag                 ; AE30
    AND #$7F                    ; AE32
    STA NMIFlag                 ; AE34
    JSR WaitNMI                 ; AE36
B17C_AE39:
    RTS                         ; AE39
DrawPieceAtCursorSquare:
; grid square from $060F/$0610; when $0612 continues into DrawPlacedPiece
    LDA GridColumn              ; AE3A
    STA SplitUnits              ; AE3D
    LDA GridRow                 ; AE40
    STA SplitTens               ; AE43
    LDA PlacePending            ; AE46
    BNE DrawPlacedPiece         ; AE49
    JMP B17C_AE82               ; AE4B
DrawPlacedPiece:
; draws piece $0642 in the grid square, clears $0612, takes one from its count or sets $0642 = $0B (none) when it is 0
    LDA HeldPiece               ; AE4E
    ASL A                       ; AE51
    TAX                         ; AE52
    LDA B17C_A009,X             ; AE53
    STA BlockPtr                ; AE56
    LDA B17C_A00A,X             ; AE59
    STA BlockPtr+1              ; AE5C
    JSR DrawGridSquare          ; AE5F
    LDA #$00                    ; AE62
    STA PlacePending            ; AE64
    LDX HeldPiece               ; AE67
    LDA PieceCounts,X           ; AE6A
    BEQ B17C_AE7D               ; AE6D
    TAY                         ; AE6F
    DEY                         ; AE70
    TYA                         ; AE71
    STA PieceCounts,X           ; AE72
    LDA #$00                    ; AE75
    STA CountsDrawn             ; AE77
    JMP B17C_AE82               ; AE7A
B17C_AE7D:
    LDA #$0B                    ; AE7D
    STA HeldPiece               ; AE7F
B17C_AE82:
    RTS                         ; AE82
CheckCursorInField:
; cursor X $50-$EF, Y $18-$B7: $060E = 1, column $060F and row $0610 (16-pixel squares); leaving the field clears $060E and ReturnHeldPiece
    LDA CursorX                 ; AE83
    SEC                         ; AE86
    SBC #$50                    ; AE87
    BCC B17C_AEA6               ; AE89
    LDA CursorY                 ; AE8B
    SEC                         ; AE8E
    SBC #$18                    ; AE8F
    BCC B17C_AEA6               ; AE91
    LDA CursorX                 ; AE93
    SEC                         ; AE96
    SBC #$F0                    ; AE97
    BCS B17C_AEA6               ; AE99
    LDA CursorY                 ; AE9B
    SEC                         ; AE9E
    SBC #$B8                    ; AE9F
    BCS B17C_AEA6               ; AEA1
    JMP B17C_AEB6               ; AEA3
B17C_AEA6:
    LDA InField                 ; AEA6
    BEQ B17C_AED5               ; AEA9
    LDA #$00                    ; AEAB
    STA InField                 ; AEAD
    JSR ReturnHeldPiece         ; AEB0
    JMP B17C_AED5               ; AEB3
B17C_AEB6:
    LDA #$01                    ; AEB6
    STA InField                 ; AEB8
    LDA CursorX                 ; AEBB
    SEC                         ; AEBE
    SBC #$50                    ; AEBF
    LSR A                       ; AEC1
    LSR A                       ; AEC2
    LSR A                       ; AEC3
    LSR A                       ; AEC4
    STA GridColumn              ; AEC5
    LDA CursorY                 ; AEC8
    SEC                         ; AECB
    SBC #$18                    ; AECC
    LSR A                       ; AECE
    LSR A                       ; AECF
    LSR A                       ; AED0
    LSR A                       ; AED1
    STA GridRow                 ; AED2
B17C_AED5:
    RTS                         ; AED5
ReadPlayerPad:
; unless the road is done ($0614) or paused ($0623): D-pad MoveCursorLeft/Right/Up/Down, A alone HandleAButton, B ReturnHeldPiece; Start and Select only reach NOPs; speeds cleared when no move ($0609)
    LDA RoadDone                ; AED6
    BEQ B17C_AEDE               ; AED9
    JMP B17C_AF44               ; AEDB
B17C_AEDE:
    LDA Paused                  ; AEDE
    BNE B17C_AF2C               ; AEE1
    LDA PadHeld                 ; AEE3
    AND #$02                    ; AEE5
    BEQ B17C_AEEC               ; AEE7
    JSR MoveCursorLeft          ; AEE9
B17C_AEEC:
    LDA PadHeld                 ; AEEC
    AND #$01                    ; AEEE
    BEQ B17C_AEF5               ; AEF0
    JSR MoveCursorRight         ; AEF2
B17C_AEF5:
    LDA PadHeld                 ; AEF5
    AND #$08                    ; AEF7
    BEQ B17C_AEFE               ; AEF9
    JSR MoveCursorUp            ; AEFB
B17C_AEFE:
    LDA PadHeld                 ; AEFE
    AND #$04                    ; AF00
    BEQ B17C_AF07               ; AF02
    JSR MoveCursorDown          ; AF04
B17C_AF07:
    LDA PadHeld                 ; AF07
    AND #$0F                    ; AF09
    BNE B17C_AF16               ; AF0B
    LDA PadPressed              ; AF0D
    AND #$80                    ; AF0F
    BEQ B17C_AF16               ; AF11
    JSR HandleAButton           ; AF13
B17C_AF16:
    LDA PadPressed              ; AF16
    AND #$40                    ; AF18
    BEQ B17C_AF1F               ; AF1A
    JSR ReturnHeldPiece         ; AF1C
B17C_AF1F:
    LDA PadHeld                 ; AF1F
    AND #$0F                    ; AF21
    BNE B17C_AF2C               ; AF23
    LDA PadPressed              ; AF25
    AND #$10                    ; AF27
    BEQ B17C_AF2C               ; AF29
    NOP                         ; AF2B
B17C_AF2C:
    LDA PadPressed              ; AF2C
    AND #$20                    ; AF2E
    BEQ B17C_AF33               ; AF30
    NOP                         ; AF32
B17C_AF33:
    LDA CursorMoved             ; AF33
    BNE B17C_AF44               ; AF36
    STA CursorXSpeed            ; AF38
    STA CursorXSpeed+1          ; AF3B
    STA CursorYSpeed            ; AF3E
    STA CursorYSpeed+1          ; AF41
B17C_AF44:
    LDA #$00                    ; AF44
    STA CursorMoved             ; AF46
    RTS                         ; AF49
MoveCursorLeft:
; cursor X $0643/$0644 minus accelerating speed $0647/$0648 (step $064D/$064E, max 3), not below $10
    LDA #$01                    ; AF4A
    STA CursorMoved             ; AF4C
    LDA CursorXSpeed            ; AF4F
    STA MoveTemp                ; AF52
    LDA CursorXSpeed+1          ; AF55
    STA MoveTemp+1              ; AF58
    LDA CursorXFrac             ; AF5B
    STA PosTemp                 ; AF5E
    LDA CursorX                 ; AF61
    STA PosTemp+1               ; AF64
    LDA CursorXSpeed            ; AF67
    CLC                         ; AF6A
    ADC CursorXAccel            ; AF6B
    STA CursorXSpeed            ; AF6E
    LDA CursorXSpeed+1          ; AF71
    ADC CursorXAccel+1          ; AF74
    STA CursorXSpeed+1          ; AF77
    SEC                         ; AF7A
    SBC #$03                    ; AF7B
    BCS B17C_AF82               ; AF7D
    JMP B17C_AF8E               ; AF7F
B17C_AF82:
    LDA MoveTemp                ; AF82
    STA CursorXSpeed            ; AF85
    LDA MoveTemp+1              ; AF88
    STA CursorXSpeed+1          ; AF8B
B17C_AF8E:
    LDA CursorXFrac             ; AF8E
    SEC                         ; AF91
    SBC CursorXSpeed            ; AF92
    STA CursorXFrac             ; AF95
    LDA CursorX                 ; AF98
    SBC CursorXSpeed+1          ; AF9B
    STA CursorX                 ; AF9E
    SEC                         ; AFA1
    SBC #$10                    ; AFA2
    BCC B17C_AFA9               ; AFA4
    JMP B17C_AFB5               ; AFA6
B17C_AFA9:
    LDA PosTemp                 ; AFA9
    STA CursorXFrac             ; AFAC
    LDA PosTemp+1               ; AFAF
    STA CursorX                 ; AFB2
B17C_AFB5:
    RTS                         ; AFB5
MoveCursorRight:
; cursor X plus the same speed, not past $F0
    LDA #$01                    ; AFB6
    STA CursorMoved             ; AFB8
    LDA CursorXSpeed            ; AFBB
    STA MoveTemp                ; AFBE
    LDA CursorXSpeed+1          ; AFC1
    STA MoveTemp+1              ; AFC4
    LDA CursorXFrac             ; AFC7
    STA PosTemp                 ; AFCA
    LDA CursorX                 ; AFCD
    STA PosTemp+1               ; AFD0
    LDA CursorXSpeed            ; AFD3
    CLC                         ; AFD6
    ADC CursorXAccel            ; AFD7
    STA CursorXSpeed            ; AFDA
    LDA CursorXSpeed+1          ; AFDD
    ADC CursorXAccel+1          ; AFE0
    STA CursorXSpeed+1          ; AFE3
    SEC                         ; AFE6
    SBC #$03                    ; AFE7
    BCS B17C_AFEE               ; AFE9
    JMP B17C_AFFA               ; AFEB
B17C_AFEE:
    LDA MoveTemp                ; AFEE
    STA CursorXSpeed            ; AFF1
    LDA MoveTemp+1              ; AFF4
    STA CursorXSpeed+1          ; AFF7
B17C_AFFA:
    LDA CursorXFrac             ; AFFA
    CLC                         ; AFFD
    ADC CursorXSpeed            ; AFFE
    STA CursorXFrac             ; B001
    LDA CursorX                 ; B004
    ADC CursorXSpeed+1          ; B007
    STA CursorX                 ; B00A
    SEC                         ; B00D
    SBC #$F0                    ; B00E
    BCS B17C_B015               ; B010
    JMP B17C_B021               ; B012
B17C_B015:
    LDA PosTemp                 ; B015
    STA CursorXFrac             ; B018
    LDA PosTemp+1               ; B01B
    STA CursorX                 ; B01E
B17C_B021:
    RTS                         ; B021
MoveCursorUp:
; cursor Y $0645/$0646 minus speed $0649/$064A (step $064B/$064C)
    LDA #$01                    ; B022
    STA CursorMoved             ; B024
    LDA CursorYSpeed            ; B027
    STA MoveTemp                ; B02A
    LDA CursorYSpeed+1          ; B02D
    STA MoveTemp+1              ; B030
    LDA CursorYFrac             ; B033
    STA PosTemp                 ; B036
    LDA CursorY                 ; B039
    STA PosTemp+1               ; B03C
    LDA CursorYSpeed            ; B03F
    CLC                         ; B042
    ADC CursorYAccel            ; B043
    STA CursorYSpeed            ; B046
    LDA CursorYSpeed+1          ; B049
    ADC CursorYAccel+1          ; B04C
    STA CursorYSpeed+1          ; B04F
    SEC                         ; B052
    SBC #$03                    ; B053
    BCS B17C_B05A               ; B055
    JMP B17C_B066               ; B057
B17C_B05A:
    LDA MoveTemp                ; B05A
    STA CursorYSpeed            ; B05D
    LDA MoveTemp+1              ; B060
    STA CursorYSpeed+1          ; B063
B17C_B066:
    LDA CursorYFrac             ; B066
    SEC                         ; B069
    SBC CursorYSpeed            ; B06A
    STA CursorYFrac             ; B06D
    LDA CursorY                 ; B070
    SBC CursorYSpeed+1          ; B073
    STA CursorY                 ; B076
    SEC                         ; B079
    SBC #$18                    ; B07A
    BCC B17C_B081               ; B07C
    JMP B17C_AFB5               ; B07E
B17C_B081:
    LDA PosTemp                 ; B081
    STA CursorYFrac             ; B084
    LDA PosTemp+1               ; B087
    STA CursorY                 ; B08A
    RTS                         ; B08D
MoveCursorDown:
; cursor Y plus speed $0649/$064A
    LDA #$01                    ; B08E
    STA CursorMoved             ; B090
    LDA CursorYSpeed            ; B093
    STA MoveTemp                ; B096
    LDA CursorYSpeed+1          ; B099
    STA MoveTemp+1              ; B09C
    LDA CursorYFrac             ; B09F
    STA PosTemp                 ; B0A2
    LDA CursorY                 ; B0A5
    STA PosTemp+1               ; B0A8
    LDA CursorYSpeed            ; B0AB
    CLC                         ; B0AE
    ADC CursorYAccel            ; B0AF
    STA CursorYSpeed            ; B0B2
    LDA CursorYSpeed+1          ; B0B5
    ADC CursorYAccel+1          ; B0B8
    STA CursorYSpeed+1          ; B0BB
    SEC                         ; B0BE
    SBC #$03                    ; B0BF
    BCS B17C_B0C6               ; B0C1
    JMP B17C_B0D2               ; B0C3
B17C_B0C6:
    LDA MoveTemp                ; B0C6
    STA CursorYSpeed            ; B0C9
    LDA MoveTemp+1              ; B0CC
    STA CursorYSpeed+1          ; B0CF
B17C_B0D2:
    LDA CursorYFrac             ; B0D2
    CLC                         ; B0D5
    ADC CursorYSpeed            ; B0D6
    STA CursorYFrac             ; B0D9
    LDA CursorY                 ; B0DC
    ADC CursorYSpeed+1          ; B0DF
    STA CursorY                 ; B0E2
    SEC                         ; B0E5
    SBC #$D0                    ; B0E6
    BCS B17C_B0ED               ; B0E8
    JMP B17C_B021               ; B0EA
B17C_B0ED:
    LDA PosTemp                 ; B0ED
    STA CursorYFrac             ; B0F0
    LDA PosTemp+1               ; B0F3
    STA CursorY                 ; B0F6
    RTS                         ; B0F9
ReturnHeldPiece:
; B button: if a piece is held ($0642 < 7) its count goes back up by one and $0642 = $0B
    LDA HeldPiece               ; B0FA
    CMP #$07                    ; B0FD
    BCS B17C_B117               ; B0FF
    LDX HeldPiece               ; B101
    LDA PieceCounts,X           ; B104
    CLC                         ; B107
    ADC #$01                    ; B108
    STA PieceCounts,X           ; B10A
    LDA #$00                    ; B10D
    STA CountsDrawn             ; B10F
    LDA #$0B                    ; B112
    STA HeldPiece               ; B114
B17C_B117:
    RTS                         ; B117
; data region $2F9118-$2F9123 (unused): code: bank 17C $B118-$B123: $B118 JSR $DC68 / RTS (a wrapper like the one at $DC64, which the game does call), then LDA $06BA / BNE $B154 / LDA $06BB, the first 8 bytes of the routine $B11C that goes on in the region at $2F9124; no JSR/JMP operand, jump table word or lo/hi immediate pair for $B118 or $B11C in banks 178-17F; the CPU-read flags on $B118 and $B123 are discarded reads (after the RTS at $B117; the taken branch at $B1DC that crosses into the next page reads $B123)
    .byte $20,$68,$DC,$60,$AD,$BA,$06,$D0,$33,$AD,$BB,$06
; data region $2F9124-$2F9157 (unused): code: bank 17C $B124-$B157, the rest of the routine $B11C (whose first 8 bytes are in the line for $2F9118): when the time digits read under 5 seconds ($06BA, $06BB, $06BC zero and $06B9 < 5, CMP #$05 at $B12F) it clears NoFieldRedraw, sets ScoreDrawPending, clears CountsDrawn, calls AdvanceLevel ($A471), sets KeepPlacedRange and the placed range $62/$01, then RTS at $B153; then, at $B154-$B157, JSR $B0FA / RTS, the target of the three BNE and the BCS before it; no JSR/JMP, jump table word or operand for $B11C in Road Works' code banks (word matches only in data bank 17D)
    .byte $D0,$2E,$AD,$BC,$06,$D0,$29,$AD,$B9,$06,$C9,$05,$B0,$22,$A9,$00
    .byte $8D,$17,$06,$A9,$01,$8D,$1A,$06,$A9,$00,$8D,$1B,$06,$20,$71,$A4
    .byte $A9,$01,$8D,$1F,$06,$A9,$62,$8D,$1C,$06,$A9,$01,$8D,$1D,$06,$60
    .byte $20,$FA,$B0,$60
DrawSprites:
; BlinkPauseSprite, DrawCursor, then the sprite at $0658/$065A
    JSR BlinkPauseSprite        ; B158
    JSR DrawCursor              ; B15B
    JSR DrawRouteSprite         ; B15E
    RTS                         ; B161
DrawCursor:
; when $064F: sprite at ($0644,$0646): the held piece $0642, or the animated frame $0650 when none is held
    LDA CursorVisible           ; B162
    BEQ B17C_B197               ; B165
    LDA #$05                    ; B167
    STA Addr8000Bank            ; B169
    JSR MapRom8000              ; B16B
    LDA CursorX                 ; B16E
    STA SpawnX                  ; B171
    LDA CursorY                 ; B173
    STA SpawnY                  ; B176
    LDA #$00                    ; B178
    STA SpawnFlags              ; B17A
    LDA #$0C                    ; B17C
    STA SpawnSpriteAttr         ; B17E
    LDA HeldPiece               ; B180
    SEC                         ; B183
    SBC #$0B                    ; B184
    BCS B17C_B18E               ; B186
    LDA HeldPiece               ; B188
    JMP B17C_B194               ; B18B
B17C_B18E:
    JSR AnimateCursorFrame      ; B18E
    LDA CursorFrame             ; B191
B17C_B194:
    JSR DrawSpriteByIndex       ; B194
B17C_B197:
    RTS                         ; B197
AnimateCursorFrame:
; every 15 frames steps $0650 through $0B-$0D
    DEC CursorFrameDelay        ; B198
    LDA CursorFrameDelay        ; B19B
    BNE B17C_B1B8               ; B19E
    LDA #$0F                    ; B1A0
    STA CursorFrameDelay        ; B1A2
    LDA CursorFrame             ; B1A5
    SEC                         ; B1A8
    SBC #$0D                    ; B1A9
    BCC B17C_B1B5               ; B1AB
    LDA #$0B                    ; B1AD
    STA CursorFrame             ; B1AF
    JMP B17C_B1B8               ; B1B2
B17C_B1B5:
    INC CursorFrame             ; B1B5
B17C_B1B8:
    RTS                         ; B1B8
DrawRouteSprite:
; DrawSpriteByIndex of sprite $0656 (7-10, set by the direction it last moved) at ($0658,$065A), which the code at $B499 moves 16 px per grid square along the connections in $0700
    LDA #$05                    ; B1B9
    STA Addr8000Bank            ; B1BB
    JSR MapRom8000              ; B1BD
    LDA VanX                    ; B1C0
    STA SpawnX                  ; B1C3
    LDA VanY                    ; B1C5
    STA SpawnY                  ; B1C8
    LDA #$00                    ; B1CA
    STA SpawnFlags              ; B1CC
    LDA #$0C                    ; B1CE
    STA SpawnSpriteAttr         ; B1D0
    LDA VanFrame                ; B1D2
    JSR DrawSpriteByIndex       ; B1D5
    RTS                         ; B1D8
UpdateFieldScreen:
; with no placement pending ($0612): corner square, score and time digits, Reset/EXIT and piece-slot marks, piece counts; else DrawPieceAtCursorSquare
    LDA PlacePending            ; B1D9
    BNE B17C_B223               ; B1DC
    JSR DrawCornerSquareOnce    ; B1DE
    JSR DrawScoreDigits         ; B1E1
    JSR DrawTimeDigits          ; B1E4
    JSR MarkResetButton         ; B1E7
    JSR UnmarkResetButton       ; B1EA
    JSR MarkExitButton          ; B1ED
    JSR UnmarkExitButton        ; B1F0
    JSR MarkPieceSlot0          ; B1F3
    JSR UnmarkPieceSlot0        ; B1F6
    JSR MarkPieceSlot1          ; B1F9
    JSR UnmarkPieceSlot1        ; B1FC
    JSR MarkPieceSlot2          ; B1FF
    JSR UnmarkPieceSlot2        ; B202
    JSR MarkPieceSlot3          ; B205
    JSR UnmarkPieceSlot3        ; B208
    JSR MarkPieceSlot4          ; B20B
    JSR UnmarkPieceSlot4        ; B20E
    JSR MarkPieceSlot5          ; B211
    JSR UnmarkPieceSlot5        ; B214
    JSR MarkPieceSlot6          ; B217
    JSR UnmarkPieceSlot6        ; B21A
    JSR RedrawPieceCounts       ; B21D
    JMP B17C_B226               ; B220
B17C_B223:
    JSR DrawPieceAtCursorSquare ; B223
B17C_B226:
    RTS                         ; B226
MarkResetButton:
; when $060A is set and differs from $060C: queues block A001 (6 x 2 tiles) at A049, $060C = 1
    LDA OnResetButton           ; B227
    EOR ResetMarked             ; B22A
    BEQ B17C_B258               ; B22D
    LDA OnResetButton           ; B22F
    BEQ B17C_B258               ; B232
    LDA B17C_A001               ; B234
    STA $04                     ; B237
    LDA B17C_A002               ; B239
    STA $05                     ; B23C
    LDA B17C_A049               ; B23E
    STA $02                     ; B241
    LDA B17C_A04A               ; B243
    STA $03                     ; B246
    LDA #$06                    ; B248
    STA $06                     ; B24A
    LDA #$02                    ; B24C
    STA $07                     ; B24E
    JSR QueueScreenBlock        ; B250
    LDA #$01                    ; B253
    STA ResetMarked             ; B255
B17C_B258:
    RTS                         ; B258
UnmarkResetButton:
; when $060A differs from $060C: queues block A003 at A049, $060C = 0
    LDA OnResetButton           ; B259
    EOR ResetMarked             ; B25C
    BEQ B17C_B285               ; B25F
    LDA B17C_A003               ; B261
    STA $04                     ; B264
    LDA B17C_A004               ; B266
    STA $05                     ; B269
    LDA B17C_A049               ; B26B
    STA $02                     ; B26E
    LDA B17C_A04A               ; B270
    STA $03                     ; B273
    LDA #$06                    ; B275
    STA $06                     ; B277
    LDA #$02                    ; B279
    STA $07                     ; B27B
    JSR QueueScreenBlock        ; B27D
    LDA #$00                    ; B280
    STA ResetMarked             ; B282
B17C_B285:
    RTS                         ; B285
MarkExitButton:
; same for $060B/$060D with block A005 at A04C
    LDA OnExitButton            ; B286
    EOR ExitMarked              ; B289
    BEQ B17C_B2B7               ; B28C
    LDA OnExitButton            ; B28E
    BEQ B17C_B2B7               ; B291
    LDA B17C_A005               ; B293
    STA $04                     ; B296
    LDA B17C_A006               ; B298
    STA $05                     ; B29B
    LDA B17C_A04C               ; B29D
    STA $02                     ; B2A0
    LDA B17C_A04D               ; B2A2
    STA $03                     ; B2A5
    LDA #$06                    ; B2A7
    STA $06                     ; B2A9
    LDA #$02                    ; B2AB
    STA $07                     ; B2AD
    JSR QueueScreenBlock        ; B2AF
    LDA #$01                    ; B2B2
    STA ExitMarked              ; B2B4
B17C_B2B7:
    RTS                         ; B2B7
UnmarkExitButton:
; block A007 at A04C, $060D = 0
    LDA OnExitButton            ; B2B8
    EOR ExitMarked              ; B2BB
    BEQ B17C_B2E4               ; B2BE
    LDA B17C_A007               ; B2C0
    STA $04                     ; B2C3
    LDA B17C_A008               ; B2C5
    STA $05                     ; B2C8
    LDA B17C_A04C               ; B2CA
    STA $02                     ; B2CD
    LDA B17C_A04D               ; B2CF
    STA $03                     ; B2D2
    LDA #$06                    ; B2D4
    STA $06                     ; B2D6
    LDA #$02                    ; B2D8
    STA $07                     ; B2DA
    JSR QueueScreenBlock        ; B2DC
    LDA #$00                    ; B2DF
    STA ExitMarked              ; B2E1
B17C_B2E4:
    RTS                         ; B2E4
CheckCursorOnResetExit:
; cursor X $16-$3F: Y $84-$97 sets $060A (Reset), Y $A4-$B7 sets $060B (EXIT)
    LDA #$00                    ; B2E5
    STA OnResetButton           ; B2E7
    STA OnExitButton            ; B2EA
    LDA CursorX                 ; B2ED
    SEC                         ; B2F0
    SBC #$40                    ; B2F1
    BCS B17C_B312               ; B2F3
    LDA CursorX                 ; B2F5
    SEC                         ; B2F8
    SBC #$16                    ; B2F9
    BCC B17C_B312               ; B2FB
    LDA CursorY                 ; B2FD
    SEC                         ; B300
    SBC #$84                    ; B301
    BCC B17C_B312               ; B303
    LDA CursorY                 ; B305
    SEC                         ; B308
    SBC #$98                    ; B309
    BCS B17C_B312               ; B30B
    LDA #$01                    ; B30D
    STA OnResetButton           ; B30F
B17C_B312:
    LDA CursorX                 ; B312
    SEC                         ; B315
    SBC #$40                    ; B316
    BCS B17C_B337               ; B318
    LDA CursorX                 ; B31A
    SEC                         ; B31D
    SBC #$16                    ; B31E
    BCC B17C_B337               ; B320
    LDA CursorY                 ; B322
    SEC                         ; B325
    SBC #$A4                    ; B326
    BCC B17C_B337               ; B328
    LDA CursorY                 ; B32A
    SEC                         ; B32D
    SBC #$B8                    ; B32E
    BCS B17C_B337               ; B330
    LDA #$01                    ; B332
    STA OnExitButton            ; B334
B17C_B337:
    RTS                         ; B337
ClearFieldGrid:
; zeroes $0701-$0762, then $0700 = $0763 = $EF
    LDX #$62                    ; B338
B17C_B33A:
    LDA #$00                    ; B33A
    STA FieldGrid,X             ; B33C
    DEX                         ; B33F
    TXA                         ; B340
    BNE B17C_B33A               ; B341
    LDA #$EF                    ; B343
    STA FieldGrid               ; B345
    STA FieldGrid+99            ; B348
    RTS                         ; B34B
CheckRoadConnected:
; when squares 1/$0A and $59/$62 hold road: follows the connection bits of the cells in $0700 from square 0; reaching square $63 sets $0614 = 1 and hides the cursor ($064F = 0)
    LDA RoadDone                ; B34C
    BEQ B17C_B354               ; B34F
    JMP B17C_B44B               ; B351
B17C_B354:
    LDA FieldGrid+1             ; B354
    ORA FieldGrid+10            ; B357
    BNE B17C_B35F               ; B35A
    JMP B17C_B44B               ; B35C
B17C_B35F:
    LDA FieldGrid+89            ; B35F
    ORA FieldGrid+98            ; B362
    BNE B17C_B36A               ; B365
    JMP B17C_B44B               ; B367
B17C_B36A:
    LDA #$00                    ; B36A
    STA RoadSquare              ; B36C
    LDA #$05                    ; B36F
    STA RoadEntry               ; B371
B17C_B374:
    JSR SplitTensAndUnits       ; B374
    LDA SplitUnits              ; B377
    CMP #$09                    ; B37A
    BEQ B17C_B39E               ; B37C
    LDA RoadEntry               ; B37E
    AND #$01                    ; B381
    BEQ B17C_B39E               ; B383
    LDX RoadSquare              ; B385
    INX                         ; B388
    LDA FieldGrid,X             ; B389
    AND #$02                    ; B38C
    BEQ B17C_B39E               ; B38E
    LDA FieldGrid,X             ; B390
    AND #$FD                    ; B393
    STA RoadEntry               ; B395
    INC RoadSquare              ; B398
    JMP B17C_B42D               ; B39B
B17C_B39E:
    LDA SplitUnits              ; B39E
    CMP #$00                    ; B3A1
    BEQ B17C_B3C5               ; B3A3
    LDA RoadEntry               ; B3A5
    AND #$02                    ; B3A8
    BEQ B17C_B3C5               ; B3AA
    LDX RoadSquare              ; B3AC
    DEX                         ; B3AF
    LDA FieldGrid,X             ; B3B0
    AND #$01                    ; B3B3
    BEQ B17C_B3C5               ; B3B5
    LDA FieldGrid,X             ; B3B7
    AND #$FE                    ; B3BA
    STA RoadEntry               ; B3BC
    DEC RoadSquare              ; B3BF
    JMP B17C_B42D               ; B3C2
B17C_B3C5:
    LDA SplitTens               ; B3C5
    CMP #$09                    ; B3C8
    BEQ B17C_B3F5               ; B3CA
    LDA RoadEntry               ; B3CC
    AND #$04                    ; B3CF
    BEQ B17C_B3F5               ; B3D1
    LDA RoadSquare              ; B3D3
    CLC                         ; B3D6
    ADC #$0A                    ; B3D7
    TAX                         ; B3D9
    LDA FieldGrid,X             ; B3DA
    AND #$08                    ; B3DD
    BEQ B17C_B3F5               ; B3DF
    LDA FieldGrid,X             ; B3E1
    AND #$F7                    ; B3E4
    STA RoadEntry               ; B3E6
    LDA RoadSquare              ; B3E9
    CLC                         ; B3EC
    ADC #$0A                    ; B3ED
    STA RoadSquare              ; B3EF
    JMP B17C_B42D               ; B3F2
B17C_B3F5:
    LDA SplitTens               ; B3F5
    CMP #$00                    ; B3F8
    BEQ B17C_B425               ; B3FA
    LDA RoadEntry               ; B3FC
    AND #$08                    ; B3FF
    BEQ B17C_B425               ; B401
    LDA RoadSquare              ; B403
    SEC                         ; B406
    SBC #$0A                    ; B407
    TAX                         ; B409
    LDA FieldGrid,X             ; B40A
    AND #$04                    ; B40D
    BEQ B17C_B425               ; B40F
    LDA FieldGrid,X             ; B411
    AND #$FB                    ; B414
    STA RoadEntry               ; B416
    LDA RoadSquare              ; B419
    SEC                         ; B41C
    SBC #$0A                    ; B41D
    STA RoadSquare              ; B41F
    JMP B17C_B42D               ; B422
B17C_B425:
    LDA #$00                    ; B425
    STA RoadDone                ; B427
    JMP B17C_B44B               ; B42A
B17C_B42D:
    LDA RoadSquare              ; B42D
    CMP #$63                    ; B430
    BEQ B17C_B437               ; B432
    JMP B17C_B374               ; B434
B17C_B437:
    LDA #$01                    ; B437
    STA RoadDone                ; B439
    LDA #$00                    ; B43C
    STA RoadSquare              ; B43E
    LDA #$05                    ; B441
    STA RoadEntry               ; B443
    LDA #$00                    ; B446
    STA CursorVisible           ; B448
B17C_B44B:
    RTS                         ; B44B
SplitTensAndUnits:
; $0765 -> tens $0768, units $0767
    LDA #$00                    ; B44C
    STA SplitUnits              ; B44E
    LDA #$00                    ; B451
    STA SplitTens               ; B453
    LDA RoadSquare              ; B456
    STA DivRemainder            ; B459
B17C_B45C:
    LDA DivRemainder            ; B45C
    SEC                         ; B45F
    SBC #$0A                    ; B460
    BCC B17C_B46D               ; B462
    STA DivRemainder            ; B464
    INC SplitTens               ; B467
    JMP B17C_B45C               ; B46A
B17C_B46D:
    LDA DivRemainder            ; B46D
    STA SplitUnits              ; B470
    RTS                         ; B473
MoveVanAlongRoad:
; when $0614: every 7 frames moves the van sprite $0658/$065A one square along the road (frame $0656 by direction); at square $63 Add5000ToScore, AdvanceLevel and StartLevelPlay
    LDA RoadDone                ; B474
    BNE B17C_B486               ; B477
    JMP B17C_B5B8               ; B479
; data region $2F947C-$2F9485 (unused): code: bank 17C $B47C-$B485, LDA #$00 / STA RoadSquare / LDA #$05 / STA RoadEntry (the start values CheckRoadConnected uses) after the JMP $B5B8 at $B479; the BNE at $B477 skips to $B486, and no branch, jump or operand reaches $B47C-$B485, so the instructions are dead code
    .byte $A9,$00,$8D,$65,$07,$A9,$05,$8D,$66,$07
B17C_B486:
    LDA VanStepDelay            ; B486
    BEQ B17C_B491               ; B489
    DEC VanStepDelay            ; B48B
    JMP B17C_B5B8               ; B48E
B17C_B491:
    LDA #$06                    ; B491
    STA VanStepDelay            ; B493
    JSR SplitTensAndUnits       ; B496
    LDA SplitUnits              ; B499
    CMP #$09                    ; B49C
    BEQ B17C_B4CE               ; B49E
    LDA RoadEntry               ; B4A0
    AND #$01                    ; B4A3
    BEQ B17C_B4CE               ; B4A5
    LDX RoadSquare              ; B4A7
    INX                         ; B4AA
    LDA FieldGrid,X             ; B4AB
    AND #$02                    ; B4AE
    BEQ B17C_B4CE               ; B4B0
    LDA FieldGrid,X             ; B4B2
    AND #$FD                    ; B4B5
    STA RoadEntry               ; B4B7
    INC RoadSquare              ; B4BA
    LDA #$07                    ; B4BD
    STA VanFrame                ; B4BF
    LDA VanX                    ; B4C2
    CLC                         ; B4C5
    ADC #$10                    ; B4C6
    STA VanX                    ; B4C8
    JMP B17C_B582               ; B4CB
B17C_B4CE:
    LDA SplitUnits              ; B4CE
    CMP #$00                    ; B4D1
    BEQ B17C_B503               ; B4D3
    LDA RoadEntry               ; B4D5
    AND #$02                    ; B4D8
    BEQ B17C_B503               ; B4DA
    LDX RoadSquare              ; B4DC
    DEX                         ; B4DF
    LDA FieldGrid,X             ; B4E0
    AND #$01                    ; B4E3
    BEQ B17C_B503               ; B4E5
    LDA FieldGrid,X             ; B4E7
    AND #$FE                    ; B4EA
    STA RoadEntry               ; B4EC
    DEC RoadSquare              ; B4EF
    LDA #$08                    ; B4F2
    STA VanFrame                ; B4F4
    LDA VanX                    ; B4F7
    SEC                         ; B4FA
    SBC #$10                    ; B4FB
    STA VanX                    ; B4FD
    JMP B17C_B582               ; B500
B17C_B503:
; data region $2F9503-$2F9503 (code): bank 17C $B503: the opcode of LDA $0768, the instruction that the code region $2F9504 continues; it is the target of BEQ $B503 at $B4D3, $B4DA and $B4E5 in the decoded code before it; its CPU-read flag alone is the discarded read of the taken branch at $B5F9 (page crossing)
    LDA SplitTens               ; B503
    CMP #$09                    ; B506
    BEQ B17C_B541               ; B508
    LDA RoadEntry               ; B50A
    AND #$04                    ; B50D
    BEQ B17C_B541               ; B50F
    LDA RoadSquare              ; B511
    CLC                         ; B514
    ADC #$0A                    ; B515
    TAX                         ; B517
    LDA FieldGrid,X             ; B518
    AND #$08                    ; B51B
    BEQ B17C_B541               ; B51D
    LDA FieldGrid,X             ; B51F
    AND #$F7                    ; B522
    STA RoadEntry               ; B524
    LDA RoadSquare              ; B527
    CLC                         ; B52A
    ADC #$0A                    ; B52B
    STA RoadSquare              ; B52D
    LDA #$09                    ; B530
    STA VanFrame                ; B532
    LDA VanY                    ; B535
    CLC                         ; B538
    ADC #$10                    ; B539
    STA VanY                    ; B53B
    JMP B17C_B582               ; B53E
B17C_B541:
    LDA SplitTens               ; B541
    CMP #$00                    ; B544
    BEQ B17C_B57F               ; B546
    LDA RoadEntry               ; B548
    AND #$08                    ; B54B
    BEQ B17C_B57F               ; B54D
    LDA RoadSquare              ; B54F
    SEC                         ; B552
    SBC #$0A                    ; B553
    TAX                         ; B555
    LDA FieldGrid,X             ; B556
    AND #$04                    ; B559
    BEQ B17C_B57F               ; B55B
    LDA FieldGrid,X             ; B55D
    AND #$FB                    ; B560
    STA RoadEntry               ; B562
    LDA RoadSquare              ; B565
    SEC                         ; B568
    SBC #$0A                    ; B569
    STA RoadSquare              ; B56B
    LDA #$0A                    ; B56E
    STA VanFrame                ; B570
    LDA VanY                    ; B573
    SEC                         ; B576
    SBC #$10                    ; B577
    STA VanY                    ; B579
    JMP B17C_B582               ; B57C
B17C_B57F:
    JMP B17C_B5B8               ; B57F
B17C_B582:
    LDA RoadSquare              ; B582
    CMP #$63                    ; B585
    BEQ B17C_B58C               ; B587
    JMP B17C_B5B8               ; B589
B17C_B58C:
    JSR Add5000ToScore          ; B58C
    LDA #$01                    ; B58F
    STA ScoreDrawPending        ; B591
    JSR AdvanceLevel            ; B594
    LDA #$00                    ; B597
    STA NoFieldRedraw           ; B599
    LDA #$01                    ; B59C
    STA ScoreDrawPending        ; B59E
    LDA #$00                    ; B5A1
    STA CountsDrawn             ; B5A3
    LDA #$01                    ; B5A6
    STA KeepPlacedRange         ; B5A8
    LDA #$62                    ; B5AB
    STA PlacedRangeEnd          ; B5AD
    LDA #$01                    ; B5B0
    STA PlacedRangeStart        ; B5B2
    JMP StartLevelPlay          ; B5B5
B17C_B5B8:
    RTS                         ; B5B8
RedrawFieldPieces:
; unless $0617: redraws grid squares $061D to $061C from their cell codes (DrawPlacedPiece or the $E0/$F0 blocks), WaitNMI every second square
    LDA NoFieldRedraw           ; B5B9
    BEQ B17C_B5C1               ; B5BC
    JMP B17C_B6A6               ; B5BE
B17C_B5C1:
    LDA #$00                    ; B5C1
    STA RedrawPairCount         ; B5C3
    LDA PlacedRangeStart        ; B5C6
    STA RoadSquare              ; B5C9
B17C_B5CC:
    LDA RoadSquare              ; B5CC
    TAX                         ; B5CF
    LDA FieldGrid,X             ; B5D0
    STA CellCode                ; B5D3
    LDA CellCode                ; B5D6
    CMP #$09                    ; B5D9
    BNE B17C_B5E5               ; B5DB
    LDA #$00                    ; B5DD
    STA HeldPiece               ; B5DF
    JMP B17C_B67A               ; B5E2
B17C_B5E5:
    LDA CellCode                ; B5E5
    CMP #$05                    ; B5E8
    BNE B17C_B5F4               ; B5EA
    LDA #$01                    ; B5EC
    STA HeldPiece               ; B5EE
    JMP B17C_B67A               ; B5F1
B17C_B5F4:
    LDA CellCode                ; B5F4
    CMP #$0A                    ; B5F7
    BNE B17C_B603               ; B5F9
    LDA #$02                    ; B5FB
    STA HeldPiece               ; B5FD
    JMP B17C_B67A               ; B600
B17C_B603:
    LDA CellCode                ; B603
    CMP #$06                    ; B606
    BNE B17C_B612               ; B608
    LDA #$03                    ; B60A
    STA HeldPiece               ; B60C
    JMP B17C_B67A               ; B60F
B17C_B612:
    LDA CellCode                ; B612
    CMP #$03                    ; B615
    BNE B17C_B621               ; B617
    LDA #$04                    ; B619
    STA HeldPiece               ; B61B
    JMP B17C_B67A               ; B61E
B17C_B621:
    LDA CellCode                ; B621
    CMP #$0C                    ; B624
    BNE B17C_B630               ; B626
    LDA #$05                    ; B628
    STA HeldPiece               ; B62A
    JMP B17C_B67A               ; B62D
B17C_B630:
    LDA CellCode                ; B630
    CMP #$00                    ; B633
    BNE B17C_B63F               ; B635
    LDA #$06                    ; B637
    STA HeldPiece               ; B639
    JMP B17C_B67A               ; B63C
B17C_B63F:
    LDA CellCode                ; B63F
    CMP #$E0                    ; B642
    BEQ B17C_B650               ; B644
    LDA CellCode                ; B646
    CMP #$F0                    ; B649
    BEQ B17C_B665               ; B64B
    JMP B17C_B680               ; B64D
B17C_B650:
    JSR SplitTensAndUnits       ; B650
    LDA B17C_A046               ; B653
    STA BlockPtr                ; B656
    LDA B17C_A047               ; B659
    STA BlockPtr+1              ; B65C
    JSR DrawGridSquare          ; B65F
    JMP B17C_B680               ; B662
B17C_B665:
    JSR SplitTensAndUnits       ; B665
    LDA B17C_A043               ; B668
    STA BlockPtr                ; B66B
    LDA B17C_A044               ; B66E
    STA BlockPtr+1              ; B671
    JSR DrawGridSquare          ; B674
    JMP B17C_B680               ; B677
B17C_B67A:
    JSR SplitTensAndUnits       ; B67A
    JSR DrawPlacedPiece         ; B67D
B17C_B680:
    LDA RoadSquare              ; B680
    CMP PlacedRangeEnd          ; B683
    BEQ B17C_B6A6               ; B686
    INC RoadSquare              ; B688
    INC RedrawPairCount         ; B68B
    LDA RedrawPairCount         ; B68E
    CMP #$02                    ; B691
    BCC B17C_B6A3               ; B693
    LDA #$00                    ; B695
    STA RedrawPairCount         ; B697
    LDA NMIFlag                 ; B69A
    AND #$7F                    ; B69C
    STA NMIFlag                 ; B69E
    JSR WaitNMI                 ; B6A0
B17C_B6A3:
    JMP B17C_B5CC               ; B6A3
B17C_B6A6:
    RTS                         ; B6A6
; data region $2F96A7-$2F96A7 (unused): code: bank 17C $B6A7, the opcode of LDA $A068, first byte of the uncalled routine $B6A7-$B713 (see $2F96A8: grid address from the word $A068/$A069, SplitUnits and SplitTens); its only CPU-read flag is the discarded read after the RTS at $B6A6; no JSR/JMP operand, jump table word or lo/hi immediate pair for $B6A7 in banks 17C-17F
    .byte $AD
; data region $2F96A8-$2F9713 (unused): code: bank 17C $B6A8-$B713, the routine $B6A7 (its first byte is read as the dummy read after the RTS at $B6A6): grid address from the base word $A068/$A069 plus SplitUnits * 4 (after JSR SplitTensAndUnits $B44C) plus SplitTens shifted left 7 times (seven ROL $0603 / ROL $0604 pairs, SplitTens * 128), RTS at $B713, a variant of DrawGridSquare's address computation ($BD4E); no JSR/JMP, jump table word or operand for $B6A7 in Road Works' code banks (word matches only in the graphics banks 179/17A)
    .byte $68,$A0,$8D,$02,$06,$AD,$69,$A0,$8D,$01,$06,$20,$4C,$B4,$AD,$67
    .byte $07,$0A,$0A,$18,$6D,$01,$06,$8D,$01,$06,$AD,$02,$06,$69,$00,$8D
    .byte $02,$06,$A9,$00,$8D,$04,$06,$AD,$68,$07,$8D,$03,$06,$18,$2E,$03
    .byte $06,$2E,$04,$06,$2E,$03,$06,$2E,$04,$06,$2E,$03,$06,$2E,$04,$06
    .byte $2E,$03,$06,$2E,$04,$06,$2E,$03,$06,$2E,$04,$06,$2E,$03,$06,$2E
    .byte $04,$06,$2E,$03,$06,$2E,$04,$06,$AD,$01,$06,$18,$6D,$03,$06,$8D
    .byte $01,$06,$AD,$02,$06,$6D,$04,$06,$8D,$02,$06,$60
BlinkPauseSprite:
; only while $0623 is set: blinks sprite $0E at X $88, Y $70 every 10 frames
    LDA Paused                  ; B714
    BEQ B17C_B74F               ; B717
    DEC PauseBlinkTimer         ; B719
    LDA PauseBlinkTimer         ; B71C
    BNE B17C_B72E               ; B71F
    LDA #$0A                    ; B721
    STA PauseBlinkTimer         ; B723
    LDA PauseBlinkPhase         ; B726
    EOR #$01                    ; B729
    STA PauseBlinkPhase         ; B72B
B17C_B72E:
    LDA PauseBlinkPhase         ; B72E
    BNE B17C_B74F               ; B731
    LDA #$05                    ; B733
    STA Addr8000Bank            ; B735
    JSR MapRom8000              ; B737
    LDA #$88                    ; B73A
    STA SpawnX                  ; B73C
    LDA #$70                    ; B73E
    STA SpawnY                  ; B740
    LDA #$00                    ; B742
    STA SpawnFlags              ; B744
    LDA #$0C                    ; B746
    STA SpawnSpriteAttr         ; B748
    LDA #$0E                    ; B74A
    JSR DrawSpriteByIndex       ; B74C
B17C_B74F:
    RTS                         ; B74F
; data region $2F9750-$2F9750 (unused): code: bank 17C $B750, the opcode of JSR $E1B5, first byte of the uncalled routine $B750-$B761 (see $2F9751: the Select-button pause toggle); its only CPU-read flag is the discarded read after the RTS at $B74F; no JSR/JMP operand, jump table word or lo/hi immediate pair for $B750 in banks 178-17F
    .byte $20
; data region $2F9751-$2F9761 (unused): code: bank 17C $B751-$B761, the routine $B750 (its first byte is the dummy read after the RTS at $B74F): JSR $E1B5, LDA $34 / AND #$20 / BEQ, then Paused ($0623) EOR #$01: a Select-button pause toggle; Paused is otherwise only cleared (InitPlayState) and tested, and no JSR/JMP, word or operand for $B750 exists in Road Works' code banks
    .byte $B5,$E1,$A5,$34,$29,$20,$F0,$08,$AD,$23,$06,$49,$01,$8D,$23,$06
    .byte $60
MarkPieceSlot0:
; when $0674: queues piece image A009 at bar position A065, $0673 = 1
    LDA PieceSlotFlags+1        ; B762
    BEQ B17C_B78B               ; B765
    LDA B17C_A009               ; B767
    STA $04                     ; B76A
    LDA B17C_A00A               ; B76C
    STA $05                     ; B76F
    LDA B17C_A065               ; B771
    STA $02                     ; B774
    LDA B17C_A066               ; B776
    STA $03                     ; B779
    LDA #$02                    ; B77B
    STA $06                     ; B77D
    LDA #$02                    ; B77F
    STA $07                     ; B781
    JSR QueueScreenBlock        ; B783
    LDA #$01                    ; B786
    STA PieceSlotFlags          ; B788
B17C_B78B:
    RTS                         ; B78B
UnmarkPieceSlot0:
; when $0674 differs from $0673: image A019, $0673 = 0
    LDA PieceSlotFlags+1        ; B78C
    EOR PieceSlotFlags          ; B78F
    BEQ B17C_B7B8               ; B792
    LDA B17C_A019               ; B794
    STA $04                     ; B797
    LDA B17C_A01A               ; B799
    STA $05                     ; B79C
    LDA B17C_A065               ; B79E
    STA $02                     ; B7A1
    LDA B17C_A066               ; B7A3
    STA $03                     ; B7A6
    LDA #$02                    ; B7A8
    STA $06                     ; B7AA
    LDA #$02                    ; B7AC
    STA $07                     ; B7AE
    JSR QueueScreenBlock        ; B7B0
    LDA #$00                    ; B7B3
    STA PieceSlotFlags          ; B7B5
B17C_B7B8:
    RTS                         ; B7B8
MarkPieceSlot1:
; $0676/$0675, image A00B at A065 + 4
    LDA PieceSlotFlags+3        ; B7B9
    BEQ B17C_B7E5               ; B7BC
    LDA B17C_A00B               ; B7BE
    STA $04                     ; B7C1
    LDA B17C_A00C               ; B7C3
    STA $05                     ; B7C6
    LDA B17C_A065               ; B7C8
    CLC                         ; B7CB
    ADC #$04                    ; B7CC
    STA $02                     ; B7CE
    LDA B17C_A066               ; B7D0
    STA $03                     ; B7D3
    LDA #$02                    ; B7D5
    STA $06                     ; B7D7
    LDA #$02                    ; B7D9
    STA $07                     ; B7DB
    JSR QueueScreenBlock        ; B7DD
    LDA #$01                    ; B7E0
    STA PieceSlotFlags+2        ; B7E2
B17C_B7E5:
    RTS                         ; B7E5
UnmarkPieceSlot1:
; image A01B at A065 + 4
    LDA PieceSlotFlags+3        ; B7E6
    EOR PieceSlotFlags+2        ; B7E9
    BEQ B17C_B815               ; B7EC
    LDA B17C_A01B               ; B7EE
    STA $04                     ; B7F1
    LDA B17C_A01C               ; B7F3
    STA $05                     ; B7F6
    LDA B17C_A065               ; B7F8
    CLC                         ; B7FB
    ADC #$04                    ; B7FC
    STA $02                     ; B7FE
    LDA B17C_A066               ; B800
    STA $03                     ; B803
    LDA #$02                    ; B805
    STA $06                     ; B807
    LDA #$02                    ; B809
    STA $07                     ; B80B
    JSR QueueScreenBlock        ; B80D
    LDA #$00                    ; B810
    STA PieceSlotFlags+2        ; B812
B17C_B815:
    RTS                         ; B815
MarkPieceSlot2:
; $0678/$0677, image A00D at A065 + 8
    LDA PieceSlotFlags+5        ; B816
    BEQ B17C_B842               ; B819
    LDA B17C_A00D               ; B81B
    STA $04                     ; B81E
    LDA B17C_A00E               ; B820
    STA $05                     ; B823
    LDA B17C_A065               ; B825
    CLC                         ; B828
    ADC #$08                    ; B829
    STA $02                     ; B82B
    LDA B17C_A066               ; B82D
    STA $03                     ; B830
    LDA #$02                    ; B832
    STA $06                     ; B834
    LDA #$02                    ; B836
    STA $07                     ; B838
    JSR QueueScreenBlock        ; B83A
    LDA #$01                    ; B83D
    STA PieceSlotFlags+4        ; B83F
B17C_B842:
    RTS                         ; B842
UnmarkPieceSlot2:
; image A01D at A065 + 8
    LDA PieceSlotFlags+5        ; B843
    EOR PieceSlotFlags+4        ; B846
    BEQ B17C_B872               ; B849
    LDA B17C_A01D               ; B84B
    STA $04                     ; B84E
    LDA B17C_A01E               ; B850
    STA $05                     ; B853
    LDA B17C_A065               ; B855
    CLC                         ; B858
    ADC #$08                    ; B859
    STA $02                     ; B85B
    LDA B17C_A066               ; B85D
    STA $03                     ; B860
    LDA #$02                    ; B862
    STA $06                     ; B864
    LDA #$02                    ; B866
    STA $07                     ; B868
    JSR QueueScreenBlock        ; B86A
    LDA #$00                    ; B86D
    STA PieceSlotFlags+4        ; B86F
B17C_B872:
    RTS                         ; B872
MarkPieceSlot3:
; $067A/$0679, image A00F at A065 + 12
    LDA PieceSlotFlags+7        ; B873
    BEQ B17C_B89F               ; B876
    LDA B17C_A00F               ; B878
    STA $04                     ; B87B
    LDA B17C_A010               ; B87D
    STA $05                     ; B880
    LDA B17C_A065               ; B882
    CLC                         ; B885
    ADC #$0C                    ; B886
    STA $02                     ; B888
    LDA B17C_A066               ; B88A
    STA $03                     ; B88D
    LDA #$02                    ; B88F
    STA $06                     ; B891
    LDA #$02                    ; B893
    STA $07                     ; B895
    JSR QueueScreenBlock        ; B897
    LDA #$01                    ; B89A
    STA PieceSlotFlags+6        ; B89C
B17C_B89F:
    RTS                         ; B89F
UnmarkPieceSlot3:
; image A01F
    LDA PieceSlotFlags+7        ; B8A0
    EOR PieceSlotFlags+6        ; B8A3
    BEQ B17C_B8CF               ; B8A6
    LDA B17C_A01F               ; B8A8
    STA $04                     ; B8AB
    LDA B17C_A020               ; B8AD
    STA $05                     ; B8B0
    LDA B17C_A065               ; B8B2
    CLC                         ; B8B5
    ADC #$0C                    ; B8B6
    STA $02                     ; B8B8
    LDA B17C_A066               ; B8BA
    STA $03                     ; B8BD
    LDA #$02                    ; B8BF
    STA $06                     ; B8C1
    LDA #$02                    ; B8C3
    STA $07                     ; B8C5
    JSR QueueScreenBlock        ; B8C7
    LDA #$00                    ; B8CA
    STA PieceSlotFlags+6        ; B8CC
B17C_B8CF:
    RTS                         ; B8CF
MarkPieceSlot4:
; $067C/$067B, image A011 at A065 + 16
    LDA PieceSlotFlags+9        ; B8D0
    BEQ B17C_B8FC               ; B8D3
    LDA B17C_A011               ; B8D5
    STA $04                     ; B8D8
    LDA B17C_A012               ; B8DA
    STA $05                     ; B8DD
    LDA B17C_A065               ; B8DF
    CLC                         ; B8E2
    ADC #$10                    ; B8E3
    STA $02                     ; B8E5
    LDA B17C_A066               ; B8E7
    STA $03                     ; B8EA
    LDA #$02                    ; B8EC
    STA $06                     ; B8EE
    LDA #$02                    ; B8F0
    STA $07                     ; B8F2
    JSR QueueScreenBlock        ; B8F4
    LDA #$01                    ; B8F7
    STA PieceSlotFlags+8        ; B8F9
B17C_B8FC:
    RTS                         ; B8FC
UnmarkPieceSlot4:
; image A021
    LDA PieceSlotFlags+9        ; B8FD
    EOR PieceSlotFlags+8        ; B900
    BEQ B17C_B92C               ; B903
    LDA B17C_A021               ; B905
    STA $04                     ; B908
    LDA B17C_A022               ; B90A
    STA $05                     ; B90D
    LDA B17C_A065               ; B90F
    CLC                         ; B912
    ADC #$10                    ; B913
    STA $02                     ; B915
    LDA B17C_A066               ; B917
    STA $03                     ; B91A
    LDA #$02                    ; B91C
    STA $06                     ; B91E
    LDA #$02                    ; B920
    STA $07                     ; B922
    JSR QueueScreenBlock        ; B924
    LDA #$00                    ; B927
    STA PieceSlotFlags+8        ; B929
B17C_B92C:
    RTS                         ; B92C
MarkPieceSlot5:
; $067E/$067D, image A013 at A065 + 20
    LDA PieceSlotFlags+11       ; B92D
    BEQ B17C_B959               ; B930
    LDA B17C_A013               ; B932
    STA $04                     ; B935
    LDA B17C_A014               ; B937
    STA $05                     ; B93A
    LDA B17C_A065               ; B93C
    CLC                         ; B93F
    ADC #$14                    ; B940
    STA $02                     ; B942
    LDA B17C_A066               ; B944
    STA $03                     ; B947
    LDA #$02                    ; B949
    STA $06                     ; B94B
    LDA #$02                    ; B94D
    STA $07                     ; B94F
    JSR QueueScreenBlock        ; B951
    LDA #$01                    ; B954
    STA PieceSlotFlags+10       ; B956
B17C_B959:
    RTS                         ; B959
UnmarkPieceSlot5:
; image A023
    LDA PieceSlotFlags+11       ; B95A
    EOR PieceSlotFlags+10       ; B95D
    BEQ B17C_B989               ; B960
    LDA B17C_A023               ; B962
    STA $04                     ; B965
    LDA B17C_A024               ; B967
    STA $05                     ; B96A
    LDA B17C_A065               ; B96C
    CLC                         ; B96F
    ADC #$14                    ; B970
    STA $02                     ; B972
    LDA B17C_A066               ; B974
    STA $03                     ; B977
    LDA #$02                    ; B979
    STA $06                     ; B97B
    LDA #$02                    ; B97D
    STA $07                     ; B97F
    JSR QueueScreenBlock        ; B981
    LDA #$00                    ; B984
    STA PieceSlotFlags+10       ; B986
B17C_B989:
    RTS                         ; B989
MarkPieceSlot6:
; $0680/$067F, image A017 at A065 + 24
    LDA PieceSlotFlags+13       ; B98A
    BEQ B17C_B9B6               ; B98D
    LDA B17C_A017               ; B98F
    STA $04                     ; B992
    LDA B17C_A018               ; B994
    STA $05                     ; B997
    LDA B17C_A065               ; B999
    CLC                         ; B99C
    ADC #$18                    ; B99D
    STA $02                     ; B99F
    LDA B17C_A066               ; B9A1
    STA $03                     ; B9A4
    LDA #$02                    ; B9A6
    STA $06                     ; B9A8
    LDA #$02                    ; B9AA
    STA $07                     ; B9AC
    JSR QueueScreenBlock        ; B9AE
    LDA #$01                    ; B9B1
    STA PieceSlotFlags+12       ; B9B3
B17C_B9B6:
    RTS                         ; B9B6
UnmarkPieceSlot6:
; image A025
    LDA PieceSlotFlags+13       ; B9B7
    EOR PieceSlotFlags+12       ; B9BA
    BEQ B17C_B9E6               ; B9BD
    LDA B17C_A025               ; B9BF
    STA $04                     ; B9C2
    LDA B17C_A026               ; B9C4
    STA $05                     ; B9C7
    LDA B17C_A065               ; B9C9
    CLC                         ; B9CC
    ADC #$18                    ; B9CD
    STA $02                     ; B9CF
    LDA B17C_A066               ; B9D1
    STA $03                     ; B9D4
    LDA #$02                    ; B9D6
    STA $06                     ; B9D8
    LDA #$02                    ; B9DA
    STA $07                     ; B9DC
    JSR QueueScreenBlock        ; B9DE
    LDA #$00                    ; B9E1
    STA PieceSlotFlags+12       ; B9E3
B17C_B9E6:
    RTS                         ; B9E6
RunDemoScript:
; demo step $0630 (0-$1F): target ($062B,$062C) of the step for RunDemoMove
    LDA DemoStep                ; B9E7
    BNE B17C_B9EF               ; B9EA
    JMP B17C_BB28               ; B9EC
B17C_B9EF:
    LDA DemoStep                ; B9EF
    CMP #$01                    ; B9F2
    BNE B17C_B9F9               ; B9F4
    JMP B17C_BB38               ; B9F6
B17C_B9F9:
    LDA DemoStep                ; B9F9
    CMP #$02                    ; B9FC
    BNE B17C_BA03               ; B9FE
    JMP B17C_BB48               ; BA00
B17C_BA03:
    LDA DemoStep                ; BA03
    CMP #$03                    ; BA06
    BNE B17C_BA0D               ; BA08
    JMP B17C_BB58               ; BA0A
B17C_BA0D:
    LDA DemoStep                ; BA0D
    CMP #$04                    ; BA10
    BNE B17C_BA17               ; BA12
    JMP B17C_BB68               ; BA14
B17C_BA17:
    LDA DemoStep                ; BA17
    CMP #$05                    ; BA1A
    BNE B17C_BA21               ; BA1C
    JMP B17C_BB78               ; BA1E
B17C_BA21:
    LDA DemoStep                ; BA21
    CMP #$06                    ; BA24
    BNE B17C_BA2B               ; BA26
    JMP B17C_BB88               ; BA28
B17C_BA2B:
    LDA DemoStep                ; BA2B
    CMP #$07                    ; BA2E
    BNE B17C_BA35               ; BA30
    JMP B17C_BB98               ; BA32
B17C_BA35:
    LDA DemoStep                ; BA35
    CMP #$08                    ; BA38
    BNE B17C_BA3F               ; BA3A
    JMP B17C_BBA8               ; BA3C
B17C_BA3F:
    LDA DemoStep                ; BA3F
    CMP #$09                    ; BA42
    BNE B17C_BA49               ; BA44
    JMP B17C_BBB8               ; BA46
B17C_BA49:
    LDA DemoStep                ; BA49
    CMP #$0A                    ; BA4C
    BNE B17C_BA53               ; BA4E
    JMP B17C_BBC8               ; BA50
B17C_BA53:
    LDA DemoStep                ; BA53
    CMP #$0B                    ; BA56
    BNE B17C_BA5D               ; BA58
    JMP B17C_BBD8               ; BA5A
B17C_BA5D:
    LDA DemoStep                ; BA5D
    CMP #$0C                    ; BA60
    BNE B17C_BA67               ; BA62
    JMP B17C_BBE8               ; BA64
B17C_BA67:
    LDA DemoStep                ; BA67
    CMP #$0D                    ; BA6A
    BNE B17C_BA71               ; BA6C
    JMP B17C_BBF8               ; BA6E
B17C_BA71:
    LDA DemoStep                ; BA71
    CMP #$0E                    ; BA74
    BNE B17C_BA7B               ; BA76
    JMP B17C_BC08               ; BA78
B17C_BA7B:
    LDA DemoStep                ; BA7B
    CMP #$0F                    ; BA7E
    BNE B17C_BA85               ; BA80
    JMP B17C_BC18               ; BA82
B17C_BA85:
    LDA DemoStep                ; BA85
    CMP #$10                    ; BA88
    BNE B17C_BA8F               ; BA8A
    JMP B17C_BC28               ; BA8C
B17C_BA8F:
    LDA DemoStep                ; BA8F
    CMP #$11                    ; BA92
    BNE B17C_BA99               ; BA94
    JMP B17C_BC38               ; BA96
B17C_BA99:
    LDA DemoStep                ; BA99
    CMP #$12                    ; BA9C
    BNE B17C_BAA3               ; BA9E
    JMP B17C_BC48               ; BAA0
B17C_BAA3:
    LDA DemoStep                ; BAA3
    CMP #$13                    ; BAA6
    BNE B17C_BAAD               ; BAA8
    JMP B17C_BC58               ; BAAA
B17C_BAAD:
    LDA DemoStep                ; BAAD
    CMP #$14                    ; BAB0
    BNE B17C_BAB7               ; BAB2
    JMP B17C_BC68               ; BAB4
B17C_BAB7:
    LDA DemoStep                ; BAB7
    CMP #$15                    ; BABA
    BNE B17C_BAC1               ; BABC
    JMP B17C_BC78               ; BABE
B17C_BAC1:
    LDA DemoStep                ; BAC1
    CMP #$16                    ; BAC4
    BNE B17C_BACB               ; BAC6
    JMP B17C_BC88               ; BAC8
B17C_BACB:
    LDA DemoStep                ; BACB
    CMP #$17                    ; BACE
    BNE B17C_BAD5               ; BAD0
    JMP B17C_BC98               ; BAD2
B17C_BAD5:
    LDA DemoStep                ; BAD5
    CMP #$18                    ; BAD8
    BNE B17C_BADF               ; BADA
    JMP B17C_BCA8               ; BADC
B17C_BADF:
    LDA DemoStep                ; BADF
    CMP #$19                    ; BAE2
    BNE B17C_BAE9               ; BAE4
    JMP B17C_BCB8               ; BAE6
B17C_BAE9:
    LDA DemoStep                ; BAE9
    CMP #$1A                    ; BAEC
    BNE B17C_BAF3               ; BAEE
    JMP B17C_BCC8               ; BAF0
B17C_BAF3:
    LDA DemoStep                ; BAF3
    CMP #$1B                    ; BAF6
    BNE B17C_BAFD               ; BAF8
    JMP B17C_BCD8               ; BAFA
B17C_BAFD:
    LDA DemoStep                ; BAFD
    CMP #$1C                    ; BB00
    BNE B17C_BB07               ; BB02
    JMP B17C_BCE8               ; BB04
B17C_BB07:
    LDA DemoStep                ; BB07
    CMP #$1D                    ; BB0A
    BNE B17C_BB11               ; BB0C
    JMP B17C_BCE9               ; BB0E
B17C_BB11:
    LDA DemoStep                ; BB11
    CMP #$1E                    ; BB14
    BNE B17C_BB1B               ; BB16
    JMP B17C_BCEA               ; BB18
B17C_BB1B:
    LDA DemoStep                ; BB1B
    CMP #$1F                    ; BB1E
    BNE B17C_BB25               ; BB20
    JMP B17C_BCEB               ; BB22
B17C_BB25:
    JMP B17C_BCEC               ; BB25
B17C_BB28:
    LDA #$B8                    ; BB28
    STA DemoTargetX             ; BB2A
    LDA #$D0                    ; BB2D
    STA DemoTargetY             ; BB2F
    JSR RunDemoMove             ; BB32
    JMP B17C_BCEC               ; BB35
B17C_BB38:
    LDA #$53                    ; BB38
    STA DemoTargetX             ; BB3A
    LDA #$28                    ; BB3D
    STA DemoTargetY             ; BB3F
    JSR RunDemoMove             ; BB42
    JMP B17C_BCEC               ; BB45
B17C_BB48:
    LDA #$53                    ; BB48
    STA DemoTargetX             ; BB4A
    LDA #$45                    ; BB4D
    STA DemoTargetY             ; BB4F
    JSR RunDemoMove             ; BB52
    JMP B17C_BCEC               ; BB55
B17C_BB58:
    LDA #$53                    ; BB58
    STA DemoTargetX             ; BB5A
    LDA #$55                    ; BB5D
    STA DemoTargetY             ; BB5F
    JSR RunDemoMove             ; BB62
    JMP B17C_BCEC               ; BB65
B17C_BB68:
    LDA #$53                    ; BB68
    STA DemoTargetX             ; BB6A
    LDA #$65                    ; BB6D
    STA DemoTargetY             ; BB6F
    JSR RunDemoMove             ; BB72
    JMP B17C_BCEC               ; BB75
B17C_BB78:
    LDA #$53                    ; BB78
    STA DemoTargetX             ; BB7A
    LDA #$75                    ; BB7D
    STA DemoTargetY             ; BB7F
    JSR RunDemoMove             ; BB82
    JMP B17C_BCEC               ; BB85
B17C_BB88:
    LDA #$53                    ; BB88
    STA DemoTargetX             ; BB8A
    LDA #$85                    ; BB8D
    STA DemoTargetY             ; BB8F
    JSR RunDemoMove             ; BB92
    JMP B17C_BCEC               ; BB95
B17C_BB98:
    LDA #$53                    ; BB98
    STA DemoTargetX             ; BB9A
    LDA #$95                    ; BB9D
    STA DemoTargetY             ; BB9F
    JSR RunDemoMove             ; BBA2
    JMP B17C_BCEC               ; BBA5
B17C_BBA8:
    LDA #$53                    ; BBA8
    STA DemoTargetX             ; BBAA
    LDA #$A5                    ; BBAD
    STA DemoTargetY             ; BBAF
    JSR RunDemoMove             ; BBB2
    JMP B17C_BCEC               ; BBB5
B17C_BBB8:
    LDA #$D8                    ; BBB8
    STA DemoTargetX             ; BBBA
    LDA #$D0                    ; BBBD
    STA DemoTargetY             ; BBBF
    JSR RunDemoMove             ; BBC2
    JMP B17C_BCEC               ; BBC5
B17C_BBC8:
    LDA #$90                    ; BBC8
    STA DemoTargetX             ; BBCA
    LDA #$9C                    ; BBCD
    STA DemoTargetY             ; BBCF
    JSR RunDemoMove             ; BBD2
    JMP B17C_BCEC               ; BBD5
B17C_BBD8:
    LDA #$A8                    ; BBD8
    STA DemoTargetX             ; BBDA
    LDA #$7C                    ; BBDD
    STA DemoTargetY             ; BBDF
    JSR RunDemoMove             ; BBE2
    JMP B17C_BCEC               ; BBE5
B17C_BBE8:
    LDA #$15                    ; BBE8
    STA DemoTargetX             ; BBEA
    LDA #$D0                    ; BBED
    STA DemoTargetY             ; BBEF
    JSR RunDemoMove             ; BBF2
    JMP B17C_BCEC               ; BBF5
B17C_BBF8:
    LDA #$90                    ; BBF8
    STA DemoTargetX             ; BBFA
    LDA #$9C                    ; BBFD
    STA DemoTargetY             ; BBFF
    JSR RunDemoMove             ; BC02
    JMP B17C_BCEC               ; BC05
B17C_BC08:
    LDA #$B0                    ; BC08
    STA DemoTargetX             ; BC0A
    LDA #$60                    ; BC0D
    STA DemoTargetY             ; BC0F
    JSR RunDemoMove             ; BC12
    JMP B17C_BCEC               ; BC15
B17C_BC18:
    LDA #$B0                    ; BC18
    STA DemoTargetX             ; BC1A
    LDA #$60                    ; BC1D
    STA DemoTargetY             ; BC1F
    JSR RunDemoMove             ; BC22
    JMP B17C_BCEC               ; BC25
B17C_BC28:
    LDA #$B0                    ; BC28
    STA DemoTargetX             ; BC2A
    LDA #$60                    ; BC2D
    STA DemoTargetY             ; BC2F
    JSR RunDemoMove             ; BC32
    JMP B17C_BCEC               ; BC35
B17C_BC38:
    LDA #$15                    ; BC38
    STA DemoTargetX             ; BC3A
    LDA #$D0                    ; BC3D
    STA DemoTargetY             ; BC3F
    JSR RunDemoMove             ; BC42
    JMP B17C_BCEC               ; BC45
B17C_BC48:
    LDA #$58                    ; BC48
    STA DemoTargetX             ; BC4A
    LDA #$A8                    ; BC4D
    STA DemoTargetY             ; BC4F
    JSR RunDemoMove             ; BC52
    JMP B17C_BCEC               ; BC55
B17C_BC58:
    LDA #$98                    ; BC58
    STA DemoTargetX             ; BC5A
    LDA #$D0                    ; BC5D
    STA DemoTargetY             ; BC5F
    JSR RunDemoMove             ; BC62
    JMP B17C_BCEC               ; BC65
B17C_BC68:
    LDA #$68                    ; BC68
    STA DemoTargetX             ; BC6A
    LDA #$A8                    ; BC6D
    STA DemoTargetY             ; BC6F
    JSR RunDemoMove             ; BC72
    JMP B17C_BCEC               ; BC75
B17C_BC78:
    LDA #$78                    ; BC78
    STA DemoTargetX             ; BC7A
    LDA #$A8                    ; BC7D
    STA DemoTargetY             ; BC7F
    JSR RunDemoMove             ; BC82
    JMP B17C_BCEC               ; BC85
B17C_BC88:
    LDA #$90                    ; BC88
    STA DemoTargetX             ; BC8A
    LDA #$A8                    ; BC8D
    STA DemoTargetY             ; BC8F
    JSR RunDemoMove             ; BC92
    JMP B17C_BCEC               ; BC95
B17C_BC98:
    LDA #$A0                    ; BC98
    STA DemoTargetX             ; BC9A
    LDA #$A8                    ; BC9D
    STA DemoTargetY             ; BC9F
    JSR RunDemoMove             ; BCA2
    JMP B17C_BCEC               ; BCA5
B17C_BCA8:
    LDA #$B0                    ; BCA8
    STA DemoTargetX             ; BCAA
    LDA #$A8                    ; BCAD
    STA DemoTargetY             ; BCAF
    JSR RunDemoMove             ; BCB2
    JMP B17C_BCEC               ; BCB5
B17C_BCB8:
    LDA #$C0                    ; BCB8
    STA DemoTargetX             ; BCBA
    LDA #$A8                    ; BCBD
    STA DemoTargetY             ; BCBF
    JSR RunDemoMove             ; BCC2
    JMP B17C_BCEC               ; BCC5
B17C_BCC8:
    LDA #$D0                    ; BCC8
    STA DemoTargetX             ; BCCA
    LDA #$A8                    ; BCCD
    STA DemoTargetY             ; BCCF
    JSR RunDemoMove             ; BCD2
    JMP B17C_BCEC               ; BCD5
B17C_BCD8:
    LDA #$26                    ; BCD8
    STA DemoTargetX             ; BCDA
    LDA #$AA                    ; BCDD
    STA DemoTargetY             ; BCDF
    JSR RunDemoMove             ; BCE2
    JMP B17C_BCEC               ; BCE5
B17C_BCE8:
    NOP                         ; BCE8
B17C_BCE9:
    NOP                         ; BCE9
B17C_BCEA:
    NOP                         ; BCEA
B17C_BCEB:
    NOP                         ; BCEB
B17C_BCEC:
    RTS                         ; BCEC
RunDemoMove:
; demo step: cursor ($0644,$0646) toward target ($062B,$062C); once there, counts $0631 down from $0632, then HandleAButton and the next step $0630 + 1
    LDA CursorX                 ; BCED
    STA DemoCursorX             ; BCF0
    LDA CursorY                 ; BCF3
    STA DemoCursorY             ; BCF6
    LDA #$00                    ; BCF9
    STA DemoAtTarget            ; BCFB
    JSR MoveCursorTowardTarget  ; BCFE
    LDA DemoAtTarget            ; BD01
    BNE B17C_BD09               ; BD04
    JMP B17C_BD25               ; BD06
B17C_BD09:
    DEC DemoWait                ; BD09
    LDA DemoWait                ; BD0C
    BEQ B17C_BD14               ; BD0F
    JMP B17C_BD25               ; BD11
B17C_BD14:
    LDA DemoWaitReload          ; BD14
    STA DemoWait                ; BD17
    JSR HandleAButton           ; BD1A
    INC DemoStep                ; BD1D
    LDA #$00                    ; BD20
    STA DemoAtTarget            ; BD22
B17C_BD25:
    RTS                         ; BD25
CountDemoTimer:
; 16-bit $0627/$0628 + 1; at $2000 frames $0626 = 1 (the title then starts the demonstration)
    LDA DemoTimer               ; BD26
    CLC                         ; BD29
    ADC #$01                    ; BD2A
    STA DemoTimer               ; BD2C
    LDA DemoTimer+1             ; BD2F
    ADC #$00                    ; BD32
    STA DemoTimer+1             ; BD34
    LDA DemoTimer+1             ; BD37
    CMP #$20                    ; BD3A
    BCC B17C_BD43               ; BD3C
    LDA #$01                    ; BD3E
    STA DemoMode                ; BD40
B17C_BD43:
    RTS                         ; BD43
DrawGridSquare:
; queues the 2 x 2 tile block ($0635) at grid column $0767, row $0768 (base A068, $40 per row, 2 per column)
    LDA BlockPtr                ; BD44
    STA $04                     ; BD47
    LDA BlockPtr+1              ; BD49
    STA $05                     ; BD4C
    LDA B17C_A068               ; BD4E
    STA $02                     ; BD51
    LDA B17C_A069               ; BD53
    STA $03                     ; BD56
    LDY SplitTens               ; BD58
    TYA                         ; BD5B
    BEQ B17C_BD6D               ; BD5C
B17C_BD5E:
    DEY                         ; BD5E
    LDA $02                     ; BD5F
    CLC                         ; BD61
    ADC #$40                    ; BD62
    STA $02                     ; BD64
    BCC B17C_BD6A               ; BD66
    INC $03                     ; BD68
B17C_BD6A:
    TYA                         ; BD6A
    BNE B17C_BD5E               ; BD6B
B17C_BD6D:
    ASL SplitUnits              ; BD6D
    LDA $02                     ; BD70
    CLC                         ; BD72
    ADC SplitUnits              ; BD73
    STA $02                     ; BD76
    BCC B17C_BD7C               ; BD78
    INC $03                     ; BD7A
B17C_BD7C:
    LDA $02                     ; BD7C
    STA $0633                   ; BD7E
    LDA $03                     ; BD81
    STA $0634                   ; BD83
    LDA #$02                    ; BD86
    STA $06                     ; BD88
    LDA #$02                    ; BD8A
    STA $07                     ; BD8C
    JSR QueueScreenBlock        ; BD8E
    RTS                         ; BD91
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
