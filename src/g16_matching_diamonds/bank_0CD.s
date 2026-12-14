; Matching Diamonds -- bank $0CD, file $19A000-$19BFFF, CPU $A000-$BFFF
; code 3362 bytes, CPU data 18, graphics 0, untouched 5517
.segment "BANK_0CD"

    .byte $0D
PixelToBoardCell:
; X/Y pixel -> column ($X-$40)/16 in $0614, row ($Y-$20)/16 in $0613, cell row*11+column in $060B
    TXA                         ; A001
    SEC                         ; A002
    SBC #$40                    ; A003
    LSR A                       ; A005
    LSR A                       ; A006
    LSR A                       ; A007
    LSR A                       ; A008
    STA $0614                   ; A009
    TYA                         ; A00C
    SEC                         ; A00D
    SBC #$20                    ; A00E
    LSR A                       ; A010
    LSR A                       ; A011
    LSR A                       ; A012
    LSR A                       ; A013
    STA $0613                   ; A014
    LDA #$00                    ; A017
    STA $060B                   ; A019
    STA $060D                   ; A01C
B0CD_A01F:
    LDA $060B                   ; A01F
    CLC                         ; A022
    ADC $0613                   ; A023
    STA $060B                   ; A026
    INC $060D                   ; A029
    LDA $060D                   ; A02C
    CMP #$0B                    ; A02F
    BCC B0CD_A01F               ; A031
    LDA $060B                   ; A033
    CLC                         ; A036
    ADC $0614                   ; A037
    STA $060B                   ; A03A
    RTS                         ; A03D
QueueBoardCellTile:
; 2x2 block with offset $060C to the screen address of cell Y ($D409/$D48D); EndFrame every 3rd call
    LDA $060C                   ; A03E
    STA $04                     ; A041
    LDA #$04                    ; A043
    STA $05                     ; A045
    LDA LD409,Y                 ; A047
    STA $02                     ; A04A
    LDA LD48D,Y                 ; A04C
    STA $03                     ; A04F
    LDA #$02                    ; A051
    STA $07                     ; A053
    STA $06                     ; A055
    JSR QueueScreenBlock        ; A057
    LDA $060C                   ; A05A
    STA $04                     ; A05D
    LDA #$04                    ; A05F
    STA $05                     ; A061
    LDA LD409,Y                 ; A063
    STA $02                     ; A066
    LDA LD48D,Y                 ; A068
    STA $03                     ; A06B
    LDA #$02                    ; A06D
    STA $07                     ; A06F
    STA $06                     ; A071
    JSR QueueScreenBlock_2      ; A073
    INC $0648                   ; A076
    LDA $0648                   ; A079
    CMP #$03                    ; A07C
    BCC B0CD_A088               ; A07E
    LDA #$00                    ; A080
    STA $0648                   ; A082
    JSR EndFrame                ; A085
B0CD_A088:
    RTS                         ; A088
BoardCellToPixel:
; cell $0628 -> pixel X $063A/$0620 and Y $063B/$061F from its screen address
    LDY $0628                   ; A089
    LDA LD409,Y                 ; A08C
    LSR A                       ; A08F
    LSR A                       ; A090
    LSR A                       ; A091
    LSR A                       ; A092
    LSR A                       ; A093
    STA $060D                   ; A094
    INC $060D                   ; A097
    LDA $060D                   ; A09A
    ASL A                       ; A09D
    ASL A                       ; A09E
    ASL A                       ; A09F
    STA $061F                   ; A0A0
    LDA LD48D,Y                 ; A0A3
B0CD_A0A6:
    BEQ B0CD_A0BD               ; A0A6
    STA $060D                   ; A0A8
    LDA $061F                   ; A0AB
    CLC                         ; A0AE
    ADC #$40                    ; A0AF
    STA $061F                   ; A0B1
    DEC $060D                   ; A0B4
    LDA $060D                   ; A0B7
    JMP B0CD_A0A6               ; A0BA
B0CD_A0BD:
    LDA $061F                   ; A0BD
    STA $063B                   ; A0C0
    LDA LD409,Y                 ; A0C3
    LSR A                       ; A0C6
    LSR A                       ; A0C7
    LSR A                       ; A0C8
    LSR A                       ; A0C9
    LSR A                       ; A0CA
    ASL A                       ; A0CB
    ASL A                       ; A0CC
    ASL A                       ; A0CD
    ASL A                       ; A0CE
    ASL A                       ; A0CF
    STA $060D                   ; A0D0
    LDA LD409,Y                 ; A0D3
    SEC                         ; A0D6
    SBC $060D                   ; A0D7
    STA $060D                   ; A0DA
    INC $060D                   ; A0DD
    LDA $060D                   ; A0E0
    ASL A                       ; A0E3
    ASL A                       ; A0E4
    ASL A                       ; A0E5
    STA $0620                   ; A0E6
    STA $063A                   ; A0E9
    RTS                         ; A0EC
StartTileMoveLeft:
; Left held with a tile (ReadCursorPad): unless the lift is in the way or a move/match runs, sound $16 and, if the cell left of the cursor is empty, target pixel $0696/$0697 and $063C = 1
    LDY $068A                   ; A0ED
    LDA LD533,Y                 ; A0F0
    CMP #$00                    ; A0F3
    BEQ B0CD_A163               ; A0F5
    CLC                         ; A0F7
; data region $19A0F8-$19A162 (code): bank 0CD $A0F8-$A163: reached from the not-taken side of BEQ $A0F5
    ADC #$10                    ; A0F8
    CMP $0603                   ; A0FA
    BNE B0CD_A10D               ; A0FD
    LDA $061C                   ; A0FF
    SEC                         ; A102
    SBC #$02                    ; A103
    CMP $0605                   ; A105
    BCS B0CD_A10D               ; A108
    JMP B0CD_A1D7               ; A10A
B0CD_A10D:
    LDA $061A                   ; A10D
    SEC                         ; A110
    SBC #$03                    ; A111
    STA $060D                   ; A113
    LDA $0603                   ; A116
    CMP $060D                   ; A119
    BCS B0CD_A121               ; A11C
    JMP B0CD_A163               ; A11E
B0CD_A121:
    LDA $061A                   ; A121
    CLC                         ; A124
    ADC #$03                    ; A125
    STA $060D                   ; A127
    LDA $0603                   ; A12A
    CMP $060D                   ; A12D
    BCC B0CD_A135               ; A130
    JMP B0CD_A163               ; A132
B0CD_A135:
    LDA $061C                   ; A135
    SEC                         ; A138
    SBC $0605                   ; A139
    CMP #$14                    ; A13C
    BCC B0CD_A143               ; A13E
    JMP B0CD_A163               ; A140
B0CD_A143:
    LDA $068A                   ; A143
    .byte $C9,$03,$F0,$23,$B9,$53,$D5,$38,$E9,$11,$CD,$05,$06,$F0,$18,$B9
    .byte $63,$D5,$38,$E9,$11,$CD,$05,$06,$F0,$0D,$4C,$D7,$A1
B0CD_A163:
    LDA $063E                   ; A163
    CMP #$03                    ; A166
    BNE B0CD_A16D               ; A168
    JMP B0CD_A1D7               ; A16A
