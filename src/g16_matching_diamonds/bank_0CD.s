; Matching Diamonds -- bank $0CD, file $19A000-$19BFFF, CPU $A000-$BFFF
; code 3391 bytes, CPU data 8, graphics 0, untouched 4844
.segment "BANK_0CD"

; data region $19A000-$19A000 (unused): bank 0CD $A000: bank ID byte, the bank's number in the game's numbering ($0D; the code maps this bank with LDA #$0D / STA AddrA000Bank at $C23D); nothing reads it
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
    STA BoardColumn             ; A009
    TYA                         ; A00C
    SEC                         ; A00D
    SBC #$20                    ; A00E
    LSR A                       ; A010
    LSR A                       ; A011
    LSR A                       ; A012
    LSR A                       ; A013
    STA BoardRow                ; A014
    LDA #$00                    ; A017
    STA BoardCell               ; A019
    STA CellTemp                ; A01C
B0CD_A01F:
    LDA BoardCell               ; A01F
    CLC                         ; A022
    ADC BoardRow                ; A023
    STA BoardCell               ; A026
    INC CellTemp                ; A029
    LDA CellTemp                ; A02C
    CMP #$0B                    ; A02F
    BCC B0CD_A01F               ; A031
    LDA BoardCell               ; A033
    CLC                         ; A036
    ADC BoardColumn             ; A037
    STA BoardCell               ; A03A
    RTS                         ; A03D
QueueBoardCellTile:
; 2x2 block with offset $060C to the screen address of cell Y ($D409/$D48D); EndFrame every 3rd call
    LDA BlockOffset             ; A03E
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
    LDA BlockOffset             ; A05A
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
    INC QueueFrameCount         ; A076
    LDA QueueFrameCount         ; A079
    CMP #$03                    ; A07C
    BCC B0CD_A088               ; A07E
    LDA #$00                    ; A080
    STA QueueFrameCount         ; A082
    JSR EndFrame                ; A085
B0CD_A088:
    RTS                         ; A088
BoardCellToPixel:
; cell $0628 -> pixel X $063A/$0620 and Y $063B/$061F from its screen address
    LDY TargetCell              ; A089
    LDA LD409,Y                 ; A08C
    LSR A                       ; A08F
    LSR A                       ; A090
    LSR A                       ; A091
    LSR A                       ; A092
    LSR A                       ; A093
    STA CellTemp                ; A094
    INC CellTemp                ; A097
    LDA CellTemp                ; A09A
    ASL A                       ; A09D
    ASL A                       ; A09E
    ASL A                       ; A09F
    STA CellPixelTemp           ; A0A0
    LDA LD48D,Y                 ; A0A3
B0CD_A0A6:
    BEQ B0CD_A0BD               ; A0A6
    STA CellTemp                ; A0A8
    LDA CellPixelTemp           ; A0AB
    CLC                         ; A0AE
    ADC #$40                    ; A0AF
    STA CellPixelTemp           ; A0B1
    DEC CellTemp                ; A0B4
    LDA CellTemp                ; A0B7
    JMP B0CD_A0A6               ; A0BA
B0CD_A0BD:
    LDA CellPixelTemp           ; A0BD
    STA CellPixel+1             ; A0C0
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
    STA CellTemp                ; A0D0
    LDA LD409,Y                 ; A0D3
    SEC                         ; A0D6
    SBC CellTemp                ; A0D7
    STA CellTemp                ; A0DA
    INC CellTemp                ; A0DD
    LDA CellTemp                ; A0E0
    ASL A                       ; A0E3
    ASL A                       ; A0E4
    ASL A                       ; A0E5
    STA CellPixelTemp+1         ; A0E6
    STA CellPixel               ; A0E9
    RTS                         ; A0EC
StartTileMoveLeft:
; Left held with a tile (ReadCursorPad): unless the lift is in the way or a move/match runs, sound $16 and, if the cell left of the cursor is empty, target pixel $0696/$0697 and $063C = 1
    LDY LevelNumber             ; A0ED
    LDA LD533,Y                 ; A0F0
    CMP #$00                    ; A0F3
    BEQ B0CD_A163               ; A0F5
    CLC                         ; A0F7
; data region $19A0F8-$19A162 (code): bank 0CD $A0F8-$A163: reached from the not-taken side of BEQ $A0F5
    ADC #$10                    ; A0F8
    CMP CursorX                 ; A0FA
    BNE B0CD_A10D               ; A0FD
    LDA LiftY                   ; A0FF
    SEC                         ; A102
    SBC #$02                    ; A103
    CMP CursorY                 ; A105
    BCS B0CD_A10D               ; A108
    JMP B0CD_A1D7               ; A10A
B0CD_A10D:
    LDA LiftX                   ; A10D
    SEC                         ; A110
    SBC #$03                    ; A111
    STA CellTemp                ; A113
    LDA CursorX                 ; A116
    CMP CellTemp                ; A119
    BCS B0CD_A121               ; A11C
    JMP B0CD_A163               ; A11E
B0CD_A121:
    LDA LiftX                   ; A121
    CLC                         ; A124
    ADC #$03                    ; A125
    STA CellTemp                ; A127
    LDA CursorX                 ; A12A
    CMP CellTemp                ; A12D
    BCC B0CD_A135               ; A130
    JMP B0CD_A163               ; A132
B0CD_A135:
    LDA LiftY                   ; A135
    SEC                         ; A138
    SBC CursorY                 ; A139
    CMP #$14                    ; A13C
    BCC B0CD_A143               ; A13E
    JMP B0CD_A163               ; A140
B0CD_A143:
    LDA LevelNumber             ; A143
    CMP #$03                    ; A146
    BEQ B0CD_A16D               ; A148
    LDA LD553,Y                 ; A14A
    SEC                         ; A14D
    SBC #$11                    ; A14E
    CMP CursorY                 ; A150
    BEQ B0CD_A16D               ; A153
    LDA LD563,Y                 ; A155
    SEC                         ; A158
    SBC #$11                    ; A159
    CMP CursorY                 ; A15B
    BEQ B0CD_A16D               ; A15E
    JMP B0CD_A1D7               ; A160
B0CD_A163:
    LDA MoveDown                ; A163
    CMP #$03                    ; A166
    BNE B0CD_A16D               ; A168
    JMP B0CD_A1D7               ; A16A
B0CD_A16D:
    LDA MoveRight               ; A16D
    CMP #$02                    ; A170
    BEQ B0CD_A1D7               ; A172
    LDA MoveLeft                ; A174
    CMP #$01                    ; A177
    BEQ B0CD_A1D7               ; A179
    LDA MatchCount              ; A17B
    CMP #$00                    ; A17E
    BNE B0CD_A1D7               ; A180
    LDA #$16                    ; A182
    STA SndRequest              ; A184
    LDA CursorX                 ; A187
    SEC                         ; A18A
    SBC #$08                    ; A18B
    STA ListIndex               ; A18D
    LDX ListIndex               ; A190
    LDY CursorY                 ; A193
    JSR PixelToBoardCell        ; A196
    LDA BoardCell               ; A199
    SEC                         ; A19C
    SBC #$01                    ; A19D
    STA CellIndex               ; A19F
    LDY CellIndex               ; A1A2
    LDA Board,Y                 ; A1A5
    CMP #$00                    ; A1A8
    BNE B0CD_A1D7               ; A1AA
    LDA #$01                    ; A1AC
    STA TileMoved               ; A1AE
    LDA BoardCell               ; A1B1
    STA VacatedCell             ; A1B4
    LDA CellIndex               ; A1B7
    STA TargetCell              ; A1BA
    JSR BoardCellToPixel        ; A1BD
    LDA CellPixel               ; A1C0
    STA MoveTarget              ; A1C3
    LDA CellPixel+1             ; A1C6
    STA MoveTarget+1            ; A1C9
    LDA MoveTarget+1            ; A1CC
    STA CursorY                 ; A1CF
    LDA #$01                    ; A1D2
    STA MoveLeft                ; A1D4
B0CD_A1D7:
    RTS                         ; A1D7
StartTileMoveRight:
; Right held with a tile: as StartTileMoveLeft for the cell right of the cursor, $063D = 2
    LDY LevelNumber             ; A1D8
    LDA LD533,Y                 ; A1DB
    CMP #$00                    ; A1DE
    BEQ B0CD_A247               ; A1E0
    SEC                         ; A1E2
; data region $19A1E3-$19A246 (code): bank 0CD $A1E3-$A247: reached from the not-taken side of BEQ $A1E0
    SBC #$10                    ; A1E3
    CMP CursorX                 ; A1E5
    BNE B0CD_A1F8               ; A1E8
    LDA LiftY                   ; A1EA
    SEC                         ; A1ED
    SBC #$06                    ; A1EE
    CMP CursorY                 ; A1F0
    BCS B0CD_A1F8               ; A1F3
    JMP B0CD_A1D7               ; A1F5
B0CD_A1F8:
    LDA LiftX                   ; A1F8
    SEC                         ; A1FB
    SBC #$03                    ; A1FC
    STA CellTemp                ; A1FE
    LDA CursorX                 ; A201
    CMP CellTemp                ; A204
    BCS B0CD_A20C               ; A207
    JMP B0CD_A247               ; A209
B0CD_A20C:
    LDA LiftX                   ; A20C
    CLC                         ; A20F
    ADC #$03                    ; A210
    STA CellTemp                ; A212
    LDA CursorX                 ; A215
    CMP CellTemp                ; A218
    BCC B0CD_A220               ; A21B
    JMP B0CD_A247               ; A21D
B0CD_A220:
    LDA LiftY                   ; A220
    SEC                         ; A223
    SBC CursorY                 ; A224
    CMP #$14                    ; A227
    BCC B0CD_A22E               ; A229
    JMP B0CD_A247               ; A22B
B0CD_A22E:
    LDA LD553,Y                 ; A22E
    SEC                         ; A231
    SBC #$11                    ; A232
    CMP CursorY                 ; A234
    BEQ B0CD_A24E               ; A237
    LDA LD563,Y                 ; A239
    SEC                         ; A23C
    SBC #$11                    ; A23D
    CMP CursorY                 ; A23F
    BEQ B0CD_A24E               ; A242
    JMP B0CD_A2B8               ; A244
B0CD_A247:
    LDA MoveDown                ; A247
    CMP #$03                    ; A24A
    BEQ B0CD_A2B8               ; A24C
B0CD_A24E:
    LDA MoveRight               ; A24E
    CMP #$02                    ; A251
    BEQ B0CD_A2B8               ; A253
    LDA MoveLeft                ; A255
    CMP #$01                    ; A258
    BEQ B0CD_A2B8               ; A25A
    LDA MatchCount              ; A25C
    CMP #$00                    ; A25F
    BNE B0CD_A2B8               ; A261
    LDA #$16                    ; A263
    STA SndRequest              ; A265
    LDA CursorX                 ; A268
    SEC                         ; A26B
    SBC #$08                    ; A26C
    STA ListIndex               ; A26E
    LDX ListIndex               ; A271
    LDY CursorY                 ; A274
    JSR PixelToBoardCell        ; A277
    LDA BoardCell               ; A27A
    CLC                         ; A27D
    ADC #$01                    ; A27E
    STA CellIndex               ; A280
    LDY CellIndex               ; A283
    LDA Board,Y                 ; A286
    CMP #$00                    ; A289
    BNE B0CD_A2B8               ; A28B
    LDA #$01                    ; A28D
    STA TileMoved               ; A28F
    LDA BoardCell               ; A292
    STA VacatedCell             ; A295
    LDA CellIndex               ; A298
    STA TargetCell              ; A29B
    JSR BoardCellToPixel        ; A29E
    LDA CellPixel               ; A2A1
    STA MoveTarget              ; A2A4
    LDA CellPixel+1             ; A2A7
    STA MoveTarget+1            ; A2AA
    LDA MoveTarget+1            ; A2AD
    STA CursorY                 ; A2B0
    LDA #$02                    ; A2B3
    STA MoveRight               ; A2B5
B0CD_A2B8:
    RTS                         ; A2B8
StartTileFallAndDrops:
; holding a tile, no move running: if the cell below (cell + 11) is empty, target $0696/$0697 and $063E = 3; then DropTilesAboveCell for the vacated cell $0631 and each listed cell $06D0 ($065B), and $0656 = 1 (FindMatches)
    LDA CursorSprite            ; A2B9
    CMP #$25                    ; A2BC
    BNE B0CD_A2C3               ; A2BE
    JMP B0CD_A323               ; A2C0
B0CD_A2C3:
    LDA MoveLeft                ; A2C3
    CMP #$00                    ; A2C6
    BEQ B0CD_A2CD               ; A2C8
    JMP B0CD_A35B               ; A2CA
B0CD_A2CD:
    LDA MoveRight               ; A2CD
    CMP #$00                    ; A2D0
    BEQ B0CD_A2D7               ; A2D2
    JMP B0CD_A35B               ; A2D4
B0CD_A2D7:
    LDA MoveDown                ; A2D7
    CMP #$00                    ; A2DA
    BEQ B0CD_A2E1               ; A2DC
    JMP B0CD_A323               ; A2DE
B0CD_A2E1:
    LDA CursorX                 ; A2E1
    SEC                         ; A2E4
    SBC #$08                    ; A2E5
    STA ListIndex               ; A2E7
    LDX ListIndex               ; A2EA
    LDX CursorX                 ; A2ED
    LDY CursorY                 ; A2F0
    JSR PixelToBoardCell        ; A2F3
    LDA BoardCell               ; A2F6
    CLC                         ; A2F9
    ADC #$0B                    ; A2FA
    STA CellTemp                ; A2FC
    LDX CellTemp                ; A2FF
    LDA Board,X                 ; A302
    CMP #$00                    ; A305
    BNE B0CD_A323               ; A307
    LDA CellTemp                ; A309
    STA TargetCell              ; A30C
    JSR BoardCellToPixel        ; A30F
    LDA CellPixel               ; A312
    STA MoveTarget              ; A315
    LDA CellPixel+1             ; A318
    STA MoveTarget+1            ; A31B
    LDA #$03                    ; A31E
    STA MoveDown                ; A320
B0CD_A323:
    LDA VacatedCell             ; A323
    CMP #$00                    ; A326
    BEQ B0CD_A33A               ; A328
    STA DropFromCell            ; A32A
    JSR DropTilesAboveCell      ; A32D
    LDA #$01                    ; A330
    STA CheckMatches            ; A332
    LDA #$00                    ; A335
    STA VacatedCell             ; A337
B0CD_A33A:
    LDA #$00                    ; A33A
    STA DropIndex               ; A33C
B0CD_A33F:
    LDY DropIndex               ; A33F
    LDA DropCells,Y             ; A342
    STA DropFromCell            ; A345
    JSR DropTilesAboveCell      ; A348
    INC DropIndex               ; A34B
    LDA DropIndex               ; A34E
    CMP DropCount               ; A351
    BCC B0CD_A33F               ; A354
    LDA #$01                    ; A356
    STA CheckMatches            ; A358
B0CD_A35B:
    RTS                         ; A35B
DropTilesAboveCell:
; from cell $0629 upwards, moves each tile one cell down (board and screen) until an empty or $0B cell
    LDA DropFromCell            ; A35C
    CMP #$00                    ; A35F
    BNE B0CD_A366               ; A361
    JMP B0CD_A44C               ; A363
B0CD_A366:
    LDA #$00                    ; A366
    STA PairListed              ; A368
    LDA DropFromCell            ; A36B
    CLC                         ; A36E
    ADC #$0B                    ; A36F
    STA BelowCell               ; A371
    LDY BelowCell               ; A374
    LDA Board,Y                 ; A377
    CMP #$00                    ; A37A
    BNE B0CD_A38A               ; A37C
    LDX DropIndex               ; A37E
    LDA BelowCell               ; A381
    STA DropCells,X             ; A384
    JMP B0CD_A392               ; A387
B0CD_A38A:
    LDX DropIndex               ; A38A
    LDA #$00                    ; A38D
    STA DropCells,X             ; A38F
B0CD_A392:
    LDA DropFromCell            ; A392
    SEC                         ; A395
    SBC #$0B                    ; A396
    STA CellTemp                ; A398
    LDY CellTemp                ; A39B
    LDA Board,Y                 ; A39E
    CMP #$00                    ; A3A1
    BNE B0CD_A3A8               ; A3A3
    JMP B0CD_A44C               ; A3A5
B0CD_A3A8:
    LDA Board,Y                 ; A3A8
    CMP #$0B                    ; A3AB
    BNE B0CD_A3B2               ; A3AD
    JMP B0CD_A44C               ; A3AF
B0CD_A3B2:
    LDY CellTemp                ; A3B2
    LDX DropFromCell            ; A3B5
    LDA #$00                    ; A3B8
    STA ListIndex               ; A3BA
    LDA Board,Y                 ; A3BD
    STA CellIndex               ; A3C0
    DEC CellIndex               ; A3C3
B0CD_A3C6:
    LDA CellIndex               ; A3C6
    BEQ B0CD_A3DA               ; A3C9
    LDA ListIndex               ; A3CB
    CLC                         ; A3CE
    ADC #$02                    ; A3CF
    STA ListIndex               ; A3D1
    DEC CellIndex               ; A3D4
    JMP B0CD_A3C6               ; A3D7
B0CD_A3DA:
    LDA ListIndex               ; A3DA
    STA BlockSrcLo              ; A3DD
    LDA #$04                    ; A3E0
    STA BlockArgs               ; A3E2
    LDA LD409,X                 ; A3E5
    STA BlockArgs+1             ; A3E8
    LDA LD48D,X                 ; A3EB
    STA BlockArgs+2             ; A3EE
    LDA #$02                    ; A3F1
    STA BlockArgs+3             ; A3F3
    LDA #$02                    ; A3F6
    STA BlockArgs+4             ; A3F8
    JSR QueueBlockPair          ; A3FB
    LDA LD409,Y                 ; A3FE
    STA BlockSrcLo              ; A401
    LDA LD48D,Y                 ; A404
    STA BlockArgs               ; A407
    LDA LD409,Y                 ; A40A
    STA BlockArgs+1             ; A40D
    LDA LD48D,Y                 ; A410
    STA BlockArgs+2             ; A413
    LDA #$02                    ; A416
    STA BlockArgs+3             ; A418
    LDA #$02                    ; A41B
    STA BlockArgs+4             ; A41D
    JSR QueueBlockPair          ; A420
    INC PairListed              ; A423
    CMP #$03                    ; A426
    BCC B0CD_A432               ; A428
    JSR EndFrame                ; A42A
    LDA #$00                    ; A42D
    STA PairListed              ; A42F
B0CD_A432:
    LDY CellTemp                ; A432
    LDX DropFromCell            ; A435
    LDA Board,Y                 ; A438
    STA Board,X                 ; A43B
    LDA #$00                    ; A43E
    STA Board,Y                 ; A440
    LDA CellTemp                ; A443
    STA DropFromCell            ; A446
    JMP B0CD_A392               ; A449
B0CD_A44C:
    RTS                         ; A44C
; data region $19A44D-$19A456 (unused): bank 0CD $A44D-$A456: the first 10 bytes of the routine at $A44D (LDA #$0C / STA $30 / JSR $E18A / LDA #$09 / LDX $0628 / LDY $0627 / JSR $E496 / RTS), which maps bank $0C at $8000 (STA $30 / JSR $E18A) and draws sprite 9 at X $0628, Y $0627 (JSR $E496); nothing reaches it: it follows the RTS at $A44C, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0C0-0CF gives $A44D or any of the 4 instruction addresses after it up to $A456; the read flags in the log are only the discarded read after the RTS at $A44C ($A44D) and the discarded read of the page-crossing BNE at $A4E5 ($A456); the bytes after it are noted at $A457
    .byte $A9,$0C,$85,$30,$20,$8A,$E1,$A9,$09,$AE
; data region $19A457-$19A45F (unused): bank 0CD $A457-$A45F: rest of a routine at $A44D that nothing calls (LDA #$0C / STA $30 / JSR MapRom8000 / LDA #$09 / LDX $0628 / LDY $0627 / JSR DrawSpriteAt / RTS: sprite 9 at $0628/$0627); no JSR/JMP, word or pair points to $A44D
    .byte $28,$06,$AC,$27,$06,$20,$96,$E4,$60
MoveHeldTile:
; steps the held tile sprite left ($063C), right ($063D) or down ($063E) by $0645/$0646 to $0696/$0697; on arrival writes tile $0621 to the board, clears the old cell and sets $0656
    LDA CursorSprite            ; A460
    CMP #$25                    ; A463
    BNE B0CD_A46A               ; A465
    JMP B0CD_A5E2               ; A467
B0CD_A46A:
    LDA MoveLeft                ; A46A
    CMP #$01                    ; A46D
    BNE B0CD_A4E0               ; A46F
    LDA CursorXFrac             ; A471
    SEC                         ; A474
    SBC CursorStep+1            ; A475
    STA CursorXFrac             ; A478
    LDA CursorX                 ; A47B
    SBC CursorStep              ; A47E
    STA CursorX                 ; A481
    LDA CursorX                 ; A484
    CMP MoveTarget              ; A487
    BCC B0CD_A48F               ; A48A
    JMP B0CD_A4DA               ; A48C
B0CD_A48F:
    LDA MoveTarget              ; A48F
    STA CursorX                 ; A492
    LDA #$00                    ; A495
    STA MoveLeft                ; A497
    LDX CursorX                 ; A49A
    LDY CursorY                 ; A49D
    JSR PixelToBoardCell        ; A4A0
    LDX BoardCell               ; A4A3
    LDY LevelNumber             ; A4A6
    LDA LD533,Y                 ; A4A9
    CMP CursorX                 ; A4AC
    BEQ B0CD_A4CA               ; A4AF
    LDA BoardCell               ; A4B1
    CLC                         ; A4B4
    ADC #$0B                    ; A4B5
    STA CellIndex               ; A4B7
    LDY CellIndex               ; A4BA
    LDA Board,Y                 ; A4BD
    CMP #$00                    ; A4C0
    BEQ B0CD_A4CA               ; A4C2
    LDA HeldTile                ; A4C4
    STA Board,X                 ; A4C7
B0CD_A4CA:
    INC BoardCell               ; A4CA
    LDY BoardCell               ; A4CD
    LDA #$00                    ; A4D0
    STA Board,Y                 ; A4D2
    LDA #$01                    ; A4D5
    STA CheckMatches            ; A4D7
B0CD_A4DA:
    JSR DrawCursor              ; A4DA
    JMP B0CD_A5E2               ; A4DD
B0CD_A4E0:
    LDA MoveRight               ; A4E0
    CMP #$02                    ; A4E3
    BNE B0CD_A556               ; A4E5
    LDA CursorXFrac             ; A4E7
    CLC                         ; A4EA
    ADC CursorStep+1            ; A4EB
    STA CursorXFrac             ; A4EE
    LDA CursorX                 ; A4F1
    ADC CursorStep              ; A4F4
    STA CursorX                 ; A4F7
    LDA CursorX                 ; A4FA
    CMP MoveTarget              ; A4FD
    BCS B0CD_A505               ; A500
    JMP B0CD_A550               ; A502
B0CD_A505:
    LDA MoveTarget              ; A505
    STA CursorX                 ; A508
    LDA #$00                    ; A50B
    STA MoveRight               ; A50D
    LDX CursorX                 ; A510
    LDY CursorY                 ; A513
    JSR PixelToBoardCell        ; A516
    LDX BoardCell               ; A519
    LDY LevelNumber             ; A51C
    LDA LD533,Y                 ; A51F
    CMP CursorX                 ; A522
    BEQ B0CD_A540               ; A525
    LDA BoardCell               ; A527
    CLC                         ; A52A
    ADC #$0B                    ; A52B
    STA CellIndex               ; A52D
    LDY CellIndex               ; A530
    LDA Board,Y                 ; A533
    CMP #$00                    ; A536
    BEQ B0CD_A540               ; A538
    LDA HeldTile                ; A53A
    STA Board,X                 ; A53D
B0CD_A540:
    DEC BoardCell               ; A540
    LDY BoardCell               ; A543
    LDA #$00                    ; A546
    STA Board,Y                 ; A548
    LDA #$01                    ; A54B
    STA CheckMatches            ; A54D
B0CD_A550:
    JSR DrawCursor              ; A550
    JMP B0CD_A5E2               ; A553
B0CD_A556:
    LDA LiftCarry               ; A556
    CMP #$01                    ; A559
    BNE B0CD_A560               ; A55B
    JMP B0CD_A5E2               ; A55D
B0CD_A560:
    LDA MoveDown                ; A560
    CMP #$03                    ; A563
    BNE B0CD_A5E2               ; A565
    LDA CursorYFrac             ; A567
    CLC                         ; A56A
    ADC CursorStep+1            ; A56B
    STA CursorYFrac             ; A56E
    LDA CursorY                 ; A571
    ADC CursorStep              ; A574
    STA CursorY                 ; A577
    LDA CursorY                 ; A57A
    CMP MoveTarget+1            ; A57D
    BCS B0CD_A585               ; A580
    JMP B0CD_A5DC               ; A582
B0CD_A585:
    LDA MoveTarget+1            ; A585
    STA CursorY                 ; A588
    LDA #$00                    ; A58B
    STA MoveDown                ; A58D
    LDY LevelNumber             ; A590
    LDA LD533,Y                 ; A593
    CMP CursorX                 ; A596
    BEQ B0CD_A5DC               ; A599
    LDX CursorX                 ; A59B
    LDY CursorY                 ; A59E
    JSR PixelToBoardCell        ; A5A1
    STA BoardCell               ; A5A4
    LDA BoardCell               ; A5A7
    CLC                         ; A5AA
    ADC #$0B                    ; A5AB
    STA CellIndex               ; A5AD
    LDY CellIndex               ; A5B0
    LDA Board,Y                 ; A5B3
    CMP #$00                    ; A5B6
    BNE B0CD_A5CE               ; A5B8
    LDA BoardCell               ; A5BA
    SEC                         ; A5BD
    SBC #$0B                    ; A5BE
    STA CellIndex               ; A5C0
    LDY CellIndex               ; A5C3
    LDA #$00                    ; A5C6
    STA Board,Y                 ; A5C8
    JMP B0CD_A5DC               ; A5CB
B0CD_A5CE:
    LDA #$01                    ; A5CE
    STA CheckMatches            ; A5D0
    LDY BoardCell               ; A5D3
    LDA HeldTile                ; A5D6
    STA Board,Y                 ; A5D9
B0CD_A5DC:
    JSR DrawCursor              ; A5DC
    JMP B0CD_A5E2               ; A5DF
B0CD_A5E2:
    LDA #$00                    ; A5E2
    STA LiftCarry               ; A5E4
    RTS                         ; A5E7
CheckCursorOnButtons:
; cursor at Y $9C-$CC, X < $34: draws the highlighted button; A held sets $0694 (restart, Y < $B4) or $0695 (quit)
    LDA CursorX                 ; A5E8
    CMP #$04                    ; A5EB
    BCS B0CD_A5F2               ; A5ED
    JMP B0CD_A6EA               ; A5EF
B0CD_A5F2:
    LDA CursorX                 ; A5F2
    CMP #$34                    ; A5F5
    BCC B0CD_A5FC               ; A5F7
    JMP B0CD_A6EA               ; A5F9
B0CD_A5FC:
    LDA CursorY                 ; A5FC
    CMP #$9C                    ; A5FF
    BCS B0CD_A606               ; A601
    JMP B0CD_A6EA               ; A603
B0CD_A606:
    LDA CursorY                 ; A606
    CMP #$CC                    ; A609
    BCC B0CD_A610               ; A60B
    JMP B0CD_A6EA               ; A60D
B0CD_A610:
    LDA CursorY                 ; A610
    CMP #$B4                    ; A613
    BCC B0CD_A61A               ; A615
    JMP B0CD_A67F               ; A617
B0CD_A61A:
    JSR JmpBiosKeyFun           ; A61A
    LDA PadHeld                 ; A61D
    AND #$80                    ; A61F
    BEQ B0CD_A628               ; A621
    LDA #$01                    ; A623
    STA RestartRequest          ; A625
B0CD_A628:
    LDA ButtonHighlight         ; A628
    CMP #$01                    ; A62B
    BNE B0CD_A632               ; A62D
    JMP B0CD_A717               ; A62F
B0CD_A632:
    LDA #$46                    ; A632
    STA BlockSrcLo              ; A634
    LDA #$04                    ; A637
    STA BlockArgs               ; A639
    LDA #$80                    ; A63C
    STA BlockArgs+1             ; A63E
    LDA #$02                    ; A641
    STA BlockArgs+2             ; A643
    LDA #$06                    ; A646
    STA BlockArgs+3             ; A648
    LDA #$02                    ; A64B
    STA BlockArgs+4             ; A64D
    JSR QueueBlockPair          ; A650
    JSR EndFrame                ; A653
    LDA #$C0                    ; A656
    STA BlockSrcLo              ; A658
    LDA #$02                    ; A65B
    STA BlockArgs               ; A65D
    LDA #$C0                    ; A660
    STA BlockArgs+1             ; A662
    LDA #$02                    ; A665
    STA BlockArgs+2             ; A667
    LDA #$06                    ; A66A
    STA BlockArgs+3             ; A66C
    LDA #$04                    ; A66F
    STA BlockArgs+4             ; A671
    JSR QueueBlockPair          ; A674
    LDA #$01                    ; A677
    STA ButtonHighlight         ; A679
    JMP B0CD_A717               ; A67C
B0CD_A67F:
    JSR JmpBiosKeyFun           ; A67F
    LDA PadHeld                 ; A682
    AND #$80                    ; A684
    BEQ B0CD_A68D               ; A686
    LDA #$01                    ; A688
    STA QuitRequest             ; A68A
B0CD_A68D:
    LDA ButtonHighlight         ; A68D
    CMP #$02                    ; A690
    BNE B0CD_A697               ; A692
    JMP B0CD_A717               ; A694
B0CD_A697:
    LDA $5400                   ; A697
    LDA #$86                    ; A69A
    STA BlockSrcLo              ; A69C
    LDA #$04                    ; A69F
    STA BlockArgs               ; A6A1
    LDA #$C0                    ; A6A4
    STA BlockArgs+1             ; A6A6
    LDA #$02                    ; A6A9
    STA BlockArgs+2             ; A6AB
    LDA #$06                    ; A6AE
    STA BlockArgs+3             ; A6B0
    LDA #$04                    ; A6B3
    STA BlockArgs+4             ; A6B5
    JSR QueueBlockPair          ; A6B8
    JSR EndFrame                ; A6BB
    LDA #$80                    ; A6BE
    STA BlockSrcLo              ; A6C0
    LDA #$02                    ; A6C3
    STA BlockArgs               ; A6C5
    LDA #$80                    ; A6C8
    STA BlockArgs+1             ; A6CA
    LDA #$02                    ; A6CD
    STA BlockArgs+2             ; A6CF
    LDA #$06                    ; A6D2
    STA BlockArgs+3             ; A6D4
    LDA #$02                    ; A6D7
    STA BlockArgs+4             ; A6D9
    JSR QueueBlockPair          ; A6DC
    JSR EndFrame                ; A6DF
    LDA #$02                    ; A6E2
    STA ButtonHighlight         ; A6E4
    JMP B0CD_A717               ; A6E7
B0CD_A6EA:
    LDA ButtonHighlight         ; A6EA
    CMP #$00                    ; A6ED
    BEQ B0CD_A717               ; A6EF
    LDA #$80                    ; A6F1
    STA BlockSrcLo              ; A6F3
    LDA #$02                    ; A6F6
    STA BlockArgs               ; A6F8
    LDA #$80                    ; A6FB
    STA BlockArgs+1             ; A6FD
    LDA #$02                    ; A700
    STA BlockArgs+2             ; A702
    LDA #$06                    ; A705
    STA BlockArgs+3             ; A707
    LDA #$06                    ; A70A
    STA BlockArgs+4             ; A70C
    JSR QueueBlockPair          ; A70F
    LDA #$00                    ; A712
    STA ButtonHighlight         ; A714
B0CD_A717:
    RTS                         ; A717
DrawStatusNumbers:
; digit sprites: bonus $0667-$066A at ($14,$78), score $0662-$0665 at ($0C,$5F), level $067F/$0680 at ($16/$22,$8D); counts the bonus while $0698 is set
    LDA #$00                    ; A718
    STA CellIndex               ; A71A
    LDA #$14                    ; A71D
    STA DigitX                  ; A71F
    LDA #$78                    ; A722
    STA DigitY                  ; A724
    LDA #$0B                    ; A727
    STA DigitSprite             ; A729
    LDA #$0B                    ; A72C
    STA DigitBase               ; A72E
    LDA BonusRunning            ; A731
    CMP #$01                    ; A734
    BNE B0CD_A73B               ; A736
    JSR CountDownBonus          ; A738
B0CD_A73B:
    LDY CellIndex               ; A73B
    LDA BonusDigits,Y           ; A73E
    CLC                         ; A741
    ADC DigitBase               ; A742
    STA DigitSprite             ; A745
    LDA #$0C                    ; A748
    STA Addr8000Bank            ; A74A
    JSR MapRom8000              ; A74C
    LDA DigitSprite             ; A74F
    LDX DigitX                  ; A752
    LDY DigitY                  ; A755
    JSR DrawSpriteAt            ; A758
    LDA DigitX                  ; A75B
    CLC                         ; A75E
    ADC #$08                    ; A75F
    STA DigitX                  ; A761
    INC CellIndex               ; A764
    LDA CellIndex               ; A767
    CMP #$04                    ; A76A
    BCC B0CD_A73B               ; A76C
    LDA #$00                    ; A76E
    STA CellIndex               ; A770
    LDA #$0C                    ; A773
    STA DigitX                  ; A775
    LDA #$5F                    ; A778
    STA DigitY                  ; A77A
    LDA #$0B                    ; A77D
    STA DigitSprite             ; A77F
    LDA #$0B                    ; A782
    STA DigitBase               ; A784
B0CD_A787:
    LDY CellIndex               ; A787
    LDA ScoreDigits,Y           ; A78A
    CLC                         ; A78D
    ADC DigitBase               ; A78E
    STA DigitSprite             ; A791
    LDA #$0C                    ; A794
    STA Addr8000Bank            ; A796
    JSR MapRom8000              ; A798
    LDA DigitSprite             ; A79B
    LDX DigitX                  ; A79E
    LDY DigitY                  ; A7A1
    JSR DrawSpriteAt            ; A7A4
    LDA DigitX                  ; A7A7
    CLC                         ; A7AA
    ADC #$08                    ; A7AB
    STA DigitX                  ; A7AD
    INC CellIndex               ; A7B0
    LDA CellIndex               ; A7B3
    CMP #$04                    ; A7B6
    BCC B0CD_A787               ; A7B8
    LDA #$16                    ; A7BA
    STA DigitX                  ; A7BC
    LDA #$8D                    ; A7BF
    STA DigitY                  ; A7C1
    LDA #$0B                    ; A7C4
    STA DigitBase               ; A7C6
    LDA LevelDigits             ; A7C9
    CLC                         ; A7CC
    ADC DigitBase               ; A7CD
    STA DigitSprite             ; A7D0
    LDA DigitSprite             ; A7D3
    LDX DigitX                  ; A7D6
    LDY DigitY                  ; A7D9
    JSR DrawSpriteAt            ; A7DC
    LDA #$22                    ; A7DF
    STA DigitX                  ; A7E1
    LDA #$8D                    ; A7E4
    STA DigitY                  ; A7E6
    LDA #$0B                    ; A7E9
    STA DigitBase               ; A7EB
    LDA LevelDigits+1           ; A7EE
    CLC                         ; A7F1
    ADC DigitBase               ; A7F2
    STA DigitSprite             ; A7F5
    LDA DigitSprite             ; A7F8
    LDX DigitX                  ; A7FB
    LDY DigitY                  ; A7FE
    JSR DrawSpriteAt            ; A801
    RTS                         ; A804
; data region $19A805-$19A805 (unused): bank 0CD $A805: first byte (LDA opcode) of the routine at $A805 (LDA #$00 / STA $060D / LDA #$17 / STA $0615 / LDA #$61 / STA $0625 / LDA $0615 / STA $0649 / LDA #$04 / STA $0650 / LDA $0625 / STA $0651 / LDA #$01 / STA $0652 ...), which three times (counter $060D) queues a 1x1 screen block with $0649 = $17-$19 and $0651 = $61-$63; nothing reaches it: it follows the RTS at $A804, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 0C0-0CF gives $A805; the read flag in the log is only the discarded read after the RTS at $A804; the bytes after it are noted at $A806
    .byte $A9
; data region $19A806-$19A843 (unused): bank 0CD $A806-$A843: rest of a routine at $A805 that nothing calls: three times (counter $060D) queues a 1x1 screen block with QueueBlockPair ($C9EE): $0649 = $17, $18, $19, $0650 = 4, $0651 = $61, $62, $63, $0652-$0654 = 1; RTS at $A843
    .byte $00,$8D,$0D,$06,$A9,$17,$8D,$15,$06,$A9,$61,$8D,$25,$06,$AD,$15
    .byte $06,$8D,$49,$06,$A9,$04,$8D,$50,$06,$AD,$25,$06,$8D,$51,$06,$A9
    .byte $01,$8D,$52,$06,$8D,$53,$06,$8D,$54,$06,$20,$EE,$C9,$EE,$15,$06
    .byte $EE,$25,$06,$EE,$0D,$06,$AD,$0D,$06,$C9,$03,$90,$D1,$60
CountDownBonus:
; once every $3C frames ($0671) takes 1 from bonus digit $0669, borrowing from $0668 and $0667
    INC BonusTick               ; A844
    LDA BonusTick               ; A847
    CMP #$3C                    ; A84A
    BCC B0CD_A881               ; A84C
    LDA #$00                    ; A84E
    STA BonusTick               ; A850
    LDA BonusDigits+2           ; A853
    BEQ B0CD_A85E               ; A856
    DEC BonusDigits+2           ; A858
    JMP B0CD_A881               ; A85B
B0CD_A85E:
    LDA BonusDigits+1           ; A85E
    BEQ B0CD_A86E               ; A861
    DEC BonusDigits+1           ; A863
    LDA #$09                    ; A866
    STA BonusDigits+2           ; A868
    JMP B0CD_A881               ; A86B
B0CD_A86E:
    LDA BonusDigits             ; A86E
    BEQ B0CD_A881               ; A871
    DEC BonusDigits             ; A873
    LDA #$09                    ; A876
    STA BonusDigits+1           ; A878
    STA BonusDigits+2           ; A87B
    JMP B0CD_A881               ; A87E
B0CD_A881:
    RTS                         ; A881
AddMatchScore:
; adds 2 to score digit $0664 with decimal carry into $0663 and $0662
    LDA ScoreDigits+2           ; A882
    CLC                         ; A885
    ADC #$02                    ; A886
    STA ScoreDigits+2           ; A888
    SEC                         ; A88B
    SBC #$0A                    ; A88C
    BCC B0CD_A8B1               ; A88E
    STA ScoreDigits+2           ; A890
    INC ScoreDigits+1           ; A893
    LDA ScoreDigits+1           ; A896
    CMP #$0A                    ; A899
    BNE B0CD_A8B1               ; A89B
    LDA #$00                    ; A89D
    STA ScoreDigits+1           ; A89F
    INC ScoreDigits             ; A8A2
    LDA ScoreDigits             ; A8A5
    CMP #$0A                    ; A8A8
    BNE B0CD_A8B1               ; A8AA
    LDA #$00                    ; A8AC
    STA ScoreDigits             ; A8AE
B0CD_A8B1:
    RTS                         ; A8B1
AddMultiMatchScore:
; three or more matched tiles ($0659 >= 3, RemoveMatchedTiles): adds 3 to score digit $0664 with decimal carry into $0663 and $0662
    LDA ScoreDigits+2           ; A8B2
    CLC                         ; A8B5
    ADC #$03                    ; A8B6
    STA ScoreDigits+2           ; A8B8
    SEC                         ; A8BB
    SBC #$0A                    ; A8BC
    BCC B0CD_A8E1               ; A8BE
    STA ScoreDigits+2           ; A8C0
    INC ScoreDigits+1           ; A8C3
    LDA ScoreDigits+1           ; A8C6
    CMP #$0A                    ; A8C9
    BCC B0CD_A8E1               ; A8CB
    LDA #$00                    ; A8CD
    STA ScoreDigits+1           ; A8CF
    INC ScoreDigits             ; A8D2
    LDA ScoreDigits             ; A8D5
    CMP #$0A                    ; A8D8
    BCC B0CD_A8E1               ; A8DA
    LDA #$00                    ; A8DC
    STA ScoreDigits             ; A8DE
B0CD_A8E1:
    RTS                         ; A8E1
DrawLevelEndDigits:
; level end screen: digit sprites of the bonus $0667-$066A at Y $B0, the score $0662-$0665 at Y $96 and the total $068E-$0691 at Y $C6
    LDA #$00                    ; A8E2
    STA CellIndex               ; A8E4
    LDA #$A0                    ; A8E7
    STA DigitX                  ; A8E9
    LDA #$B0                    ; A8EC
    STA DigitY                  ; A8EE
    LDA #$15                    ; A8F1
    STA DigitBase               ; A8F3
B0CD_A8F6:
    LDY CellIndex               ; A8F6
    LDA BonusDigits,Y           ; A8F9
    CLC                         ; A8FC
    ADC DigitBase               ; A8FD
    STA DigitSprite             ; A900
    LDA DigitSprite             ; A903
    LDX DigitX                  ; A906
    LDY DigitY                  ; A909
    JSR DrawSpriteAt            ; A90C
    LDA DigitX                  ; A90F
    CLC                         ; A912
    ADC #$10                    ; A913
    STA DigitX                  ; A915
    INC CellIndex               ; A918
    LDA CellIndex               ; A91B
    CMP #$04                    ; A91E
    BCC B0CD_A8F6               ; A920
    LDA #$00                    ; A922
    STA CellIndex               ; A924
    LDA #$90                    ; A927
    STA DigitX                  ; A929
    LDA #$96                    ; A92C
    STA DigitY                  ; A92E
    LDA #$15                    ; A931
    STA DigitBase               ; A933
B0CD_A936:
    LDY CellIndex               ; A936
    LDA ScoreDigits,Y           ; A939
    CLC                         ; A93C
    ADC DigitBase               ; A93D
    STA DigitSprite             ; A940
    LDA DigitSprite             ; A943
    LDX DigitX                  ; A946
    LDY DigitY                  ; A949
    JSR DrawSpriteAt            ; A94C
    LDA DigitX                  ; A94F
    CLC                         ; A952
    ADC #$10                    ; A953
    STA DigitX                  ; A955
    INC CellIndex               ; A958
    LDA CellIndex               ; A95B
    CMP #$04                    ; A95E
    BCC B0CD_A936               ; A960
    LDA #$00                    ; A962
    STA CellIndex               ; A964
    LDA #$90                    ; A967
    STA DigitX                  ; A969
    LDA #$C6                    ; A96C
    STA DigitY                  ; A96E
    LDA #$15                    ; A971
    STA DigitBase               ; A973
B0CD_A976:
    LDY CellIndex               ; A976
    LDA TotalDigits,Y           ; A979
    CLC                         ; A97C
    ADC DigitBase               ; A97D
    STA DigitSprite             ; A980
    LDA DigitSprite             ; A983
    LDX DigitX                  ; A986
    LDY DigitY                  ; A989
    JSR DrawSpriteAt            ; A98C
    LDA DigitX                  ; A98F
    CLC                         ; A992
    ADC #$10                    ; A993
    STA DigitX                  ; A995
    INC CellIndex               ; A998
    LDA CellIndex               ; A99B
    CMP #$04                    ; A99E
    BCC B0CD_A976               ; A9A0
    RTS                         ; A9A2
AddBonusToScore:
; total $068E-$0692 = bonus digits $0667-$066A added to score digits $0663-$0666 column by column with decimal carry; $068E = $0662 + carry
    LDA #$04                    ; A9A3
    STA CellTemp                ; A9A5
    LDA #$04                    ; A9A8
    STA CellIndex               ; A9AA
    LDA #$00                    ; A9AD
    STA ListIndex               ; A9AF
B0CD_A9B2:
    DEC CellIndex               ; A9B2
    LDY CellTemp                ; A9B5
    LDX CellIndex               ; A9B8
    LDA BonusDigits,X           ; A9BB
    CLC                         ; A9BE
    ADC ScoreDigits,Y           ; A9BF
    CLC                         ; A9C2
    ADC ListIndex               ; A9C3
    STA TotalDigits,Y           ; A9C6
    SEC                         ; A9C9
    SBC #$0A                    ; A9CA
    BCS B0CD_A9D6               ; A9CC
    LDA #$00                    ; A9CE
    STA ListIndex               ; A9D0
    JMP B0CD_A9DE               ; A9D3
B0CD_A9D6:
    STA TotalDigits,Y           ; A9D6
    LDA #$01                    ; A9D9
    STA ListIndex               ; A9DB
B0CD_A9DE:
    DEC CellTemp                ; A9DE
    LDA CellIndex               ; A9E1
    CMP #$00                    ; A9E4
    BNE B0CD_A9B2               ; A9E6
    LDA ScoreDigits             ; A9E8
    STA TotalDigits             ; A9EB
    LDA TotalDigits             ; A9EE
    CLC                         ; A9F1
    ADC ListIndex               ; A9F2
    STA TotalDigits             ; A9F5
    RTS                         ; A9F8
AnimateLevelIntro:
; while $0683 is 1 or 2, slides the letter and level-digit sprites ($D57F) left to their places, waits $5A frames ($0683 = 3), slides them out to the left, then sets $0683 = 4
    LDA IntroPhase              ; A9F9
    CMP #$02                    ; A9FC
    BEQ B0CD_AA0A               ; A9FE
    LDA IntroPhase              ; AA00
    CMP #$01                    ; AA03
    BEQ B0CD_AA0A               ; AA05
    JMP B0CD_ABD5               ; AA07
B0CD_AA0A:
    LDA #$00                    ; AA0A
    STA CellTemp                ; AA0C
    INC CellTemp                ; AA0F
    LDY CellTemp                ; AA12
    LDA LD57F,Y                 ; AA15
    STA IntroSprite             ; AA18
    LDA IntroLetterX            ; AA1B
    CMP #$60                    ; AA1E
    BCC B0CD_AA3A               ; AA20
    LDA IntroLetterX            ; AA22
    STA IntroX                  ; AA25
    JSR MoveIntroLetterLeft     ; AA28
    LDA IntroX                  ; AA2B
    STA IntroLetterX            ; AA2E
    CMP #$60                    ; AA31
    BCS B0CD_AA3A               ; AA33
    LDA #$5F                    ; AA35
    STA IntroLetterX            ; AA37
B0CD_AA3A:
    LDA IntroLetterX            ; AA3A
    STA IntroX                  ; AA3D
    JSR DrawIntroLetter         ; AA40
    INC CellTemp                ; AA43
    LDY CellTemp                ; AA46
    LDA LD57F,Y                 ; AA49
    STA IntroSprite             ; AA4C
    LDA IntroLetterX            ; AA4F
    CMP #$60                    ; AA52
    BCS B0CD_AA75               ; AA54
    LDA IntroLetterX+1          ; AA56
    CMP #$70                    ; AA59
    BCC B0CD_AA75               ; AA5B
    LDA IntroLetterX+1          ; AA5D
    STA IntroX                  ; AA60
    JSR MoveIntroLetterLeft     ; AA63
    LDA IntroX                  ; AA66
    STA IntroLetterX+1          ; AA69
    CMP #$70                    ; AA6C
    BCS B0CD_AA75               ; AA6E
    LDA #$6F                    ; AA70
    STA IntroLetterX+1          ; AA72
B0CD_AA75:
    LDA IntroLetterX+1          ; AA75
    CMP #$FF                    ; AA78
    BEQ B0CD_AA85               ; AA7A
    LDA IntroLetterX+1          ; AA7C
    STA IntroX                  ; AA7F
    JSR DrawIntroLetter         ; AA82
B0CD_AA85:
    INC CellTemp                ; AA85
    LDY CellTemp                ; AA88
    LDA LD57F,Y                 ; AA8B
    STA IntroSprite             ; AA8E
    LDA IntroLetterX+1          ; AA91
    CMP #$70                    ; AA94
    BCS B0CD_AAB7               ; AA96
    LDA IntroLetterX+2          ; AA98
    CMP #$80                    ; AA9B
    BCC B0CD_AAB7               ; AA9D
    LDA IntroLetterX+2          ; AA9F
    STA IntroX                  ; AAA2
    JSR MoveIntroLetterLeft     ; AAA5
    LDA IntroX                  ; AAA8
    STA IntroLetterX+2          ; AAAB
    CMP #$80                    ; AAAE
    BCS B0CD_AAB7               ; AAB0
    LDA #$7F                    ; AAB2
    STA IntroLetterX+2          ; AAB4
B0CD_AAB7:
    LDA IntroLetterX+2          ; AAB7
    CMP #$FF                    ; AABA
    BEQ B0CD_AAC7               ; AABC
    LDA IntroLetterX+2          ; AABE
    STA IntroX                  ; AAC1
    JSR DrawIntroLetter         ; AAC4
B0CD_AAC7:
    INC CellTemp                ; AAC7
    LDY CellTemp                ; AACA
    LDA LD57F,Y                 ; AACD
    STA IntroSprite             ; AAD0
    LDA IntroLetterX+2          ; AAD3
    CMP #$80                    ; AAD6
    BCS B0CD_AAF9               ; AAD8
    LDA IntroLetterX+3          ; AADA
    CMP #$90                    ; AADD
    BCC B0CD_AAF9               ; AADF
    LDA IntroLetterX+3          ; AAE1
    STA IntroX                  ; AAE4
    JSR MoveIntroLetterLeft     ; AAE7
    LDA IntroX                  ; AAEA
    STA IntroLetterX+3          ; AAED
    CMP #$90                    ; AAF0
    BCS B0CD_AAF9               ; AAF2
    LDA #$8F                    ; AAF4
    STA IntroLetterX+3          ; AAF6
B0CD_AAF9:
    LDA IntroLetterX+3          ; AAF9
    CMP #$FF                    ; AAFC
    BEQ B0CD_AB09               ; AAFE
    LDA IntroLetterX+3          ; AB00
    STA IntroX                  ; AB03
    JSR DrawIntroLetter         ; AB06
B0CD_AB09:
    INC CellTemp                ; AB09
    LDY CellTemp                ; AB0C
    LDA LD57F,Y                 ; AB0F
    STA IntroSprite             ; AB12
    LDA IntroLetterX+3          ; AB15
    CMP #$90                    ; AB18
    BCS B0CD_AB3B               ; AB1A
    LDA IntroLetterX+4          ; AB1C
    CMP #$A0                    ; AB1F
    BCC B0CD_AB3B               ; AB21
    LDA IntroLetterX+4          ; AB23
    STA IntroX                  ; AB26
    JSR MoveIntroLetterLeft     ; AB29
    LDA IntroX                  ; AB2C
    STA IntroLetterX+4          ; AB2F
    CMP #$A0                    ; AB32
    BCS B0CD_AB3B               ; AB34
    LDA #$9F                    ; AB36
    STA IntroLetterX+4          ; AB38
B0CD_AB3B:
    LDA IntroLetterX+4          ; AB3B
    CMP #$FF                    ; AB3E
    BEQ B0CD_AB4B               ; AB40
    LDA IntroLetterX+4          ; AB42
    STA IntroX                  ; AB45
    JSR DrawIntroLetter         ; AB48
B0CD_AB4B:
    LDA #$26                    ; AB4B
    CLC                         ; AB4D
    ADC LevelDigits             ; AB4E
    STA IntroSprite             ; AB51
    LDA IntroLetterX+4          ; AB54
    CMP #$A0                    ; AB57
    BCS B0CD_AB7A               ; AB59
    LDA IntroDigitX             ; AB5B
    CMP #$B0                    ; AB5E
    BCC B0CD_AB7A               ; AB60
    LDA IntroDigitX             ; AB62
    STA IntroX                  ; AB65
    JSR MoveIntroLetterLeft     ; AB68
    LDA IntroX                  ; AB6B
    STA IntroDigitX             ; AB6E
    CMP #$B0                    ; AB71
    BCS B0CD_AB7A               ; AB73
    LDA #$AF                    ; AB75
    STA IntroDigitX             ; AB77
B0CD_AB7A:
    LDA IntroDigitX             ; AB7A
    CMP #$FF                    ; AB7D
    BEQ B0CD_AB8A               ; AB7F
    LDA IntroDigitX             ; AB81
    STA IntroX                  ; AB84
    JSR DrawIntroLetter         ; AB87
B0CD_AB8A:
    LDA #$26                    ; AB8A
    CLC                         ; AB8C
    ADC LevelDigits+1           ; AB8D
    STA IntroSprite             ; AB90
    LDA IntroDigitX             ; AB93
    CMP #$B0                    ; AB96
    BCS B0CD_ABB9               ; AB98
    LDA IntroDigitX+1           ; AB9A
    CMP #$C0                    ; AB9D
    BCC B0CD_ABB9               ; AB9F
    LDA IntroDigitX+1           ; ABA1
    STA IntroX                  ; ABA4
    JSR MoveIntroLetterLeft     ; ABA7
    LDA IntroX                  ; ABAA
    STA IntroDigitX+1           ; ABAD
    CMP #$C0                    ; ABB0
    BCS B0CD_ABB9               ; ABB2
    LDA #$BF                    ; ABB4
    STA IntroDigitX+1           ; ABB6
B0CD_ABB9:
    LDA IntroDigitX+1           ; ABB9
    CMP #$FF                    ; ABBC
    BEQ B0CD_ABD5               ; ABBE
    LDA IntroDigitX+1           ; ABC0
    STA IntroX                  ; ABC3
    JSR DrawIntroLetter         ; ABC6
    LDA IntroDigitX+1           ; ABC9
    CMP #$C0                    ; ABCC
    BCS B0CD_ABD5               ; ABCE
    LDA #$02                    ; ABD0
    STA IntroPhase              ; ABD2
B0CD_ABD5:
    JSR WaitIntroPause          ; ABD5
    JSR SlideIntroLettersOut    ; ABD8
    RTS                         ; ABDB
WaitIntroPause:
; level intro phase $0683 = 2: counts $0684 up to $5A frames, then phase 3
    LDA IntroPhase              ; ABDC
    CMP #$02                    ; ABDF
    BEQ B0CD_ABE6               ; ABE1
    JMP B0CD_ABF8               ; ABE3
B0CD_ABE6:
    INC IntroPause              ; ABE6
    LDA IntroPause              ; ABE9
    CMP #$5A                    ; ABEC
    BCS B0CD_ABF3               ; ABEE
    JMP B0CD_ABF8               ; ABF0
B0CD_ABF3:
    LDA #$03                    ; ABF3
    STA IntroPhase              ; ABF5
B0CD_ABF8:
    RTS                         ; ABF8
SlideIntroLettersOut:
; intro phase $0683 = 3: the letter sprites $0679-$067D and level digits $0681/$0682 move left one after another (MoveIntroLetterLeft, DrawIntroLetter); phase 4 when the last is below X $10
    LDA IntroPhase              ; ABF9
    CMP #$03                    ; ABFC
    BEQ B0CD_AC03               ; ABFE
    JMP B0CD_AD6C               ; AC00
B0CD_AC03:
    LDA #$00                    ; AC03
    STA CellTemp                ; AC05
    INC CellTemp                ; AC08
    LDY CellTemp                ; AC0B
    LDA LD57F,Y                 ; AC0E
    STA IntroSprite             ; AC11
    LDA IntroLetterX            ; AC14
    CMP #$10                    ; AC17
    BCC B0CD_AC33               ; AC19
    LDA IntroLetterX            ; AC1B
    STA IntroX                  ; AC1E
    JSR MoveIntroLetterLeft     ; AC21
    LDA IntroX                  ; AC24
    STA IntroLetterX            ; AC27
    LDA IntroLetterX            ; AC2A
    STA IntroX                  ; AC2D
    JSR DrawIntroLetter         ; AC30
B0CD_AC33:
    INC CellTemp                ; AC33
    LDY CellTemp                ; AC36
    LDA LD57F,Y                 ; AC39
    STA IntroSprite             ; AC3C
    LDA IntroLetterX            ; AC3F
    CMP #$10                    ; AC42
    BCS B0CD_AC5C               ; AC44
    LDA IntroLetterX+1          ; AC46
    CMP #$10                    ; AC49
    BCC B0CD_AC65               ; AC4B
    LDA IntroLetterX+1          ; AC4D
    STA IntroX                  ; AC50
    JSR MoveIntroLetterLeft     ; AC53
    LDA IntroX                  ; AC56
    STA IntroLetterX+1          ; AC59
B0CD_AC5C:
    LDA IntroLetterX+1          ; AC5C
    STA IntroX                  ; AC5F
    JSR DrawIntroLetter         ; AC62
B0CD_AC65:
    INC CellTemp                ; AC65
    LDY CellTemp                ; AC68
    LDA LD57F,Y                 ; AC6B
    STA IntroSprite             ; AC6E
    LDA IntroLetterX+1          ; AC71
    CMP #$10                    ; AC74
    BCS B0CD_AC8E               ; AC76
    LDA IntroLetterX+2          ; AC78
    CMP #$10                    ; AC7B
    BCC B0CD_AC97               ; AC7D
    LDA IntroLetterX+2          ; AC7F
    STA IntroX                  ; AC82
    JSR MoveIntroLetterLeft     ; AC85
    LDA IntroX                  ; AC88
    STA IntroLetterX+2          ; AC8B
B0CD_AC8E:
    LDA IntroLetterX+2          ; AC8E
    STA IntroX                  ; AC91
    JSR DrawIntroLetter         ; AC94
B0CD_AC97:
    INC CellTemp                ; AC97
    LDY CellTemp                ; AC9A
    LDA LD57F,Y                 ; AC9D
    STA IntroSprite             ; ACA0
    LDA IntroLetterX+2          ; ACA3
    CMP #$10                    ; ACA6
    BCS B0CD_ACC0               ; ACA8
    LDA IntroLetterX+3          ; ACAA
    CMP #$10                    ; ACAD
    BCC B0CD_ACC9               ; ACAF
    LDA IntroLetterX+3          ; ACB1
    STA IntroX                  ; ACB4
    JSR MoveIntroLetterLeft     ; ACB7
    LDA IntroX                  ; ACBA
    STA IntroLetterX+3          ; ACBD
B0CD_ACC0:
    LDA IntroLetterX+3          ; ACC0
    STA IntroX                  ; ACC3
    JSR DrawIntroLetter         ; ACC6
B0CD_ACC9:
    INC CellTemp                ; ACC9
    LDY CellTemp                ; ACCC
    LDA LD57F,Y                 ; ACCF
    STA IntroSprite             ; ACD2
    LDA IntroLetterX+3          ; ACD5
    CMP #$10                    ; ACD8
    BCS B0CD_ACF2               ; ACDA
    LDA IntroLetterX+4          ; ACDC
    CMP #$10                    ; ACDF
    BCC B0CD_ACFB               ; ACE1
    LDA IntroLetterX+4          ; ACE3
    STA IntroX                  ; ACE6
    JSR MoveIntroLetterLeft     ; ACE9
    LDA IntroX                  ; ACEC
    STA IntroLetterX+4          ; ACEF
B0CD_ACF2:
    LDA IntroLetterX+4          ; ACF2
    STA IntroX                  ; ACF5
    JSR DrawIntroLetter         ; ACF8
B0CD_ACFB:
    LDA #$26                    ; ACFB
    CLC                         ; ACFD
    ADC LevelDigits             ; ACFE
    STA IntroSprite             ; AD01
    LDA IntroLetterX+4          ; AD04
    CMP #$10                    ; AD07
    BCS B0CD_AD21               ; AD09
    LDA IntroDigitX             ; AD0B
    CMP #$10                    ; AD0E
    BCC B0CD_AD2A               ; AD10
    LDA IntroDigitX             ; AD12
    STA IntroX                  ; AD15
    JSR MoveIntroLetterLeft     ; AD18
    LDA IntroX                  ; AD1B
    STA IntroDigitX             ; AD1E
B0CD_AD21:
    LDA IntroDigitX             ; AD21
    STA IntroX                  ; AD24
    JSR DrawIntroLetter         ; AD27
B0CD_AD2A:
    LDA #$26                    ; AD2A
    CLC                         ; AD2C
    ADC LevelDigits+1           ; AD2D
    STA IntroSprite             ; AD30
    LDA IntroDigitX             ; AD33
    CMP #$10                    ; AD36
    BCS B0CD_AD50               ; AD38
    LDA IntroDigitX+1           ; AD3A
    CMP #$10                    ; AD3D
    BCC B0CD_AD60               ; AD3F
    LDA IntroDigitX+1           ; AD41
    STA IntroX                  ; AD44
    JSR MoveIntroLetterLeft     ; AD47
    LDA IntroX                  ; AD4A
    STA IntroDigitX+1           ; AD4D
B0CD_AD50:
    LDA IntroDigitX+1           ; AD50
    STA IntroX                  ; AD53
    LDA IntroDigitX+1           ; AD56
    CMP #$15                    ; AD59
    BCC B0CD_AD60               ; AD5B
    JSR DrawIntroLetter         ; AD5D
B0CD_AD60:
    LDA IntroDigitX+1           ; AD60
    CMP #$10                    ; AD63
    BCS B0CD_AD6C               ; AD65
    LDA #$04                    ; AD67
    STA IntroPhase              ; AD69
B0CD_AD6C:
    RTS                         ; AD6C
MoveIntroLetterLeft:
; $0676 -= $0673 with the borrow of $0675 - $0672 (that low byte is computed but never stored)
    LDA IntroXFrac              ; AD6D
    SEC                         ; AD70
    SBC IntroStep               ; AD71
    LDA IntroX                  ; AD74
    SBC IntroStep+1             ; AD77
    STA IntroX                  ; AD7A
    RTS                         ; AD7D
DrawIntroLetter:
; maps bank $0C at $8000, sprite $0674 at X $0676, Y $0678
    LDA #$0C                    ; AD7E
    STA Addr8000Bank            ; AD80
    JSR MapRom8000              ; AD82
    LDA IntroSprite             ; AD85
    LDX IntroX                  ; AD88
    LDY IntroY                  ; AD8B
    JSR DrawSpriteAt            ; AD8E
    RTS                         ; AD91
    .incbin "baserom.bin", $19AD92, $126E   ; 0% read by CPU