B0CD_A16D:
    LDA $063D                   ; A16D
    CMP #$02                    ; A170
    BEQ B0CD_A1D7               ; A172
    LDA $063C                   ; A174
    CMP #$01                    ; A177
    BEQ B0CD_A1D7               ; A179
    LDA $0659                   ; A17B
    CMP #$00                    ; A17E
    BNE B0CD_A1D7               ; A180
    LDA #$16                    ; A182
    STA $05CD                   ; A184
    LDA $0603                   ; A187
    SEC                         ; A18A
    SBC #$08                    ; A18B
    STA $0625                   ; A18D
    LDX $0625                   ; A190
    LDY $0605                   ; A193
    JSR PixelToBoardCell        ; A196
    LDA $060B                   ; A199
    SEC                         ; A19C
    SBC #$01                    ; A19D
    STA $0615                   ; A19F
    LDY $0615                   ; A1A2
    LDA $06E0,Y                 ; A1A5
    CMP #$00                    ; A1A8
    BNE B0CD_A1D7               ; A1AA
    LDA #$01                    ; A1AC
    STA $0635                   ; A1AE
    LDA $060B                   ; A1B1
    STA $0631                   ; A1B4
    LDA $0615                   ; A1B7
    STA $0628                   ; A1BA
    JSR BoardCellToPixel        ; A1BD
    LDA $063A                   ; A1C0
    STA $0696                   ; A1C3
    LDA $063B                   ; A1C6
    STA $0697                   ; A1C9
    LDA $0697                   ; A1CC
    STA $0605                   ; A1CF
    LDA #$01                    ; A1D2
    STA $063C                   ; A1D4
B0CD_A1D7:
    RTS                         ; A1D7
StartTileMoveRight:
; Right held with a tile: as StartTileMoveLeft for the cell right of the cursor, $063D = 2
    LDY $068A                   ; A1D8
    LDA LD533,Y                 ; A1DB
    CMP #$00                    ; A1DE
    BEQ B0CD_A247               ; A1E0
    SEC                         ; A1E2
; data region $19A1E3-$19A246 (code): bank 0CD $A1E3-$A247: reached from the not-taken side of BEQ $A1E0
    SBC #$10                    ; A1E3
    CMP $0603                   ; A1E5
    BNE B0CD_A1F8               ; A1E8
    LDA $061C                   ; A1EA
    SEC                         ; A1ED
    SBC #$06                    ; A1EE
    CMP $0605                   ; A1F0
    BCS B0CD_A1F8               ; A1F3
    JMP B0CD_A1D7               ; A1F5
B0CD_A1F8:
    LDA $061A                   ; A1F8
    SEC                         ; A1FB
    SBC #$03                    ; A1FC
    STA $060D                   ; A1FE
    LDA $0603                   ; A201
    CMP $060D                   ; A204
    BCS B0CD_A20C               ; A207
    JMP B0CD_A247               ; A209
B0CD_A20C:
    LDA $061A                   ; A20C
    CLC                         ; A20F
    ADC #$03                    ; A210
    STA $060D                   ; A212
    LDA $0603                   ; A215
    CMP $060D                   ; A218
    BCC B0CD_A220               ; A21B
    JMP B0CD_A247               ; A21D
B0CD_A220:
    LDA $061C                   ; A220
    SEC                         ; A223
    SBC $0605                   ; A224
    CMP #$14                    ; A227
    BCC B0CD_A22E               ; A229
    JMP B0CD_A247               ; A22B
B0CD_A22E:
    LDA LD553,Y                 ; A22E
    SEC                         ; A231
    SBC #$11                    ; A232
    CMP $0605                   ; A234
    BEQ B0CD_A24E               ; A237
    LDA LD563,Y                 ; A239
    SEC                         ; A23C
    SBC #$11                    ; A23D
    CMP $0605                   ; A23F
    BEQ B0CD_A24E               ; A242
    JMP B0CD_A2B8               ; A244
B0CD_A247:
    LDA $063E                   ; A247
    CMP #$03                    ; A24A
    BEQ B0CD_A2B8               ; A24C
B0CD_A24E:
    LDA $063D                   ; A24E
    CMP #$02                    ; A251
    BEQ B0CD_A2B8               ; A253
    LDA $063C                   ; A255
    CMP #$01                    ; A258
    BEQ B0CD_A2B8               ; A25A
    LDA $0659                   ; A25C
    CMP #$00                    ; A25F
    BNE B0CD_A2B8               ; A261
    LDA #$16                    ; A263
    STA $05CD                   ; A265
    LDA $0603                   ; A268
    SEC                         ; A26B
    SBC #$08                    ; A26C
    STA $0625                   ; A26E
    LDX $0625                   ; A271
    LDY $0605                   ; A274
    JSR PixelToBoardCell        ; A277
    LDA $060B                   ; A27A
    CLC                         ; A27D
    ADC #$01                    ; A27E
    STA $0615                   ; A280
    LDY $0615                   ; A283
    LDA $06E0,Y                 ; A286
    CMP #$00                    ; A289
    BNE B0CD_A2B8               ; A28B
    LDA #$01                    ; A28D
    STA $0635                   ; A28F
    LDA $060B                   ; A292
    STA $0631                   ; A295
    LDA $0615                   ; A298
    STA $0628                   ; A29B
    JSR BoardCellToPixel        ; A29E
    LDA $063A                   ; A2A1
    STA $0696                   ; A2A4
    LDA $063B                   ; A2A7
    STA $0697                   ; A2AA
    LDA $0697                   ; A2AD
    STA $0605                   ; A2B0
    LDA #$02                    ; A2B3
    STA $063D                   ; A2B5
B0CD_A2B8:
    RTS                         ; A2B8
StartTileFallAndDrops:
; holding a tile, no move running: if the cell below (cell + 11) is empty, target $0696/$0697 and $063E = 3; then DropTilesAboveCell for the vacated cell $0631 and each listed cell $06D0 ($065B), and $0656 = 1 (FindMatches)
    LDA $0600                   ; A2B9
    CMP #$25                    ; A2BC
    BNE B0CD_A2C3               ; A2BE
    JMP B0CD_A323               ; A2C0
B0CD_A2C3:
    LDA $063C                   ; A2C3
    CMP #$00                    ; A2C6
    BEQ B0CD_A2CD               ; A2C8
    JMP B0CD_A35B               ; A2CA
B0CD_A2CD:
    LDA $063D                   ; A2CD
    CMP #$00                    ; A2D0
    BEQ B0CD_A2D7               ; A2D2
    JMP B0CD_A35B               ; A2D4
B0CD_A2D7:
    LDA $063E                   ; A2D7
    CMP #$00                    ; A2DA
    BEQ B0CD_A2E1               ; A2DC
    JMP B0CD_A323               ; A2DE
B0CD_A2E1:
    LDA $0603                   ; A2E1
    SEC                         ; A2E4
    SBC #$08                    ; A2E5
    STA $0625                   ; A2E7
    LDX $0625                   ; A2EA
    LDX $0603                   ; A2ED
    LDY $0605                   ; A2F0
    JSR PixelToBoardCell        ; A2F3
    LDA $060B                   ; A2F6
    CLC                         ; A2F9
    ADC #$0B                    ; A2FA
    STA $060D                   ; A2FC
    LDX $060D                   ; A2FF
    LDA $06E0,X                 ; A302
    CMP #$00                    ; A305
    BNE B0CD_A323               ; A307
    LDA $060D                   ; A309
    STA $0628                   ; A30C
    JSR BoardCellToPixel        ; A30F
    LDA $063A                   ; A312
    STA $0696                   ; A315
    LDA $063B                   ; A318
    STA $0697                   ; A31B
    LDA #$03                    ; A31E
    STA $063E                   ; A320
B0CD_A323:
    LDA $0631                   ; A323
    CMP #$00                    ; A326
    BEQ B0CD_A33A               ; A328
    STA $0629                   ; A32A
    JSR DropTilesAboveCell      ; A32D
    LDA #$01                    ; A330
    STA $0656                   ; A332
    LDA #$00                    ; A335
    STA $0631                   ; A337
B0CD_A33A:
    LDA #$00                    ; A33A
    STA $0632                   ; A33C
B0CD_A33F:
    LDY $0632                   ; A33F
    LDA $06D0,Y                 ; A342
    STA $0629                   ; A345
    JSR DropTilesAboveCell      ; A348
    INC $0632                   ; A34B
    LDA $0632                   ; A34E
    CMP $065B                   ; A351
    BCC B0CD_A33F               ; A354
    LDA #$01                    ; A356
    STA $0656                   ; A358
B0CD_A35B:
    RTS                         ; A35B
DropTilesAboveCell:
; from cell $0629 upwards, moves each tile one cell down (board and screen) until an empty or $0B cell
    LDA $0629                   ; A35C
    CMP #$00                    ; A35F
    BNE B0CD_A366               ; A361
    JMP B0CD_A44C               ; A363
B0CD_A366:
    LDA #$00                    ; A366
    STA $0657                   ; A368
    LDA $0629                   ; A36B
    CLC                         ; A36E
    ADC #$0B                    ; A36F
    STA $0633                   ; A371
    LDY $0633                   ; A374
    LDA $06E0,Y                 ; A377
    CMP #$00                    ; A37A
    BNE B0CD_A38A               ; A37C
    LDX $0632                   ; A37E
    LDA $0633                   ; A381
    STA $06D0,X                 ; A384
    JMP B0CD_A392               ; A387
B0CD_A38A:
    LDX $0632                   ; A38A
    LDA #$00                    ; A38D
    STA $06D0,X                 ; A38F
B0CD_A392:
    LDA $0629                   ; A392
    SEC                         ; A395
    SBC #$0B                    ; A396
    STA $060D                   ; A398
    LDY $060D                   ; A39B
    LDA $06E0,Y                 ; A39E
    CMP #$00                    ; A3A1
    BNE B0CD_A3A8               ; A3A3
    JMP B0CD_A44C               ; A3A5
B0CD_A3A8:
    LDA $06E0,Y                 ; A3A8
    CMP #$0B                    ; A3AB
    BNE B0CD_A3B2               ; A3AD
    JMP B0CD_A44C               ; A3AF
B0CD_A3B2:
    LDY $060D                   ; A3B2
    LDX $0629                   ; A3B5
    LDA #$00                    ; A3B8
    STA $0625                   ; A3BA
    LDA $06E0,Y                 ; A3BD
    STA $0615                   ; A3C0
    DEC $0615                   ; A3C3
B0CD_A3C6:
    LDA $0615                   ; A3C6
    BEQ B0CD_A3DA               ; A3C9
    LDA $0625                   ; A3CB
    CLC                         ; A3CE
    ADC #$02                    ; A3CF
    STA $0625                   ; A3D1
    DEC $0615                   ; A3D4
    JMP B0CD_A3C6               ; A3D7
B0CD_A3DA:
    LDA $0625                   ; A3DA
    STA $0649                   ; A3DD
    LDA #$04                    ; A3E0
    STA $0650                   ; A3E2
    LDA LD409,X                 ; A3E5
    STA $0651                   ; A3E8
    LDA LD48D,X                 ; A3EB
    STA $0652                   ; A3EE
    LDA #$02                    ; A3F1
    STA $0653                   ; A3F3
    LDA #$02                    ; A3F6
    STA $0654                   ; A3F8
    JSR QueueBlockPair          ; A3FB
    LDA LD409,Y                 ; A3FE
    STA $0649                   ; A401
    LDA LD48D,Y                 ; A404
    STA $0650                   ; A407
    LDA LD409,Y                 ; A40A
    STA $0651                   ; A40D
    LDA LD48D,Y                 ; A410
    STA $0652                   ; A413
    LDA #$02                    ; A416
    STA $0653                   ; A418
    LDA #$02                    ; A41B
    STA $0654                   ; A41D
    JSR QueueBlockPair          ; A420
    INC $0657                   ; A423
    CMP #$03                    ; A426
    BCC B0CD_A432               ; A428
    JSR EndFrame                ; A42A
    LDA #$00                    ; A42D
    STA $0657                   ; A42F
B0CD_A432:
    LDY $060D                   ; A432
    LDX $0629                   ; A435
    LDA $06E0,Y                 ; A438
    STA $06E0,X                 ; A43B
    LDA #$00                    ; A43E
    STA $06E0,Y                 ; A440
    LDA $060D                   ; A443
    STA $0629                   ; A446
    JMP B0CD_A392               ; A449
B0CD_A44C:
    RTS                         ; A44C
    .byte $A9,$0C,$85,$30,$20,$8A,$E1,$A9,$09,$AE,$28,$06,$AC,$27,$06,$20
    .byte $96,$E4,$60
MoveHeldTile:
; steps the held tile sprite left ($063C), right ($063D) or down ($063E) by $0645/$0646 to $0696/$0697; on arrival writes tile $0621 to the board, clears the old cell and sets $0656
    LDA $0600                   ; A460
    CMP #$25                    ; A463
    BNE B0CD_A46A               ; A465
    JMP B0CD_A5E2               ; A467
B0CD_A46A:
    LDA $063C                   ; A46A
    CMP #$01                    ; A46D
    BNE B0CD_A4E0               ; A46F
    LDA $0604                   ; A471
    SEC                         ; A474
    SBC $0646                   ; A475
    STA $0604                   ; A478
    LDA $0603                   ; A47B
    SBC $0645                   ; A47E
    STA $0603                   ; A481
    LDA $0603                   ; A484
    CMP $0696                   ; A487
    BCC B0CD_A48F               ; A48A
    JMP B0CD_A4DA               ; A48C
B0CD_A48F:
    LDA $0696                   ; A48F
    STA $0603                   ; A492
    LDA #$00                    ; A495
    STA $063C                   ; A497
    LDX $0603                   ; A49A
    LDY $0605                   ; A49D
    JSR PixelToBoardCell        ; A4A0
    LDX $060B                   ; A4A3
    LDY $068A                   ; A4A6
    LDA LD533,Y                 ; A4A9
    CMP $0603                   ; A4AC
    BEQ B0CD_A4CA               ; A4AF
    LDA $060B                   ; A4B1
    CLC                         ; A4B4
    ADC #$0B                    ; A4B5
    STA $0615                   ; A4B7
    LDY $0615                   ; A4BA
    LDA $06E0,Y                 ; A4BD
    CMP #$00                    ; A4C0
    BEQ B0CD_A4CA               ; A4C2
    LDA $0621                   ; A4C4
    STA $06E0,X                 ; A4C7
B0CD_A4CA:
    INC $060B                   ; A4CA
    LDY $060B                   ; A4CD
    LDA #$00                    ; A4D0
    STA $06E0,Y                 ; A4D2
    LDA #$01                    ; A4D5
    STA $0656                   ; A4D7
B0CD_A4DA:
    JSR DrawCursor              ; A4DA
    JMP B0CD_A5E2               ; A4DD
B0CD_A4E0:
    LDA $063D                   ; A4E0
    CMP #$02                    ; A4E3
    BNE B0CD_A556               ; A4E5
    LDA $0604                   ; A4E7
    CLC                         ; A4EA
    ADC $0646                   ; A4EB
    STA $0604                   ; A4EE
    LDA $0603                   ; A4F1
    ADC $0645                   ; A4F4
    STA $0603                   ; A4F7
    LDA $0603                   ; A4FA
    CMP $0696                   ; A4FD
    BCS B0CD_A505               ; A500
    JMP B0CD_A550               ; A502
B0CD_A505:
    LDA $0696                   ; A505
    STA $0603                   ; A508
    LDA #$00                    ; A50B
    STA $063D                   ; A50D
    LDX $0603                   ; A510
    LDY $0605                   ; A513
    JSR PixelToBoardCell        ; A516
    LDX $060B                   ; A519
    LDY $068A                   ; A51C
    LDA LD533,Y                 ; A51F
    CMP $0603                   ; A522
    BEQ B0CD_A540               ; A525
    LDA $060B                   ; A527
    CLC                         ; A52A
    ADC #$0B                    ; A52B
    STA $0615                   ; A52D
    LDY $0615                   ; A530
    LDA $06E0,Y                 ; A533
    CMP #$00                    ; A536
    BEQ B0CD_A540               ; A538
    LDA $0621                   ; A53A
    STA $06E0,X                 ; A53D
B0CD_A540:
    DEC $060B                   ; A540
    LDY $060B                   ; A543
    LDA #$00                    ; A546
    STA $06E0,Y                 ; A548
    LDA #$01                    ; A54B
    STA $0656                   ; A54D
B0CD_A550:
    JSR DrawCursor              ; A550
    JMP B0CD_A5E2               ; A553
B0CD_A556:
    LDA $063F                   ; A556
    CMP #$01                    ; A559
    BNE B0CD_A560               ; A55B
    JMP B0CD_A5E2               ; A55D
B0CD_A560:
    LDA $063E                   ; A560
    CMP #$03                    ; A563
    BNE B0CD_A5E2               ; A565
    LDA $0606                   ; A567
    CLC                         ; A56A
    ADC $0646                   ; A56B
    STA $0606                   ; A56E
    LDA $0605                   ; A571
    ADC $0645                   ; A574
    STA $0605                   ; A577
    LDA $0605                   ; A57A
    CMP $0697                   ; A57D
    BCS B0CD_A585               ; A580
    JMP B0CD_A5DC               ; A582
B0CD_A585:
    LDA $0697                   ; A585
    STA $0605                   ; A588
    LDA #$00                    ; A58B
    STA $063E                   ; A58D
    LDY $068A                   ; A590
    LDA LD533,Y                 ; A593
    CMP $0603                   ; A596
    BEQ B0CD_A5DC               ; A599
    LDX $0603                   ; A59B
    LDY $0605                   ; A59E
    JSR PixelToBoardCell        ; A5A1
    STA $060B                   ; A5A4
    LDA $060B                   ; A5A7
    CLC                         ; A5AA
    ADC #$0B                    ; A5AB
    STA $0615                   ; A5AD
    LDY $0615                   ; A5B0
    LDA $06E0,Y                 ; A5B3
    CMP #$00                    ; A5B6
    BNE B0CD_A5CE               ; A5B8
    LDA $060B                   ; A5BA
    SEC                         ; A5BD
    SBC #$0B                    ; A5BE
    STA $0615                   ; A5C0
    LDY $0615                   ; A5C3
    LDA #$00                    ; A5C6
    STA $06E0,Y                 ; A5C8
    JMP B0CD_A5DC               ; A5CB
B0CD_A5CE:
    LDA #$01                    ; A5CE
    STA $0656                   ; A5D0
    LDY $060B                   ; A5D3
    LDA $0621                   ; A5D6
    STA $06E0,Y                 ; A5D9
B0CD_A5DC:
    JSR DrawCursor              ; A5DC
    JMP B0CD_A5E2               ; A5DF
B0CD_A5E2:
    LDA #$00                    ; A5E2
    STA $063F                   ; A5E4
    RTS                         ; A5E7
CheckCursorOnButtons:
; cursor at Y $9C-$CC, X < $34: draws the highlighted button; A held sets $0694 (restart, Y < $B4) or $0695 (quit)
    LDA $0603                   ; A5E8
    CMP #$04                    ; A5EB
    BCS B0CD_A5F2               ; A5ED
    JMP B0CD_A6EA               ; A5EF
B0CD_A5F2:
    LDA $0603                   ; A5F2
    CMP #$34                    ; A5F5
    BCC B0CD_A5FC               ; A5F7
    JMP B0CD_A6EA               ; A5F9
B0CD_A5FC:
    LDA $0605                   ; A5FC
    CMP #$9C                    ; A5FF
    BCS B0CD_A606               ; A601
    JMP B0CD_A6EA               ; A603
B0CD_A606:
    LDA $0605                   ; A606
    CMP #$CC                    ; A609
    BCC B0CD_A610               ; A60B
    JMP B0CD_A6EA               ; A60D
B0CD_A610:
    LDA $0605                   ; A610
    CMP #$B4                    ; A613
    BCC B0CD_A61A               ; A615
    JMP B0CD_A67F               ; A617
B0CD_A61A:
    JSR JmpBiosKeyFun           ; A61A
    LDA PadHeld                 ; A61D
    AND #$80                    ; A61F
    BEQ B0CD_A628               ; A621
    LDA #$01                    ; A623
    STA $0694                   ; A625
B0CD_A628:
    LDA $0655                   ; A628
    CMP #$01                    ; A62B
    BNE B0CD_A632               ; A62D
    JMP B0CD_A717               ; A62F
B0CD_A632:
    LDA #$46                    ; A632
    STA $0649                   ; A634
    LDA #$04                    ; A637
    STA $0650                   ; A639
    LDA #$80                    ; A63C
    STA $0651                   ; A63E
    LDA #$02                    ; A641
    STA $0652                   ; A643
    LDA #$06                    ; A646
    STA $0653                   ; A648
    LDA #$02                    ; A64B
    STA $0654                   ; A64D
    JSR QueueBlockPair          ; A650
    JSR EndFrame                ; A653
    LDA #$C0                    ; A656
    STA $0649                   ; A658
    LDA #$02                    ; A65B
    STA $0650                   ; A65D
    LDA #$C0                    ; A660
    STA $0651                   ; A662
    LDA #$02                    ; A665
    STA $0652                   ; A667
    LDA #$06                    ; A66A
    STA $0653                   ; A66C
    LDA #$04                    ; A66F
    STA $0654                   ; A671
    JSR QueueBlockPair          ; A674
    LDA #$01                    ; A677
    STA $0655                   ; A679
    JMP B0CD_A717               ; A67C
B0CD_A67F:
    JSR JmpBiosKeyFun           ; A67F
    LDA PadHeld                 ; A682
    AND #$80                    ; A684
    BEQ B0CD_A68D               ; A686
    LDA #$01                    ; A688
    STA $0695                   ; A68A
B0CD_A68D:
    LDA $0655                   ; A68D
    CMP #$02                    ; A690
    BNE B0CD_A697               ; A692
    JMP B0CD_A717               ; A694
B0CD_A697:
    LDA $5400                   ; A697
    LDA #$86                    ; A69A
    STA $0649                   ; A69C
    LDA #$04                    ; A69F
    STA $0650                   ; A6A1
    LDA #$C0                    ; A6A4
    STA $0651                   ; A6A6
    LDA #$02                    ; A6A9
    STA $0652                   ; A6AB
    LDA #$06                    ; A6AE
    STA $0653                   ; A6B0
    LDA #$04                    ; A6B3
    STA $0654                   ; A6B5
    JSR QueueBlockPair          ; A6B8
    JSR EndFrame                ; A6BB
    LDA #$80                    ; A6BE
    STA $0649                   ; A6C0
    LDA #$02                    ; A6C3
    STA $0650                   ; A6C5
    LDA #$80                    ; A6C8
    STA $0651                   ; A6CA
    LDA #$02                    ; A6CD
    STA $0652                   ; A6CF
    LDA #$06                    ; A6D2
    STA $0653                   ; A6D4
    LDA #$02                    ; A6D7
    STA $0654                   ; A6D9
    JSR QueueBlockPair          ; A6DC
    JSR EndFrame                ; A6DF
    LDA #$02                    ; A6E2
    STA $0655                   ; A6E4
    JMP B0CD_A717               ; A6E7
B0CD_A6EA:
    LDA $0655                   ; A6EA
    CMP #$00                    ; A6ED
    BEQ B0CD_A717               ; A6EF
    LDA #$80                    ; A6F1
    STA $0649                   ; A6F3
    LDA #$02                    ; A6F6
    STA $0650                   ; A6F8
    LDA #$80                    ; A6FB
    STA $0651                   ; A6FD
    LDA #$02                    ; A700
    STA $0652                   ; A702
    LDA #$06                    ; A705
    STA $0653                   ; A707
    LDA #$06                    ; A70A
    STA $0654                   ; A70C
    JSR QueueBlockPair          ; A70F
    LDA #$00                    ; A712
    STA $0655                   ; A714
B0CD_A717:
    RTS                         ; A717
DrawStatusNumbers:
; digit sprites: bonus $0667-$066A at ($14,$78), score $0662-$0665 at ($0C,$5F), level $067F/$0680 at ($16/$22,$8D); counts the bonus while $0698 is set
    LDA #$00                    ; A718
    STA $0615                   ; A71A
    LDA #$14                    ; A71D
    STA $066E                   ; A71F
    LDA #$78                    ; A722
    STA $066F                   ; A724
    LDA #$0B                    ; A727
    STA $066D                   ; A729
    LDA #$0B                    ; A72C
    STA $0670                   ; A72E
    LDA $0698                   ; A731
    CMP #$01                    ; A734
    BNE B0CD_A73B               ; A736
    JSR CountDownBonus          ; A738
B0CD_A73B:
    LDY $0615                   ; A73B
    LDA $0667,Y                 ; A73E
    CLC                         ; A741
    ADC $0670                   ; A742
    STA $066D                   ; A745
    LDA #$0C                    ; A748
    STA Addr8000Bank            ; A74A
    JSR MapRom8000              ; A74C
    LDA $066D                   ; A74F
    LDX $066E                   ; A752
    LDY $066F                   ; A755
    JSR DrawSpriteAt            ; A758
    LDA $066E                   ; A75B
    CLC                         ; A75E
    ADC #$08                    ; A75F
    STA $066E                   ; A761
    INC $0615                   ; A764
    LDA $0615                   ; A767
    CMP #$04                    ; A76A
    BCC B0CD_A73B               ; A76C
    LDA #$00                    ; A76E
    STA $0615                   ; A770
    LDA #$0C                    ; A773
    STA $066E                   ; A775
    LDA #$5F                    ; A778
    STA $066F                   ; A77A
    LDA #$0B                    ; A77D
    STA $066D                   ; A77F
    LDA #$0B                    ; A782
    STA $0670                   ; A784
B0CD_A787:
    LDY $0615                   ; A787
    LDA $0662,Y                 ; A78A
    CLC                         ; A78D
    ADC $0670                   ; A78E
    STA $066D                   ; A791
    LDA #$0C                    ; A794
    STA Addr8000Bank            ; A796
    JSR MapRom8000              ; A798
    LDA $066D                   ; A79B
    LDX $066E                   ; A79E
    LDY $066F                   ; A7A1
    JSR DrawSpriteAt            ; A7A4
    LDA $066E                   ; A7A7
    CLC                         ; A7AA
    ADC #$08                    ; A7AB
    STA $066E                   ; A7AD
    INC $0615                   ; A7B0
    LDA $0615                   ; A7B3
    CMP #$04                    ; A7B6
    BCC B0CD_A787               ; A7B8
    LDA #$16                    ; A7BA
    STA $066E                   ; A7BC
    LDA #$8D                    ; A7BF
    STA $066F                   ; A7C1
    LDA #$0B                    ; A7C4
    STA $0670                   ; A7C6
    LDA $067F                   ; A7C9
    CLC                         ; A7CC
    ADC $0670                   ; A7CD
    STA $066D                   ; A7D0
    LDA $066D                   ; A7D3
    LDX $066E                   ; A7D6
    LDY $066F                   ; A7D9
    JSR DrawSpriteAt            ; A7DC
    LDA #$22                    ; A7DF
    STA $066E                   ; A7E1
    LDA #$8D                    ; A7E4
    STA $066F                   ; A7E6
    LDA #$0B                    ; A7E9
    STA $0670                   ; A7EB
    LDA $0680                   ; A7EE
    CLC                         ; A7F1
    ADC $0670                   ; A7F2
    STA $066D                   ; A7F5
    LDA $066D                   ; A7F8
    LDX $066E                   ; A7FB
    LDY $066F                   ; A7FE
    JSR DrawSpriteAt            ; A801
    RTS                         ; A804
    .byte $A9,$00,$8D,$0D,$06,$A9,$17,$8D,$15,$06,$A9,$61,$8D,$25,$06,$AD
    .byte $15,$06,$8D,$49,$06,$A9,$04,$8D,$50,$06,$AD,$25,$06,$8D,$51,$06
    .byte $A9,$01,$8D,$52,$06,$8D,$53,$06,$8D,$54,$06,$20,$EE,$C9,$EE,$15
    .byte $06,$EE,$25,$06,$EE,$0D,$06,$AD,$0D,$06,$C9,$03,$90,$D1,$60
CountDownBonus:
; once every $3C frames ($0671) takes 1 from bonus digit $0669, borrowing from $0668 and $0667
    INC $0671                   ; A844
    LDA $0671                   ; A847
    CMP #$3C                    ; A84A
    BCC B0CD_A881               ; A84C
    LDA #$00                    ; A84E
    STA $0671                   ; A850
    LDA $0669                   ; A853
    BEQ B0CD_A85E               ; A856
    DEC $0669                   ; A858
    JMP B0CD_A881               ; A85B
B0CD_A85E:
    LDA $0668                   ; A85E
    BEQ B0CD_A86E               ; A861
    DEC $0668                   ; A863
    LDA #$09                    ; A866
    STA $0669                   ; A868
    JMP B0CD_A881               ; A86B
B0CD_A86E:
    LDA $0667                   ; A86E
    BEQ B0CD_A881               ; A871
    DEC $0667                   ; A873
    LDA #$09                    ; A876
    STA $0668                   ; A878
    STA $0669                   ; A87B
    JMP B0CD_A881               ; A87E
B0CD_A881:
    RTS                         ; A881
AddMatchScore:
; adds 2 to score digit $0664 with decimal carry into $0663 and $0662
    LDA $0664                   ; A882
    CLC                         ; A885
    ADC #$02                    ; A886
    STA $0664                   ; A888
    SEC                         ; A88B
    SBC #$0A                    ; A88C
    BCC B0CD_A8B1               ; A88E
    STA $0664                   ; A890
    INC $0663                   ; A893
    LDA $0663                   ; A896
    CMP #$0A                    ; A899
    BNE B0CD_A8B1               ; A89B
    LDA #$00                    ; A89D
    STA $0663                   ; A89F
    INC $0662                   ; A8A2
    LDA $0662                   ; A8A5
    CMP #$0A                    ; A8A8
    BNE B0CD_A8B1               ; A8AA
    LDA #$00                    ; A8AC
    STA $0662                   ; A8AE
B0CD_A8B1:
    RTS                         ; A8B1
AddMultiMatchScore:
; three or more matched tiles ($0659 >= 3, RemoveMatchedTiles): adds 3 to score digit $0664 with decimal carry into $0663 and $0662
    LDA $0664                   ; A8B2
    CLC                         ; A8B5
    ADC #$03                    ; A8B6
    STA $0664                   ; A8B8
    SEC                         ; A8BB
    SBC #$0A                    ; A8BC
    BCC B0CD_A8E1               ; A8BE
    STA $0664                   ; A8C0
    INC $0663                   ; A8C3
    LDA $0663                   ; A8C6
    CMP #$0A                    ; A8C9
    BCC B0CD_A8E1               ; A8CB
    LDA #$00                    ; A8CD
    STA $0663                   ; A8CF
    INC $0662                   ; A8D2
    LDA $0662                   ; A8D5
    CMP #$0A                    ; A8D8
    BCC B0CD_A8E1               ; A8DA
    LDA #$00                    ; A8DC
    STA $0662                   ; A8DE
B0CD_A8E1:
    RTS                         ; A8E1
DrawLevelEndDigits:
; level end screen: digit sprites of the bonus $0667-$066A at Y $B0, the score $0662-$0665 at Y $96 and the total $068E-$0691 at Y $C6
    LDA #$00                    ; A8E2
    STA $0615                   ; A8E4
    LDA #$A0                    ; A8E7
    STA $066E                   ; A8E9
    LDA #$B0                    ; A8EC
    STA $066F                   ; A8EE
    LDA #$15                    ; A8F1
    STA $0670                   ; A8F3
B0CD_A8F6:
    LDY $0615                   ; A8F6
    LDA $0667,Y                 ; A8F9
    CLC                         ; A8FC
    ADC $0670                   ; A8FD
    STA $066D                   ; A900
    LDA $066D                   ; A903
    LDX $066E                   ; A906
    LDY $066F                   ; A909
    JSR DrawSpriteAt            ; A90C
    LDA $066E                   ; A90F
    CLC                         ; A912
    ADC #$10                    ; A913
    STA $066E                   ; A915
    INC $0615                   ; A918
    LDA $0615                   ; A91B
    CMP #$04                    ; A91E
    BCC B0CD_A8F6               ; A920
    LDA #$00                    ; A922
    STA $0615                   ; A924
    LDA #$90                    ; A927
    STA $066E                   ; A929
    LDA #$96                    ; A92C
    STA $066F                   ; A92E
    LDA #$15                    ; A931
    STA $0670                   ; A933
B0CD_A936:
    LDY $0615                   ; A936
    LDA $0662,Y                 ; A939
    CLC                         ; A93C
    ADC $0670                   ; A93D
    STA $066D                   ; A940
    LDA $066D                   ; A943
    LDX $066E                   ; A946
    LDY $066F                   ; A949
    JSR DrawSpriteAt            ; A94C
    LDA $066E                   ; A94F
    CLC                         ; A952
    ADC #$10                    ; A953
    STA $066E                   ; A955
    INC $0615                   ; A958
    LDA $0615                   ; A95B
    CMP #$04                    ; A95E
    BCC B0CD_A936               ; A960
    LDA #$00                    ; A962
    STA $0615                   ; A964
    LDA #$90                    ; A967
    STA $066E                   ; A969
    LDA #$C6                    ; A96C
    STA $066F                   ; A96E
    LDA #$15                    ; A971
    STA $0670                   ; A973
B0CD_A976:
    LDY $0615                   ; A976
    LDA $068E,Y                 ; A979
    CLC                         ; A97C
    ADC $0670                   ; A97D
    STA $066D                   ; A980
    LDA $066D                   ; A983
    LDX $066E                   ; A986
    LDY $066F                   ; A989
    JSR DrawSpriteAt            ; A98C
    LDA $066E                   ; A98F
    CLC                         ; A992
    ADC #$10                    ; A993
    STA $066E                   ; A995
    INC $0615                   ; A998
    LDA $0615                   ; A99B
    CMP #$04                    ; A99E
    BCC B0CD_A976               ; A9A0
    RTS                         ; A9A2
AddBonusToScore:
; total $068E-$0692 = bonus digits $0667-$066A added to score digits $0663-$0666 column by column with decimal carry; $068E = $0662 + carry
    LDA #$04                    ; A9A3
    STA $060D                   ; A9A5
    LDA #$04                    ; A9A8
    STA $0615                   ; A9AA
    LDA #$00                    ; A9AD
    STA $0625                   ; A9AF
B0CD_A9B2:
    DEC $0615                   ; A9B2
    LDY $060D                   ; A9B5
    LDX $0615                   ; A9B8
    LDA $0667,X                 ; A9BB
    CLC                         ; A9BE
    ADC $0662,Y                 ; A9BF
    CLC                         ; A9C2
    ADC $0625                   ; A9C3
    STA $068E,Y                 ; A9C6
    SEC                         ; A9C9
    SBC #$0A                    ; A9CA
    BCS B0CD_A9D6               ; A9CC
    LDA #$00                    ; A9CE
    STA $0625                   ; A9D0
    JMP B0CD_A9DE               ; A9D3
B0CD_A9D6:
    STA $068E,Y                 ; A9D6
    LDA #$01                    ; A9D9
    STA $0625                   ; A9DB
B0CD_A9DE:
    DEC $060D                   ; A9DE
    LDA $0615                   ; A9E1
    CMP #$00                    ; A9E4
    BNE B0CD_A9B2               ; A9E6
    LDA $0662                   ; A9E8
    STA $068E                   ; A9EB
    LDA $068E                   ; A9EE
    CLC                         ; A9F1
    ADC $0625                   ; A9F2
    STA $068E                   ; A9F5
    RTS                         ; A9F8
AnimateLevelIntro:
; while $0683 is 1 or 2, slides the letter and level-digit sprites ($D57F) left to their places, waits $5A frames ($0683 = 3), slides them out to the left, then sets $0683 = 4
    LDA $0683                   ; A9F9
    CMP #$02                    ; A9FC
    BEQ B0CD_AA0A               ; A9FE
    LDA $0683                   ; AA00
    CMP #$01                    ; AA03
    BEQ B0CD_AA0A               ; AA05
    JMP B0CD_ABD5               ; AA07
B0CD_AA0A:
    LDA #$00                    ; AA0A
    STA $060D                   ; AA0C
    INC $060D                   ; AA0F
    LDY $060D                   ; AA12
    LDA LD57F,Y                 ; AA15
    STA $0674                   ; AA18
    LDA $0679                   ; AA1B
    CMP #$60                    ; AA1E
    BCC B0CD_AA3A               ; AA20
    LDA $0679                   ; AA22
    STA $0676                   ; AA25
    JSR MoveIntroLetterLeft     ; AA28
    LDA $0676                   ; AA2B
    STA $0679                   ; AA2E
    CMP #$60                    ; AA31
    BCS B0CD_AA3A               ; AA33
    LDA #$5F                    ; AA35
    STA $0679                   ; AA37
B0CD_AA3A:
    LDA $0679                   ; AA3A
    STA $0676                   ; AA3D
    JSR DrawIntroLetter         ; AA40
    INC $060D                   ; AA43
    LDY $060D                   ; AA46
    LDA LD57F,Y                 ; AA49
    STA $0674                   ; AA4C
    LDA $0679                   ; AA4F
    CMP #$60                    ; AA52
    BCS B0CD_AA75               ; AA54
    LDA $067A                   ; AA56
    CMP #$70                    ; AA59
    BCC B0CD_AA75               ; AA5B
    LDA $067A                   ; AA5D
    STA $0676                   ; AA60
    JSR MoveIntroLetterLeft     ; AA63
    LDA $0676                   ; AA66
    STA $067A                   ; AA69
    CMP #$70                    ; AA6C
    BCS B0CD_AA75               ; AA6E
    LDA #$6F                    ; AA70
    STA $067A                   ; AA72
B0CD_AA75:
    LDA $067A                   ; AA75
    CMP #$FF                    ; AA78
    BEQ B0CD_AA85               ; AA7A
    LDA $067A                   ; AA7C
    STA $0676                   ; AA7F
    JSR DrawIntroLetter         ; AA82
B0CD_AA85:
    INC $060D                   ; AA85
    LDY $060D                   ; AA88
    LDA LD57F,Y                 ; AA8B
    STA $0674                   ; AA8E
    LDA $067A                   ; AA91
    CMP #$70                    ; AA94
    BCS B0CD_AAB7               ; AA96
    LDA $067B                   ; AA98
    CMP #$80                    ; AA9B
    BCC B0CD_AAB7               ; AA9D
    LDA $067B                   ; AA9F
    STA $0676                   ; AAA2
    JSR MoveIntroLetterLeft     ; AAA5
    LDA $0676                   ; AAA8
    STA $067B                   ; AAAB
    CMP #$80                    ; AAAE
    BCS B0CD_AAB7               ; AAB0
    LDA #$7F                    ; AAB2
    STA $067B                   ; AAB4
B0CD_AAB7:
    LDA $067B                   ; AAB7
    CMP #$FF                    ; AABA
    BEQ B0CD_AAC7               ; AABC
    LDA $067B                   ; AABE
    STA $0676                   ; AAC1
    JSR DrawIntroLetter         ; AAC4
B0CD_AAC7:
    INC $060D                   ; AAC7
    LDY $060D                   ; AACA
    LDA LD57F,Y                 ; AACD
    STA $0674                   ; AAD0
    LDA $067B                   ; AAD3
    CMP #$80                    ; AAD6
    BCS B0CD_AAF9               ; AAD8
    LDA $067C                   ; AADA
    CMP #$90                    ; AADD
    BCC B0CD_AAF9               ; AADF
    LDA $067C                   ; AAE1
    STA $0676                   ; AAE4
    JSR MoveIntroLetterLeft     ; AAE7
    LDA $0676                   ; AAEA
    STA $067C                   ; AAED
    CMP #$90                    ; AAF0
    BCS B0CD_AAF9               ; AAF2
    LDA #$8F                    ; AAF4
    STA $067C                   ; AAF6
B0CD_AAF9:
    LDA $067C                   ; AAF9
    CMP #$FF                    ; AAFC
    BEQ B0CD_AB09               ; AAFE
    LDA $067C                   ; AB00
    STA $0676                   ; AB03
    JSR DrawIntroLetter         ; AB06
B0CD_AB09:
    INC $060D                   ; AB09
    LDY $060D                   ; AB0C
    LDA LD57F,Y                 ; AB0F
    STA $0674                   ; AB12
    LDA $067C                   ; AB15
    CMP #$90                    ; AB18
    BCS B0CD_AB3B               ; AB1A
    LDA $067D                   ; AB1C
    CMP #$A0                    ; AB1F
    BCC B0CD_AB3B               ; AB21
    LDA $067D                   ; AB23
    STA $0676                   ; AB26
    JSR MoveIntroLetterLeft     ; AB29
    LDA $0676                   ; AB2C
    STA $067D                   ; AB2F
    CMP #$A0                    ; AB32
    BCS B0CD_AB3B               ; AB34
    LDA #$9F                    ; AB36
    STA $067D                   ; AB38
B0CD_AB3B:
    LDA $067D                   ; AB3B
    CMP #$FF                    ; AB3E
    BEQ B0CD_AB4B               ; AB40
    LDA $067D                   ; AB42
    STA $0676                   ; AB45
    JSR DrawIntroLetter         ; AB48
B0CD_AB4B:
    LDA #$26                    ; AB4B
    CLC                         ; AB4D
    ADC $067F                   ; AB4E
    STA $0674                   ; AB51
    LDA $067D                   ; AB54
    CMP #$A0                    ; AB57
    BCS B0CD_AB7A               ; AB59
    LDA $0681                   ; AB5B
    CMP #$B0                    ; AB5E
    BCC B0CD_AB7A               ; AB60
    LDA $0681                   ; AB62
    STA $0676                   ; AB65
    JSR MoveIntroLetterLeft     ; AB68
    LDA $0676                   ; AB6B
    STA $0681                   ; AB6E
    CMP #$B0                    ; AB71
    BCS B0CD_AB7A               ; AB73
    LDA #$AF                    ; AB75
    STA $0681                   ; AB77
B0CD_AB7A:
    LDA $0681                   ; AB7A
    CMP #$FF                    ; AB7D
    BEQ B0CD_AB8A               ; AB7F
    LDA $0681                   ; AB81
    STA $0676                   ; AB84
    JSR DrawIntroLetter         ; AB87
B0CD_AB8A:
    LDA #$26                    ; AB8A
    CLC                         ; AB8C
    ADC $0680                   ; AB8D
    STA $0674                   ; AB90
    LDA $0681                   ; AB93
    CMP #$B0                    ; AB96
    BCS B0CD_ABB9               ; AB98
    LDA $0682                   ; AB9A
    CMP #$C0                    ; AB9D
    BCC B0CD_ABB9               ; AB9F
    LDA $0682                   ; ABA1
    STA $0676                   ; ABA4
    JSR MoveIntroLetterLeft     ; ABA7
    LDA $0676                   ; ABAA
    STA $0682                   ; ABAD
    CMP #$C0                    ; ABB0
    BCS B0CD_ABB9               ; ABB2
    LDA #$BF                    ; ABB4
    STA $0682                   ; ABB6
B0CD_ABB9:
    LDA $0682                   ; ABB9
    CMP #$FF                    ; ABBC
    BEQ B0CD_ABD5               ; ABBE
    LDA $0682                   ; ABC0
    STA $0676                   ; ABC3
    JSR DrawIntroLetter         ; ABC6
    LDA $0682                   ; ABC9
    CMP #$C0                    ; ABCC
    BCS B0CD_ABD5               ; ABCE
    LDA #$02                    ; ABD0
    STA $0683                   ; ABD2
B0CD_ABD5:
    JSR WaitIntroPause          ; ABD5
    JSR SlideIntroLettersOut    ; ABD8
    RTS                         ; ABDB
WaitIntroPause:
; level intro phase $0683 = 2: counts $0684 up to $5A frames, then phase 3
    LDA $0683                   ; ABDC
    CMP #$02                    ; ABDF
    BEQ B0CD_ABE6               ; ABE1
    JMP B0CD_ABF8               ; ABE3
B0CD_ABE6:
    INC $0684                   ; ABE6
    LDA $0684                   ; ABE9
    CMP #$5A                    ; ABEC
    BCS B0CD_ABF3               ; ABEE
    JMP B0CD_ABF8               ; ABF0
B0CD_ABF3:
    LDA #$03                    ; ABF3
    STA $0683                   ; ABF5
B0CD_ABF8:
    RTS                         ; ABF8
SlideIntroLettersOut:
; intro phase $0683 = 3: the letter sprites $0679-$067D and level digits $0681/$0682 move left one after another (MoveIntroLetterLeft, DrawIntroLetter); phase 4 when the last is below X $10
    LDA $0683                   ; ABF9
    CMP #$03                    ; ABFC
    BEQ B0CD_AC03               ; ABFE
    JMP B0CD_AD6C               ; AC00
B0CD_AC03:
    LDA #$00                    ; AC03
    STA $060D                   ; AC05
    INC $060D                   ; AC08
    LDY $060D                   ; AC0B
    LDA LD57F,Y                 ; AC0E
    STA $0674                   ; AC11
    LDA $0679                   ; AC14
    CMP #$10                    ; AC17
    BCC B0CD_AC33               ; AC19
    LDA $0679                   ; AC1B
    STA $0676                   ; AC1E
    JSR MoveIntroLetterLeft     ; AC21
    LDA $0676                   ; AC24
    STA $0679                   ; AC27
    LDA $0679                   ; AC2A
    STA $0676                   ; AC2D
    JSR DrawIntroLetter         ; AC30
B0CD_AC33:
    INC $060D                   ; AC33
    LDY $060D                   ; AC36
    LDA LD57F,Y                 ; AC39
    STA $0674                   ; AC3C
    LDA $0679                   ; AC3F
    CMP #$10                    ; AC42
    BCS B0CD_AC5C               ; AC44
    LDA $067A                   ; AC46
    CMP #$10                    ; AC49
    BCC B0CD_AC65               ; AC4B
    LDA $067A                   ; AC4D
    STA $0676                   ; AC50
    JSR MoveIntroLetterLeft     ; AC53
    LDA $0676                   ; AC56
    STA $067A                   ; AC59
B0CD_AC5C:
    LDA $067A                   ; AC5C
    STA $0676                   ; AC5F
    JSR DrawIntroLetter         ; AC62
B0CD_AC65:
    INC $060D                   ; AC65
    LDY $060D                   ; AC68
    LDA LD57F,Y                 ; AC6B
    STA $0674                   ; AC6E
    LDA $067A                   ; AC71
    CMP #$10                    ; AC74
    BCS B0CD_AC8E               ; AC76
    LDA $067B                   ; AC78
    CMP #$10                    ; AC7B
    BCC B0CD_AC97               ; AC7D
    LDA $067B                   ; AC7F
    STA $0676                   ; AC82
    JSR MoveIntroLetterLeft     ; AC85
    LDA $0676                   ; AC88
    STA $067B                   ; AC8B
B0CD_AC8E:
    LDA $067B                   ; AC8E
    STA $0676                   ; AC91
    JSR DrawIntroLetter         ; AC94
B0CD_AC97:
    INC $060D                   ; AC97
    LDY $060D                   ; AC9A
    LDA LD57F,Y                 ; AC9D
    STA $0674                   ; ACA0
    LDA $067B                   ; ACA3
    CMP #$10                    ; ACA6
    BCS B0CD_ACC0               ; ACA8
    LDA $067C                   ; ACAA
    CMP #$10                    ; ACAD
    BCC B0CD_ACC9               ; ACAF
    LDA $067C                   ; ACB1
    STA $0676                   ; ACB4
    JSR MoveIntroLetterLeft     ; ACB7
    LDA $0676                   ; ACBA
    STA $067C                   ; ACBD
B0CD_ACC0:
    LDA $067C                   ; ACC0
    STA $0676                   ; ACC3
    JSR DrawIntroLetter         ; ACC6
B0CD_ACC9:
    INC $060D                   ; ACC9
    LDY $060D                   ; ACCC
    LDA LD57F,Y                 ; ACCF
    STA $0674                   ; ACD2
    LDA $067C                   ; ACD5
    CMP #$10                    ; ACD8
    BCS B0CD_ACF2               ; ACDA
    LDA $067D                   ; ACDC
    CMP #$10                    ; ACDF
    BCC B0CD_ACFB               ; ACE1
    LDA $067D                   ; ACE3
    STA $0676                   ; ACE6
    JSR MoveIntroLetterLeft     ; ACE9
    LDA $0676                   ; ACEC
    STA $067D                   ; ACEF
B0CD_ACF2:
    LDA $067D                   ; ACF2
    STA $0676                   ; ACF5
    JSR DrawIntroLetter         ; ACF8
B0CD_ACFB:
    LDA #$26                    ; ACFB
    CLC                         ; ACFD
    ADC $067F                   ; ACFE
    STA $0674                   ; AD01
    LDA $067D                   ; AD04
    CMP #$10                    ; AD07
    BCS B0CD_AD21               ; AD09
    LDA $0681                   ; AD0B
    CMP #$10                    ; AD0E
    BCC B0CD_AD2A               ; AD10
    LDA $0681                   ; AD12
    STA $0676                   ; AD15
    JSR MoveIntroLetterLeft     ; AD18
    LDA $0676                   ; AD1B
    STA $0681                   ; AD1E
B0CD_AD21:
    LDA $0681                   ; AD21
    STA $0676                   ; AD24
    JSR DrawIntroLetter         ; AD27
B0CD_AD2A:
    LDA #$26                    ; AD2A
    CLC                         ; AD2C
    ADC $0680                   ; AD2D
    STA $0674                   ; AD30
    LDA $0681                   ; AD33
    CMP #$10                    ; AD36
    BCS B0CD_AD50               ; AD38
    LDA $0682                   ; AD3A
    CMP #$10                    ; AD3D
    BCC B0CD_AD60               ; AD3F
    LDA $0682                   ; AD41
    STA $0676                   ; AD44
    JSR MoveIntroLetterLeft     ; AD47
    LDA $0676                   ; AD4A
    STA $0682                   ; AD4D
B0CD_AD50:
    LDA $0682                   ; AD50
    STA $0676                   ; AD53
    LDA $0682                   ; AD56
    CMP #$15                    ; AD59
    BCC B0CD_AD60               ; AD5B
    JSR DrawIntroLetter         ; AD5D
B0CD_AD60:
    LDA $0682                   ; AD60
    CMP #$10                    ; AD63
    BCS B0CD_AD6C               ; AD65
    LDA #$04                    ; AD67
    STA $0683                   ; AD69
B0CD_AD6C:
    RTS                         ; AD6C
MoveIntroLetterLeft:
; $0676 -= $0673 with the borrow of $0675 - $0672 (that low byte is computed but never stored)
    LDA $0675                   ; AD6D
    SEC                         ; AD70
    SBC $0672                   ; AD71
    LDA $0676                   ; AD74
    SBC $0673                   ; AD77
    STA $0676                   ; AD7A
    RTS                         ; AD7D
DrawIntroLetter:
; maps bank $0C at $8000, sprite $0674 at X $0676, Y $0678
    LDA #$0C                    ; AD7E
    STA Addr8000Bank            ; AD80
    JSR MapRom8000              ; AD82
    LDA $0674                   ; AD85
    LDX $0676                   ; AD88
    LDY $0678                   ; AD8B
    JSR DrawSpriteAt            ; AD8E
    RTS                         ; AD91
    .incbin "baserom.bin", $19AD92, $126E   ; 0% read by CPU
