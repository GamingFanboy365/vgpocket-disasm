; Sub Hunter -- bank $1FD, file $3FA000-$3FBFFF, CPU $A000-$BFFF
; code 4065 bytes, CPU data 1004, graphics 0, untouched 4714
.segment "BANK_1FD"

    .byte $0A,$15,$A0,$D7,$A0,$0A,$A1,$3C,$A1,$6E,$A1,$FB,$A2,$BB,$A0,$A0
    .byte $A1,$4D,$AD,$7E,$AD,$17,$A0,$19,$A0,$1D,$A0,$79,$A0,$27,$A0,$10
    .byte $02,$00,$00,$00,$00,$19,$1A
    JSR StopObjectX             ; A027
    JSR StopObjectY             ; A02A
    LDA $05B0                   ; A02D
    CMP #$01                    ; A030
    BNE B1FD_A05B               ; A032
    .byte $A9,$A0,$8D,$86,$05,$A9,$F0,$8D,$87,$05,$A9,$50,$8D,$88,$05,$A9
    .byte $A8,$8D,$89,$05,$BD,$70,$08,$8D,$83,$05,$BD,$40,$08,$8D,$84,$05
    .byte $20,$2E,$A3,$20,$A5,$B5,$60
B1FD_A05B:
    LDA #$20                    ; A05B
    STA $0586                   ; A05D
    LDA #$F0                    ; A060
    STA $0587                   ; A062
    LDA #$50                    ; A065
    STA $0588                   ; A067
    LDA #$A8                    ; A06A
    STA $0589                   ; A06C
    JSR StepObjectByDpad        ; A06F
    JSR CheckCursorPick         ; A072
    JSR CheckAllSubsPlaced      ; A075
    RTS                         ; A078
    .byte $83,$A0,$10,$02,$00,$00,$00,$00,$19,$1A,$BD,$90,$09,$09,$80,$9D
    .byte $90,$09,$A9,$6C,$9D,$90,$08,$A9,$C0,$9D,$A0,$08,$20,$E8,$ED,$D0
    .byte $01,$60,$60
CheckCursorPick:
; on A: cursor position to $0583/$0584, FindSubUnderCursor, DrawSelectedListEntry
    LDA PadPressed              ; A09C
    AND #$80                    ; A09E
    BEQ B1FD_A0BA               ; A0A0
    LDA EVTXPosiL,X             ; A0A2
    STA $0583                   ; A0A5
    LDA EVTYPosiL,X             ; A0A8
    STA $0584                   ; A0AB
    LDA #$00                    ; A0AE
    STA $0585                   ; A0B0
    JSR FindSubUnderCursor      ; A0B3
    JSR DrawSelectedListEntry   ; A0B6
    RTS                         ; A0B9
B1FD_A0BA:
    RTS                         ; A0BA
    .byte $BD,$A0,$BF,$A0,$C1,$A0,$D6,$A0,$0A,$0C,$00,$00,$00,$00,$11,$11
    .byte $11,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16
    RTS                         ; A0D6
    .byte $D9,$A0,$DB,$A0,$DF,$A0,$F4,$A0,$E8,$A0,$10,$01,$00,$00,$00,$00
    .byte $0B
    LDA #$01                    ; A0E8
    STA $058C                   ; A0EA
    JSR SetMoveLimitsAcrossA    ; A0ED
    JSR RunPlacingSub           ; A0F0
    RTS                         ; A0F3
    .byte $FD,$A0,$10,$01,$00,$00,$00,$00,$0E
    LDA #$00                    ; A0FD
    STA $058C                   ; A0FF
    JSR SetMoveLimitsUprightA   ; A102
    JSR RunPlacingSub           ; A105
    RTS                         ; A108
    .byte $60,$0C,$A1,$0E,$A1,$12,$A1,$27,$A1,$1B,$A1,$10,$01,$00,$00,$00
    .byte $00,$0C
    LDA #$01                    ; A11B
    STA $058C                   ; A11D
    JSR SetMoveLimitsAcrossB    ; A120
    JSR RunPlacingSub           ; A123
    RTS                         ; A126
    .byte $30,$A1,$10,$01,$00,$00,$00,$00,$0F
    LDA #$00                    ; A130
    STA $058C                   ; A132
    JSR SetMoveLimitsUprightB   ; A135
    JSR RunPlacingSub           ; A138
    RTS                         ; A13B
    .byte $3E,$A1,$40,$A1,$44,$A1,$59,$A1,$4D,$A1,$10,$01,$00,$00,$00,$00
    .byte $0C
    LDA #$01                    ; A14D
    STA $058C                   ; A14F
    JSR SetMoveLimitsAcrossB    ; A152
    JSR RunPlacingSub           ; A155
    RTS                         ; A158
    .byte $62,$A1,$10,$01,$00,$00,$00,$00,$0F
    LDA #$00                    ; A162
    STA $058C                   ; A164
    JSR SetMoveLimitsUprightB   ; A167
    JSR RunPlacingSub           ; A16A
    RTS                         ; A16D
    .byte $70,$A1,$72,$A1,$76,$A1,$8B,$A1,$7F,$A1,$10,$01,$00,$00,$00,$00
    .byte $0D,$A9,$01,$8D,$8C,$05,$20,$79,$A4,$20,$A2,$A3,$60,$94,$A1,$10
    .byte $01,$00,$00,$00,$00,$10,$A9,$00,$8D,$8C,$05,$20,$8E,$A4,$20,$A2
    .byte $A3,$60,$A2,$A1,$A4,$A1,$AE,$A1,$02,$A2,$61,$A2,$A9,$A2,$C4,$A2
    .byte $B8,$A1,$10,$02,$00,$01,$00,$00,$17,$18,$BD,$40,$08,$CD,$81,$05
    .byte $90,$41,$AD,$B1,$05,$C9,$02,$F0,$17,$AD,$B1,$05,$C9,$03,$F0,$19
    .byte $AD,$B1,$05,$C9,$01,$F0,$00,$A9,$13,$8D,$DF,$0C,$20,$F0,$A1,$60
    .byte $A9,$12,$8D,$DF,$0C,$20,$F0,$A1,$60,$A9,$14,$8D,$DF,$0C,$20,$F0
    .byte $A1,$60,$AD,$B1,$05,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D
    .byte $70,$09,$60,$60,$10,$A2,$08,$05,$00,$00,$00,$00,$05,$06,$07,$08
    .byte $09,$0A,$20,$E8,$ED,$D0,$4B,$20,$13,$EA,$98,$48,$20,$84,$B0,$68
    .byte $A8,$98,$48,$A9,$04,$85,$04,$A9,$08,$85,$05,$20,$A1,$A9,$68,$A8
    .byte $20,$3D,$BA,$AD,$BF,$05,$C9,$04,$D0,$28,$AD,$C0,$05,$C9,$03,$D0
    .byte $21,$AD,$C1,$05,$C9,$03,$D0,$1A,$AD,$C2,$05,$C9,$02,$90,$13,$20
    .byte $D1,$EC,$A9,$58,$8D,$7A,$05,$A9,$01,$8D,$7D,$05,$A9,$40,$20,$5E
    .byte $E1,$60,$60,$6F,$A2,$08,$05,$00,$00,$00,$00,$00,$01,$01,$02,$03
    .byte $04,$20,$E8,$ED,$D0,$34,$20,$13,$EA,$98,$48,$A9,$00,$85,$04,$A9
    .byte $08,$85,$05,$20,$A1,$A9,$68,$A8,$AD,$C3,$05,$C9,$00,$F0,$0C,$A9
    .byte $01,$8D,$AA,$05,$20,$AF,$BC,$20,$E7,$A9,$60,$20,$FD,$BC,$A9,$00
    .byte $8D,$AA,$05,$20,$AF,$BC,$20,$B9,$BB,$60,$60,$B7,$A2,$08,$05,$00
    .byte $00,$00,$00,$05,$06,$07,$08,$09,$0A,$20,$E8,$ED,$D0,$07,$20,$13
    .byte $EA,$20,$E7,$A9,$60,$60,$D2,$A2,$08,$05,$00,$00,$00,$00,$05,$06
    .byte $07,$08,$09,$0A,$20,$E8,$ED,$D0,$1A,$20,$13,$EA,$20,$4C,$AB,$AD
    .byte $C8,$05,$18,$69,$01,$8D,$C8,$05,$AD,$C8,$05,$C9,$0C,$F0,$05,$20
    .byte $E7,$A9,$60,$60,$A9,$17,$8D,$DF,$0C,$20,$A4,$BE,$60,$FD,$A2,$FF
    .byte $A2,$01,$A3,$0A,$A3,$80,$01,$00,$FF,$00,$00,$05,$BD,$40,$08,$C9
    .byte $84,$F0,$08,$BD,$40,$08,$C9,$7E,$F0,$01,$60,$A5,$3F,$D0,$04,$20
    .byte $13,$EA,$60,$BD,$B0,$08,$C9,$FF,$F0,$05,$A9,$80,$85,$3F,$60,$60
StepObjectByDpad:
; JumpTableA on the D-pad bits of PadPressed: X or Y speed +-$10 if the object is inside the limits $0586-$0589
    LDA PadPressed              ; A32E
    AND #$0F                    ; A330
    JSR JumpTableA              ; A332
    .word PressedOther          ; A335
    .word PressedRight          ; A337
    .word PressedLeft           ; A339
    .word PressedOther          ; A33B
    .word PressedDown           ; A33D
    .word PressedOther          ; A33F
    .word PressedOther          ; A341
    .word PressedOther          ; A343
    .word PressedUp             ; A345
    .word PressedOther          ; A347
    .word PressedOther          ; A349
    .word PressedOther          ; A34B
    .word PressedOther          ; A34D
    .word PressedOther          ; A34F
    .word PressedOther          ; A351
    .word PressedOther          ; A353
PressedOther:
    RTS                         ; A355
PressedLeft:
    LDA EVTXPosiL,X             ; A356
    CMP $0586                   ; A359
    BCC PressedOther            ; A35C
    LDA #$F0                    ; A35E
    STA $0950,X                 ; A360
    LDA #$FF                    ; A363
    STA $0960,X                 ; A365
    RTS                         ; A368
PressedRight:
    LDA EVTXPosiL,X             ; A369
    CMP $0587                   ; A36C
    BCS PressedOther            ; A36F
    LDA #$10                    ; A371
    STA $0950,X                 ; A373
    LDA #$00                    ; A376
    STA $0960,X                 ; A378
    RTS                         ; A37B
PressedUp:
    LDA EVTYPosiL,X             ; A37C
    CMP $0588                   ; A37F
    BCC PressedOther            ; A382
    LDA #$F0                    ; A384
    STA $0920,X                 ; A386
    LDA #$FF                    ; A389
    STA $0930,X                 ; A38B
    RTS                         ; A38E
PressedDown:
    LDA EVTYPosiL,X             ; A38F
    CMP $0589                   ; A392
    BCS PressedOther            ; A395
    LDA #$10                    ; A397
    STA $0920,X                 ; A399
    LDA #$00                    ; A39C
    STA $0930,X                 ; A39E
    RTS                         ; A3A1
RunPlacingSub:
; handler of the submarines being placed (types 1-4): StopObjectX/Y, StepObjectByDpad, B turns it, A places it
    JSR StopObjectX             ; A3A2
    JSR StopObjectY             ; A3A5
    JSR StepObjectByDpad        ; A3A8
    JSR CheckTurnSub            ; A3AB
    JSR CheckPlaceSub           ; A3AE
    RTS                         ; A3B1
CheckPlaceSub:
; on A: cursor X/Y to $058E/$058F, CheckSubOnBoard, CheckSubOverlaps; if free, ClearObject, DrawPlacedSub, RecordSubPlacement, SpawnCursor
    LDA PadPressed              ; A3B2
    AND #$80                    ; A3B4
    BEQ B1FD_A406               ; A3B6
    LDA EVTXPosiL,X             ; A3B8
    STA $058E                   ; A3BB
    LDA EVTYPosiL,X             ; A3BE
    STA $058F                   ; A3C1
    JSR CheckSubOnBoard         ; A3C4
    LDA $0590                   ; A3C7
    CMP #$01                    ; A3CA
    BNE B1FD_A407               ; A3CC
    JSR GetSubBoardCell         ; A3CE
    JSR CheckSubOverlaps        ; A3D1
    LDA $0590                   ; A3D4
    CMP #$02                    ; A3D7
    BNE B1FD_A407               ; A3D9
    JSR ClearObject             ; A3DB
    LDA #$00                    ; A3DE
    STA $0590                   ; A3E0
    JSR DrawPlacedSub           ; A3E3
    JSR RecordSubPlacement      ; A3E6
    LDA #$68                    ; A3E9
    STA $0C06                   ; A3EB
    LDA #$00                    ; A3EE
    STA $0C07                   ; A3F0
    LDA #$D0                    ; A3F3
    STA $0C08                   ; A3F5
    LDA #$00                    ; A3F8
    STA $0C09                   ; A3FA
    LDA #$00                    ; A3FD
    STA $0C0B                   ; A3FF
    JSR SpawnCursor             ; A402
    RTS                         ; A405
B1FD_A406:
    RTS                         ; A406
B1FD_A407:
    LDA #$00                    ; A407
    STA $0590                   ; A409
    RTS                         ; A40C
CheckTurnSub:
; on B: EVTAction = $058C (orientation) and request an animation change (EVTConvert bit 7)
    LDA PadPressed              ; A40D
    AND #$40                    ; A40F
    BEQ B1FD_A424               ; A411
    LDA $058C                   ; A413
    STA EVTAction,X             ; A416
    LDA EVTConvert,X            ; A419
    AND #$8F                    ; A41C
    ORA #$80                    ; A41E
    STA EVTConvert,X            ; A420
    RTS                         ; A423
B1FD_A424:
    RTS                         ; A424
SetMoveLimitsAcrossA:
; movement limits $0586-$0589 (narrow in X, wide in Y), used by a handler that sets $058C = 1
    LDA #$3A                    ; A425
    STA $0586                   ; A427
    LDA #$58                    ; A42A
    STA $0587                   ; A42C
    LDA #$56                    ; A42F
    STA $0588                   ; A431
    LDA #$A8                    ; A434
    STA $0589                   ; A436
    RTS                         ; A439
SetMoveLimitsUprightA:
; movement limits $0586-$0589 (wide in X, narrow in Y), used by a handler that sets $058C = 0
    LDA #$1A                    ; A43A
    STA $0586                   ; A43C
    LDA #$68                    ; A43F
    STA $0587                   ; A441
    LDA #$76                    ; A444
    STA $0588                   ; A446
    LDA #$98                    ; A449
    STA $0589                   ; A44B
    RTS                         ; A44E
SetMoveLimitsAcrossB:
; movement limits $0586-$0589 used by two submarine types with $058C = 1
    LDA #$2A                    ; A44F
    STA $0586                   ; A451
    LDA #$58                    ; A454
    STA $0587                   ; A456
    LDA #$56                    ; A459
    STA $0588                   ; A45B
    LDA #$A8                    ; A45E
    STA $0589                   ; A460
    RTS                         ; A463
SetMoveLimitsUprightB:
; movement limits $0586-$0589 used by two submarine types with $058C = 0
    LDA #$1A                    ; A464
    STA $0586                   ; A466
    LDA #$68                    ; A469
    STA $0587                   ; A46B
    LDA #$66                    ; A46E
    STA $0588                   ; A470
    LDA #$98                    ; A473
    STA $0589                   ; A475
    RTS                         ; A478
    .byte $A9,$2A,$8D,$86,$05,$A9,$68,$8D,$87,$05,$A9,$56,$8D,$88,$05,$A9
    .byte $A8,$8D,$89,$05,$60,$A9,$1A,$8D,$86,$05,$A9,$68,$8D,$87,$05,$A9
    .byte $66,$8D,$88,$05,$A9,$A8,$8D,$89,$05,$60
CheckSubOnBoard:
; $0590 = 1 if the position $058E/$058F is inside the box for submarine $0585 and orientation $058C (tables $A4E6-$A4F7)
    LDA $0585                   ; A4A3
    ASL A                       ; A4A6
    STA $058D                   ; A4A7
    LDA $058C                   ; A4AA
    CMP #$00                    ; A4AD
    BNE B1FD_A4BA               ; A4AF
    LDA $058D                   ; A4B1
    CLC                         ; A4B4
    ADC #$01                    ; A4B5
    STA $058D                   ; A4B7
B1FD_A4BA:
    LDA $058D                   ; A4BA
    ASL A                       ; A4BD
    TAY                         ; A4BE
    LDA B1FD_A4E6,Y             ; A4BF
    CMP $058F                   ; A4C2
    BCS B1FD_A4E5               ; A4C5
    LDA B1FD_A4E7,Y             ; A4C7
    CMP $058E                   ; A4CA
    BCS B1FD_A4E5               ; A4CD
    LDA B1FD_A4F6,Y             ; A4CF
    CMP $058F                   ; A4D2
    BCC B1FD_A4E5               ; A4D5
    LDA B1FD_A4F7,Y             ; A4D7
    CMP $058E                   ; A4DA
    BCC B1FD_A4E5               ; A4DD
    LDA #$01                    ; A4DF
    STA $0590                   ; A4E1
    RTS                         ; A4E4
B1FD_A4E5:
    RTS                         ; A4E5
B1FD_A4E6:
    .byte $0C
B1FD_A4E7:
    .byte $25,$5C,$05,$0C,$15,$4C,$05,$0C,$15,$4C,$05,$0C,$15,$4C,$05
B1FD_A4F6:
    .byte $AC
B1FD_A4F7:
    .byte $65,$9C,$75,$AC,$65,$9C,$75,$AC,$65,$9C,$75,$AC,$75,$AC,$75
DrawPlacedSub:
; turn the cursor position into a board row/column ($05A6/$0597) and draw the submarine into the background with QueueScreenBlockX2
    LDA $0585                   ; A506
    STA $058D                   ; A509
    LDA $058C                   ; A50C
    CMP #$00                    ; A50F
    BNE B1FD_A51C               ; A511
    LDA $058D                   ; A513
    CLC                         ; A516
    ADC #$04                    ; A517
    STA $058D                   ; A519
B1FD_A51C:
    LDA $058D                   ; A51C
    ASL A                       ; A51F
    TAY                         ; A520
    LDA B1FD_A5BF,Y             ; A521
    STA $0592                   ; A524
    LDA $058F                   ; A527
    SEC                         ; A52A
    SBC $0592                   ; A52B
    STA $058F                   ; A52E
    STA $05A6                   ; A531
    LDA #$00                    ; A534
    STA $0594                   ; A536
B1FD_A539:
    LDA $0594                   ; A539
    ASL A                       ; A53C
    TAY                         ; A53D
    LDA B1FD_A5D0,Y             ; A53E
    STA $0592                   ; A541
    LDA $058F                   ; A544
    CMP $0592                   ; A547
    BCC B1FD_A55A               ; A54A
    LDA $0594                   ; A54C
    CLC                         ; A54F
    ADC #$01                    ; A550
    STA $0594                   ; A552
    CMP #$05                    ; A555
    BNE B1FD_A539               ; A557
    RTS                         ; A559
B1FD_A55A:
    LDA $0594                   ; A55A
    ASL A                       ; A55D
    TAY                         ; A55E
    LDA B1FD_A5D9,Y             ; A55F
    CMP $058F                   ; A562
    BNE B1FD_A56C               ; A565
    LDA #$80                    ; A567
    STA $0593                   ; A569
B1FD_A56C:
    LDA $0594                   ; A56C
    ASL A                       ; A56F
    TAY                         ; A570
    LDA B1FD_A5CF,Y             ; A571
    STA $03                     ; A574
    JSR DrawPlacedSubAtColumn   ; A576
    RTS                         ; A579
DrawPlacedSubAtColumn:
; second half of DrawPlacedSub: column from $058E, block size and source from tables by $058D, QueueScreenBlockX2
    LDA $058D                   ; A57A
    ASL A                       ; A57D
    TAY                         ; A57E
    LDA B1FD_A5C0,Y             ; A57F
    STA $0591                   ; A582
    LDA $058E                   ; A585
    SEC                         ; A588
    SBC $0591                   ; A589
    STA $0591                   ; A58C
    STA $0597                   ; A58F
    LDA $0597                   ; A592
    LSR A                       ; A595
    LSR A                       ; A596
    CLC                         ; A597
    ADC $0593                   ; A598
    STA $02                     ; A59B
    LDA #$00                    ; A59D
    STA $0593                   ; A59F
    LDA $058D                   ; A5A2
    ASL A                       ; A5A5
    TAY                         ; A5A6
    LDA B1FD_A5E3,Y             ; A5A7
    STA $06                     ; A5AA
    LDA B1FD_A5E4,Y             ; A5AC
    STA $07                     ; A5AF
    LDA B1FD_A5F3,Y             ; A5B1
    STA $04                     ; A5B4
    LDA B1FD_A5F4,Y             ; A5B6
    STA $05                     ; A5B9
    JSR QueueScreenBlockX2      ; A5BB
    RTS                         ; A5BE
B1FD_A5BF:
    .byte $08
B1FD_A5C0:
    .byte $28,$08,$18,$08,$18,$08,$18,$28,$08,$18,$08,$18,$08,$18,$08
B1FD_A5CF:
    .byte $02
B1FD_A5D0:
    .byte $60,$03,$80,$04,$A0,$05,$C0,$06,$E0
B1FD_A5D9:
    .byte $50,$00,$70,$00,$90,$00,$B0,$00,$D0,$00
B1FD_A5E3:
    .byte $08
B1FD_A5E4:
    .byte $02,$06,$02,$06,$02,$04,$02,$02,$08,$02,$06,$02,$06,$02,$04
B1FD_A5F3:
    .byte $90
B1FD_A5F4:
    .byte $09,$A0,$08,$A0,$08,$90,$08,$80,$09,$AC,$08,$AC,$08,$80,$08
RecordSubPlacement:
; JumpTableA on submarine $0585: mark it placed ($05AB+n = 1), store its row/column and orientation code (2 or 3) in $05A2+n
    LDA $0585                   ; A603
    AND #$03                    ; A606
    JSR JumpTableA              ; A608
    .word RecordPlacementSub0   ; A60B
    .word RecordPlacementSub1   ; A60D
    .word RecordPlacementSub2   ; A60F
; data region $3FA611-$3FA612 (table): jump table of 4 words after JSR JumpTableA at $A608 (bank 1FD), entries 3 not taken in recorded play; their targets $A67F decoded as code
    .word RecordPlacementSub3   ; A611
RecordPlacementSub0:
; RecordSubPlacement for submarine 0: $05AB = 1, row/column $05A6/$0597 into $0599/$059E, $05A2 = 2 (orientation $058C = 1) or 3
    LDA #$01                    ; A613
    STA $05AB                   ; A615
    LDA $05A6                   ; A618
    STA $0599                   ; A61B
    LDA $0597                   ; A61E
    STA $059E                   ; A621
    LDA $058C                   ; A624
    CMP #$01                    ; A627
    BEQ B1FD_A631               ; A629
    LDA #$03                    ; A62B
    STA $05A2                   ; A62D
    RTS                         ; A630
B1FD_A631:
    LDA #$02                    ; A631
    STA $05A2                   ; A633
    RTS                         ; A636
RecordPlacementSub1:
; submarine 1: $05AC, $059A/$059F, $05A3
    LDA #$01                    ; A637
    STA $05AC                   ; A639
    LDA $05A6                   ; A63C
    STA $059A                   ; A63F
    LDA $0597                   ; A642
    STA $059F                   ; A645
    LDA $058C                   ; A648
    CMP #$01                    ; A64B
    BEQ B1FD_A655               ; A64D
    LDA #$03                    ; A64F
    STA $05A3                   ; A651
    RTS                         ; A654
B1FD_A655:
    LDA #$02                    ; A655
    STA $05A3                   ; A657
    RTS                         ; A65A
RecordPlacementSub2:
; submarine 2: $05AD, $059B/$05A0, $05A4
    LDA #$01                    ; A65B
    STA $05AD                   ; A65D
    LDA $05A6                   ; A660
    STA $059B                   ; A663
    LDA $0597                   ; A666
    STA $05A0                   ; A669
    LDA $058C                   ; A66C
    CMP #$01                    ; A66F
    BEQ B1FD_A679               ; A671
    LDA #$03                    ; A673
    STA $05A4                   ; A675
    RTS                         ; A678
B1FD_A679:
    LDA #$02                    ; A679
    STA $05A4                   ; A67B
    RTS                         ; A67E
RecordPlacementSub3:
; submarine 3: $05AE, $059C/$05A1, $05A5
    LDA #$01                    ; A67F
    STA $05AE                   ; A681
    LDA $05A6                   ; A684
    STA $059C                   ; A687
    LDA $0597                   ; A68A
    STA $05A1                   ; A68D
    LDA $058C                   ; A690
    CMP #$01                    ; A693
    BEQ B1FD_A69D               ; A695
    LDA #$03                    ; A697
    STA $05A5                   ; A699
    RTS                         ; A69C
B1FD_A69D:
    LDA #$02                    ; A69D
    STA $05A5                   ; A69F
    RTS                         ; A6A2
GetSubBoardCell:
; board row $05A6 and column $0597 of the cursor for submarine $0585 / orientation $058C
    LDA $0585                   ; A6A3
    STA $058D                   ; A6A6
    LDA $058C                   ; A6A9
    CMP #$00                    ; A6AC
    BNE B1FD_A6B9               ; A6AE
    LDA $058D                   ; A6B0
    CLC                         ; A6B3
    ADC #$04                    ; A6B4
    STA $058D                   ; A6B6
B1FD_A6B9:
    LDA $058D                   ; A6B9
    ASL A                       ; A6BC
    TAY                         ; A6BD
    LDA B1FD_A6DF,Y             ; A6BE
    STA $0592                   ; A6C1
    LDA $058F                   ; A6C4
    SEC                         ; A6C7
    SBC $0592                   ; A6C8
    STA $05A6                   ; A6CB
    LDA B1FD_A6E0,Y             ; A6CE
    STA $0591                   ; A6D1
    LDA $058E                   ; A6D4
    SEC                         ; A6D7
    SBC $0591                   ; A6D8
    STA $0597                   ; A6DB
    RTS                         ; A6DE
B1FD_A6DF:
    .byte $08
B1FD_A6E0:
    .byte $28,$08,$18,$08,$18,$08,$18,$28,$08,$18,$08,$18,$08,$18,$08
CheckSubOverlaps:
; for each placed submarine ($05A2+n >= 2) test it against the new one (CheckSubOverlap); $0590 = 2 when none overlaps
    LDA #$00                    ; A6EF
    STA $05AF                   ; A6F1
ContinueSubOverlapCheck:
; loop head of CheckSubOverlaps: from placed submarine $05AF on, CheckSubOverlap for each with $05A2+n >= 2; none left: $0590 = 2 (re-entered by CheckSubOverlap)
    LDY $05AF                   ; A6F4
    LDA $05A2,Y                 ; A6F7
    CMP #$02                    ; A6FA
    BCS B1FD_A719               ; A6FC
    LDA $05AF                   ; A6FE
    CLC                         ; A701
    ADC #$01                    ; A702
    STA $05AF                   ; A704
    LDA $05AF                   ; A707
    CMP #$04                    ; A70A
    BCC ContinueSubOverlapCheck ; A70C
    LDA #$00                    ; A70E
    STA $05AF                   ; A710
    LDA #$02                    ; A713
    STA $0590                   ; A715
    RTS                         ; A718
B1FD_A719:
    JSR CheckSubOverlap         ; A719
    RTS                         ; A71C
CheckSubOverlap:
; one placed submarine $05AF against the new one: CheckSubCells
    LDA $0585                   ; A71D
    ASL A                       ; A720
    TAY                         ; A721
    LDA B1FD_A770,Y             ; A722
    STA $00                     ; A725
    LDA B1FD_A771,Y             ; A727
    STA $01                     ; A72A
    LDY $05AF                   ; A72C
    LDA ($00),Y                 ; A72F
    STA $05AA                   ; A731
    LDY $05AF                   ; A734
    LDA $05A2,Y                 ; A737
    STA $0579                   ; A73A
    JSR CheckSubCells           ; A73D
    LDA $0580                   ; A740
    CMP #$01                    ; A743
    BEQ B1FD_A748               ; A745
    RTS                         ; A747
B1FD_A748:
    LDA #$00                    ; A748
    STA $0580                   ; A74A
    LDA $05AF                   ; A74D
    CLC                         ; A750
    ADC #$01                    ; A751
    STA $05AF                   ; A753
    LDA $05AF                   ; A756
    CMP #$04                    ; A759
    BCS B1FD_A761               ; A75B
    JSR ContinueSubOverlapCheck ; A75D
    RTS                         ; A760
B1FD_A761:
    LDA #$00                    ; A761
    STA $05AF                   ; A763
    LDA #$02                    ; A766
    STA $0590                   ; A768
    RTS                         ; A76B
    .byte $00,$01,$02,$03
B1FD_A770:
    .byte $78
B1FD_A771:
    .byte $A7,$7C,$A7,$80,$A7,$84,$A7,$00,$00,$08,$10,$18,$00,$20,$28,$30
    .byte $38,$00,$40,$48,$50,$58,$00
CheckSubCellOverlap:
; loop over the cells ($058D up to $057E) comparing row/column ranges; $0580 += 1 when no cell overlaps
    LDA $058D                   ; A788
    ASL A                       ; A78B
    TAY                         ; A78C
    LDA B1FD_A807,Y             ; A78D
    STA $0592                   ; A790
    LDA $05A6                   ; A793
    CLC                         ; A796
    ADC $0592                   ; A797
    STA $0592                   ; A79A
    LDA $0592                   ; A79D
    CMP $0598                   ; A7A0
    BCC B1FD_A7E7               ; A7A3
    LDA $058D                   ; A7A5
    ASL A                       ; A7A8
    TAY                         ; A7A9
    LDA B1FD_A806,Y             ; A7AA
    STA $0591                   ; A7AD
    LDA $0597                   ; A7B0
    CLC                         ; A7B3
    ADC $0591                   ; A7B4
    STA $0591                   ; A7B7
    LDA $0591                   ; A7BA
    CMP $059D                   ; A7BD
    BCC B1FD_A7E7               ; A7C0
    LDA $059D                   ; A7C2
    CLC                         ; A7C5
    ADC $05A8                   ; A7C6
    STA $057D                   ; A7C9
    LDA $0598                   ; A7CC
    CLC                         ; A7CF
    ADC $05A9                   ; A7D0
    STA $057A                   ; A7D3
    LDA $0592                   ; A7D6
    CMP $057A                   ; A7D9
    BCS B1FD_A7E7               ; A7DC
    LDA $0591                   ; A7DE
    CMP $057D                   ; A7E1
    BCS B1FD_A7E7               ; A7E4
    RTS                         ; A7E6
B1FD_A7E7:
    LDA $058D                   ; A7E7
    CLC                         ; A7EA
    ADC #$01                    ; A7EB
    STA $058D                   ; A7ED
    LDA $058D                   ; A7F0
    CMP $057E                   ; A7F3
    BCC B1FD_A802               ; A7F6
    LDA $0580                   ; A7F8
    CLC                         ; A7FB
    ADC #$01                    ; A7FC
    STA $0580                   ; A7FE
    RTS                         ; A801
B1FD_A802:
    JMP CheckSubCellOverlap     ; A802
    .byte $60
B1FD_A806:
    .byte $00
B1FD_A807:
    .byte $00,$10,$00,$20,$00,$30,$00,$00,$00,$00,$10,$00,$20,$00,$30
CheckSubCells:
; set up the row/column and cell range of placed submarine $05AA, then CheckSubCellRange
    LDY $05AA                   ; A816
    LDA B1FD_A897,Y             ; A819
    TAY                         ; A81C
    LDA $0598,Y                 ; A81D
    STA $0598                   ; A820
    LDY $05AA                   ; A823
    LDA B1FD_A898,Y             ; A826
    TAY                         ; A829
    LDA $059D,Y                 ; A82A
    STA $059D                   ; A82D
    LDA $058C                   ; A830
    CMP #$00                    ; A833
    BNE B1FD_A849               ; A835
    LDA #$04                    ; A837
    STA $058D                   ; A839
    LDY $05AA                   ; A83C
    LDA B1FD_A899,Y             ; A83F
    STA $057E                   ; A842
    JSR CheckSubCellRange       ; A845
    RTS                         ; A848
B1FD_A849:
    LDA #$00                    ; A849
    STA $058D                   ; A84B
    LDY $05AA                   ; A84E
    LDA B1FD_A89A,Y             ; A851
    STA $057E                   ; A854
    JSR CheckSubCellRange       ; A857
    RTS                         ; A85A
CheckSubCellRange:
; picks the size offsets ($05A8/$05A9) by orientation $0579 and runs CheckSubCellOverlap
    LDA $0579                   ; A85B
    CMP #$02                    ; A85E
    BEQ B1FD_A86A               ; A860
    LDA $0579                   ; A862
    CMP #$03                    ; A865
    BEQ B1FD_A881               ; A867
    RTS                         ; A869
B1FD_A86A:
    LDA $05AA                   ; A86A
    TAY                         ; A86D
    LDA B1FD_A89B,Y             ; A86E
    STA $05A8                   ; A871
    LDY $05AA                   ; A874
    LDA B1FD_A89C,Y             ; A877
    STA $05A9                   ; A87A
    JSR CheckSubCellOverlap     ; A87D
    RTS                         ; A880
B1FD_A881:
    LDY $05AA                   ; A881
    LDA B1FD_A89D,Y             ; A884
    STA $05A8                   ; A887
    LDY $05AA                   ; A88A
    LDA B1FD_A89E,Y             ; A88D
    STA $05A9                   ; A890
    JSR CheckSubCellOverlap     ; A893
    RTS                         ; A896
B1FD_A897:
    .byte $02
B1FD_A898:
    .byte $02
B1FD_A899:
    .byte $08
B1FD_A89A:
    .byte $04
B1FD_A89B:
    .byte $30
B1FD_A89C:
    .byte $10
B1FD_A89D:
    .byte $10
B1FD_A89E:
    .byte $30,$03,$03,$08,$04,$30,$10,$10,$30,$04,$04,$08,$04,$20,$10,$10
    .byte $20,$01,$01,$07,$03,$40,$10,$10,$40,$03,$03,$07,$03,$30,$10,$10
    .byte $30,$04,$04,$07,$03,$20,$10,$10,$20,$01,$01,$07,$03,$40,$10,$10
    .byte $40,$02,$02,$07,$03,$30,$10,$10,$30,$04,$04,$07,$03,$20,$10,$10
    .byte $20,$01,$01,$06,$02,$40,$10,$10,$40,$02,$02,$06,$02,$30,$10,$10
    .byte $30,$03,$03,$06,$02,$30,$10,$10,$30
CheckAllSubsPlaced:
; on A, when all four $05A2-$05A5 >= 2: sound $15 and start the next phase
    LDA PadPressed              ; A8F7
    AND #$80                    ; A8F9
    BEQ B1FD_A954               ; A8FB
    LDA $05A2                   ; A8FD
    CMP #$02                    ; A900
    BCC B1FD_A954               ; A902
    LDA $05A3                   ; A904
    CMP #$02                    ; A907
    BCC B1FD_A954               ; A909
    LDA $05A4                   ; A90B
    CMP #$02                    ; A90E
    BCC B1FD_A954               ; A910
    LDA $05A5                   ; A912
    CMP #$02                    ; A915
    BCC B1FD_A954               ; A917
    LDA #$15                    ; A919
    STA $0CDF                   ; A91B
    LDA #$00                    ; A91E
    STA $058B                   ; A920
    LDA #$01                    ; A923
    STA $05B0                   ; A925
    JSR DrawFiveRowBlocks       ; A928
    JSR PlaceComSubsRandomly    ; A92B
    JSR MarkPlacedSubsOnBoard   ; A92E
    JSR MarkRandomComCells      ; A931
    JSR ClearObject             ; A934
    LDA #$68                    ; A937
    STA $0C06                   ; A939
    LDA #$00                    ; A93C
    STA $0C07                   ; A93E
    LDA #$D0                    ; A941
    STA $0C08                   ; A943
    LDA #$00                    ; A946
    STA $0C09                   ; A948
    LDA #$00                    ; A94B
    STA $0C0B                   ; A94D
    JSR SpawnCursor             ; A950
    RTS                         ; A953
B1FD_A954:
    RTS                         ; A954
DrawFiveRowBlocks:
; after all submarines are placed: five 10 x 2 blocks from screen offset $0AE2 at PPU $0264, $02E4, $0364, $03E4, $0464, one per frame
    LDA #$00                    ; A955
    STA $058B                   ; A957
B1FD_A95A:
    LDA #$0A                    ; A95A
    STA $05                     ; A95C
    LDA #$E2                    ; A95E
    STA $04                     ; A960
    LDA #$0A                    ; A962
    STA $06                     ; A964
    LDA #$02                    ; A966
    STA $07                     ; A968
    LDA $058B                   ; A96A
    ASL A                       ; A96D
    TAY                         ; A96E
    LDA B1FD_A997,Y             ; A96F
    STA $02                     ; A972
    LDA B1FD_A998,Y             ; A974
    STA $03                     ; A977
    JSR QueueScreenBlockX2      ; A979
    LDA NMIFlag                 ; A97C
    AND #$7F                    ; A97E
    STA NMIFlag                 ; A980
    JSR WaitNMI                 ; A982
    LDA $058B                   ; A985
    CLC                         ; A988
    ADC #$01                    ; A989
    STA $058B                   ; A98B
    LDA $058B                   ; A98E
    CMP #$05                    ; A991
    BCC B1FD_A95A               ; A993
    RTS                         ; A995
    .byte $60
B1FD_A997:
    .byte $64
B1FD_A998:
    .byte $02,$E4,$02,$64,$03,$E4,$03,$64,$04,$BD,$40,$08,$38,$E9,$08,$8D
    .byte $92,$05,$AD,$92,$05,$4A,$4A,$4A,$4A,$4A,$85,$03,$AD,$92,$05,$4A
    .byte $29,$0F,$0A,$0A,$0A,$0A,$8D,$92,$05,$BD,$70,$08,$38,$E9,$08,$8D
    .byte $91,$05,$AD,$91,$05,$4A,$4A,$8D,$91,$05,$AD,$91,$05,$18,$6D,$92
    .byte $05,$85,$02,$A9,$02,$85,$06,$A9,$02,$85,$07,$20,$20,$C4,$60,$20
    .byte $13,$EA,$20,$28,$E0,$A5,$40,$29,$3F,$8D,$A7,$05,$AD,$A7,$05,$C9
    .byte $31,$B0,$EC,$AD,$A7,$05,$0A,$A8,$B9,$2E,$B8,$8D,$A8,$05,$B9,$2D
    .byte $B8,$8D,$A9,$05,$AC,$A7,$05,$B9,$08,$06,$C9,$00,$F0,$31,$B9,$08
    .byte $06,$C9,$01,$F0,$19,$B9,$08,$06,$C9,$02,$F0,$12,$B9,$08,$06,$C9
    .byte $03,$F0,$0B,$B9,$08,$06,$C9,$04,$F0,$04,$4C,$E7,$A9,$60,$A9,$00
    .byte $8D,$C7,$05,$A9,$04,$8D,$B1,$05,$20,$13,$EA,$20,$24,$AD,$60,$AD
    .byte $C7,$05,$18,$69,$01,$8D,$C7,$05,$AD,$C7,$05,$CD,$CF,$05,$B0,$8F
    .byte $AC,$A7,$05,$A9,$05,$99,$08,$06,$A9,$02,$8D,$B1,$05,$A9,$00,$8D
    .byte $C3,$05,$20,$13,$EA,$20,$24,$AD,$60
MarkPlacedSubsOnBoard:
; for submarines 0-3: finds the board cell of row/column $0599+n/$059E+n (cell table $B82D) and writes the submarine number 1-4 into its cells at $0608 (length and step by orientation $05A2+n)
; data region $3FAA71-$3FAB32 (code): bank 1FD $AA71-$AB33: reached from the not-taken side of BCC $A917
    LDA #$00                    ; AA71
    STA $05AF                   ; AA73
B1FD_AA76:
    LDA #$00                    ; AA76
    STA $058D                   ; AA78
    STA $057D                   ; AA7B
    LDY $05AF                   ; AA7E
    LDA B1FD_AB48,Y             ; AA81
    STA $0579                   ; AA84
    LDY $05AF                   ; AA87
    LDA B1FD_AB48,Y             ; AA8A
    TAY                         ; AA8D
    LDA $0598,Y                 ; AA8E
    STA $0598                   ; AA91
    LDY $05AF                   ; AA94
    LDA B1FD_AB48,Y             ; AA97
    TAY                         ; AA9A
    LDA $059D,Y                 ; AA9B
    STA $059D                   ; AA9E
B1FD_AAA1:
    LDA $058D                   ; AAA1
    ASL A                       ; AAA4
    TAY                         ; AAA5
    LDA B1FD_B82E,Y             ; AAA6
    CMP $059D                   ; AAA9
    BNE B1FD_AB1F               ; AAAC
    LDA B1FD_B82D,Y             ; AAAE
    CMP $0598                   ; AAB1
    BNE B1FD_AB1F               ; AAB4
    LDA $05AF                   ; AAB6
    ASL A                       ; AAB9
    TAY                         ; AABA
    LDA B1FD_AB41,Y             ; AABB
    STA $057A                   ; AABE
    LDY $05AF                   ; AAC1
    LDA $05A2,Y                 ; AAC4
    CMP #$02                    ; AAC7
    BEQ B1FD_AADF               ; AAC9
    LDA $05AF                   ; AACB
    ASL A                       ; AACE
    TAY                         ; AACF
    LDA B1FD_AB40,Y             ; AAD0
    STA $057A                   ; AAD3
    LDA $057D                   ; AAD6
    CLC                         ; AAD9
    ADC #$04                    ; AADA
    STA $057D                   ; AADC
B1FD_AADF:
    LDY $057D                   ; AADF
    LDA B1FD_AB38,Y             ; AAE2
    CLC                         ; AAE5
    ADC $058D                   ; AAE6
    STA $058D                   ; AAE9
    LDY $058D                   ; AAEC
    LDA $0579                   ; AAEF
    STA $0608,Y                 ; AAF2
    LDA $057D                   ; AAF5
    CLC                         ; AAF8
    ADC #$01                    ; AAF9
    STA $057D                   ; AAFB
    LDA $057D                   ; AAFE
    CMP $057A                   ; AB01
    BNE B1FD_AADF               ; AB04
    LDA $05AF                   ; AB06
    CLC                         ; AB09
    ADC #$01                    ; AB0A
    STA $05AF                   ; AB0C
    LDA $05AF                   ; AB0F
    CMP #$04                    ; AB12
    BCC B1FD_AB34               ; AB14
    LDA #$00                    ; AB16
    STA $05AF                   ; AB18
    STA $058D                   ; AB1B
    RTS                         ; AB1E
B1FD_AB1F:
    LDA $058D                   ; AB1F
    CLC                         ; AB22
    ADC #$01                    ; AB23
    STA $058D                   ; AB25
    LDA $058D                   ; AB28
    CMP #$32                    ; AB2B
    BNE B1FD_AB30               ; AB2D
    RTS                         ; AB2F
B1FD_AB30:
    JMP B1FD_AAA1               ; AB30
    .byte $60
B1FD_AB34:
; data region $3FAB34-$3FAB36 (code): bank 1FD $AB34-$AB37: reached from the not-taken side of BCC $A917
    JMP B1FD_AA76               ; AB34
    .byte $60
B1FD_AB38:
    .byte $00,$01,$01,$01,$00,$07,$07,$07
B1FD_AB40:
    .byte $08
B1FD_AB41:
    .byte $04,$07,$03,$07,$03,$06,$02
B1FD_AB48:
    .byte $01,$02,$03,$04,$AC,$A7,$05,$B9,$08,$06,$29,$07,$20,$49,$E1,$63
    .byte $AB,$64,$AB,$97,$AB,$C6,$AB,$F5,$AB,$63,$AB,$60,$A9,$00,$8D,$8D
    .byte $05,$A9,$04,$8D,$7A,$05,$AD,$9E,$05,$8D,$7D,$05,$AD,$99,$05,$8D
    .byte $7E,$05,$20,$28,$AC,$20,$1F,$BC,$A9,$00,$8D,$79,$05,$AD,$C9,$05
    .byte $18,$69,$01,$8D,$C9,$05,$C9,$04,$F0,$01,$60,$20,$2A,$BE,$60,$A9
    .byte $01,$8D,$8D,$05,$A9,$03,$8D,$7A,$05,$AD,$9F,$05,$8D,$7D,$05,$AD
    .byte $9A,$05,$8D,$7E,$05,$20,$28,$AC,$20,$1F,$BC,$A9,$01,$8D,$79,$05
    .byte $AD,$CA,$05,$18,$69,$01,$8D,$CA,$05,$C9,$03,$F0,$CE,$60,$A9,$02
    .byte $8D,$8D,$05,$A9,$03,$8D,$7A,$05,$AD,$A0,$05,$8D,$7D,$05,$AD,$9B
    .byte $05,$8D,$7E,$05,$20,$28,$AC,$20,$1F,$BC,$A9,$02,$8D,$79,$05,$AD
    .byte $CB,$05,$18,$69,$01,$8D,$CB,$05,$C9,$03,$F0,$9F,$60,$A9,$03,$8D
    .byte $8D,$05,$A9,$02,$8D,$7A,$05,$AD,$A1,$05,$8D,$7D,$05,$AD,$9C,$05
    .byte $8D,$7E,$05,$20,$28,$AC,$20,$1F,$BC,$A9,$03,$8D,$79,$05,$AD,$CC
    .byte $05,$18,$69,$01,$8D,$CC,$05,$C9,$02,$F0,$01,$60,$20,$2A,$BE,$60
    .byte $A9,$00,$8D,$8B,$05,$AC,$A7,$05,$A9,$05,$99,$08,$06,$AC,$8D,$05
    .byte $B9,$A2,$05,$C9,$02,$F0,$0E,$AD,$7A,$05,$18,$69,$04,$8D,$7A,$05
    .byte $A9,$04,$8D,$8B,$05,$AD,$8B,$05,$0A,$A8,$B9,$D5,$AC,$18,$6D,$7D
    .byte $05,$8D,$7D,$05,$CD,$A8,$05,$D0,$13,$B9,$D4,$AC,$18,$6D,$7E,$05
    .byte $8D,$7E,$05,$CD,$A9,$05,$D0,$04,$20,$83,$AC,$60,$AD,$8B,$05,$18
    .byte $69,$01,$8D,$8B,$05,$CD,$7A,$05,$D0,$CB,$60,$AD,$8D,$05,$0A,$A8
    .byte $B9,$E4,$AC,$85,$00,$B9,$E5,$AC,$85,$01,$AD,$8B,$05,$0A,$A8,$B1
    .byte $00,$85,$05,$C8,$B1,$00,$85,$04,$A9,$02,$85,$06,$A9,$02,$85,$07
    .byte $AD,$7E,$05,$4A,$4A,$4A,$4A,$4A,$85,$03,$AD,$7E,$05,$4A,$29,$0F
    .byte $0A,$0A,$0A,$0A,$8D,$92,$05,$AD,$7D,$05,$4A,$4A,$8D,$91,$05,$AD
    .byte $91,$05,$18,$6D,$92,$05,$85,$02,$20,$20,$C4,$60,$00,$00,$00,$10
    .byte $00,$10,$00,$10,$00,$00,$10,$00,$10,$00,$10,$00,$EC,$AC,$FC,$AC
    .byte $0A,$AD,$18,$AD,$0A,$10,$0A,$14,$0A,$18,$0A,$1C,$09,$84,$0A,$04
    .byte $0A,$84,$0B,$04,$09,$20,$09,$24,$09,$28,$00,$00,$08,$B0,$09,$30
    .byte $09,$B0,$09,$20,$09,$24,$09,$28,$00,$00,$08,$B0,$09,$30,$09,$B0
    .byte $08,$98,$08,$9C,$00,$00,$00,$00,$08,$84,$09,$04,$AD,$A9,$05,$18
    .byte $69,$08,$8D,$81,$05,$AD,$A9,$05,$38,$E9,$18,$8D,$06,$0C,$A9,$00
    .byte $8D,$07,$0C,$AD,$A8,$05,$18,$69,$08,$8D,$08,$0C,$A9,$00,$8D,$09
    .byte $0C,$20,$B0,$B5,$60
; data region $3FAD4D-$3FAD4E (table): bank 1FD: per-type table of type 8 ($A001 table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .byte $4F,$AD
; data region $3FAD4F-$3FAD50 (table): bank 1FD: object state table at $AD4F (reached from type 8): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .byte $51,$AD
; data region $3FAD51-$3FAD52 (table): bank 1FD: object action table at $AD51 (type 8): words indexed by EVTAction * 2 in EVTCVTFun
    .byte $53,$AD
; data region $3FAD53-$3FAD5C (table): bank 1FD: object action record at $AD53 (type 8): run handler word (to $0A20/$0A30), frame delay, frame count 2 (to $0900), then the frame list from +8 read by EVTActFun
    .byte $5D,$AD,$C0,$02,$00,$00,$00,$00,$1D,$1D
; data region $3FAD5D-$3FAD7D (code): bank 1FD $AD5D-$AD7E: run handler $AD5D of object action record $AD53 (type 8, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$58,$9D,$90,$08,$A9,$80,$9D
    .byte $A0,$08,$20,$E8,$ED,$D0,$09,$20,$D1,$EC,$A9,$00,$20,$5E,$E1,$60
    .byte $60
; data region $3FAD7E-$3FAD7F (table): bank 1FD: per-type table of type 9 ($A001 table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .byte $80,$AD
; data region $3FAD80-$3FAD81 (table): bank 1FD: object state table at $AD80 (reached from type 9): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .byte $82,$AD
; data region $3FAD82-$3FAD87 (table): bank 1FD: object action table at $AD82 (type 9): words indexed by EVTAction * 2 in EVTCVTFun
    .byte $88,$AD,$B0,$AD,$DA,$AD
; data region $3FAD88-$3FAD90 (table): bank 1FD: object action record at $AD88 (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .byte $91,$AD,$C0,$01,$00,$00,$00,$00,$1E
; data region $3FAD91-$3FADAF (code): bank 1FD $AD91-$ADB0: run handler $AD91 of object action record $AD88 (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$6C,$9D,$90,$08,$A9,$80,$9D
    .byte $A0,$08,$20,$E8,$ED,$D0,$07,$20,$D1,$EC,$20,$04,$AE,$60,$60
; data region $3FADB0-$3FADB8 (table): bank 1FD: object action record at $ADB0 (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .byte $B9,$AD,$C0,$01,$00,$00,$00,$00,$1B
; data region $3FADB9-$3FADD9 (code): bank 1FD $ADB9-$ADDA: run handler $ADB9 of object action record $ADB0 (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$58,$9D,$90,$08,$A9,$80,$9D
    .byte $A0,$08,$20,$E8,$ED,$D0,$09,$20,$D1,$EC,$A9,$00,$20,$5E,$E1,$60
    .byte $60
; data region $3FADDA-$3FADE2 (table): bank 1FD: object action record at $ADDA (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .byte $E3,$AD,$C0,$01,$00,$00,$00,$00,$1C
; data region $3FADE3-$3FAE03 (code): bank 1FD $ADE3-$AE04: run handler $ADE3 of object action record $ADDA (type 9, bank 1FD object tables at $A001), called through JMP ($0004) in EVTRunFun
    .byte $BD,$90,$09,$09,$80,$9D,$90,$09,$A9,$6C,$9D,$90,$08,$A9,$80,$9D
    .byte $A0,$08,$20,$E8,$ED,$D0,$09,$20,$D1,$EC,$A9,$00,$20,$5E,$E1,$60
    .byte $60
StartNextLevel:
; $05CD += 1, JumpTableA on it: level settings $05CF/$05CE, SetStateMajor $20
    LDA $05CD                   ; AE04
    CLC                         ; AE07
    ADC #$01                    ; AE08
    STA $05CD                   ; AE0A
    AND #$07                    ; AE0D
    JSR JumpTableA              ; AE0F
; data region $3FAE12-$3FAE1D (table): jump table of 6 words after JSR JumpTableA at $AE0F (bank 1FD), entries 0,2,3,4,5 not taken in recorded play; their targets $AE1E, $AE2F, $AE3F, $AE4F, $AE5F decoded as code
    .word SkipLevelSettings     ; AE12
    .word SetLevel1Settings     ; AE14
    .word SetLevel2Settings     ; AE16
    .word SetLevel3Settings     ; AE18
    .word SetLevel4Settings     ; AE1A
    .word SetLevel5Settings     ; AE1C
SkipLevelSettings:
; StartNextLevel entry for level 0: RTS only (the level is 1 or more after the increment)
    RTS                         ; AE1E
SetLevel1Settings:
; level 1: $05CF = 4, $05CE = 7, state $20
    LDA #$04                    ; AE1F
    STA $05CF                   ; AE21
    LDA #$07                    ; AE24
    STA $05CE                   ; AE26
    LDA #$20                    ; AE29
    JSR SetStateMajor           ; AE2B
    RTS                         ; AE2E
SetLevel2Settings:
; level 2: $05CF = 3, $05CE = 5, state $20
    LDA #$03                    ; AE2F
    STA $05CF                   ; AE31
    LDA #$05                    ; AE34
    STA $05CE                   ; AE36
    LDA #$20                    ; AE39
    JSR SetStateMajor           ; AE3B
    RTS                         ; AE3E
SetLevel3Settings:
; level 3: $05CF = 3, $05CE = 3, state $20
    LDA #$03                    ; AE3F
    STA $05CF                   ; AE41
    LDA #$03                    ; AE44
    STA $05CE                   ; AE46
    LDA #$20                    ; AE49
    JSR SetStateMajor           ; AE4B
    RTS                         ; AE4E
SetLevel4Settings:
; level 4: $05CF = 3, $05CE = 0, state $20
    LDA #$03                    ; AE4F
    STA $05CF                   ; AE51
    LDA #$00                    ; AE54
    STA $05CE                   ; AE56
    LDA #$20                    ; AE59
    JSR SetStateMajor           ; AE5B
    RTS                         ; AE5E
SetLevel5Settings:
; level 5: $05CF = 3, $05CE = 0, state $20
    LDA #$03                    ; AE5F
    STA $05CF                   ; AE61
    LDA #$00                    ; AE64
    STA $05CE                   ; AE66
    LDA #$20                    ; AE69
    JSR SetStateMajor           ; AE6B
    RTS                         ; AE6E
DrawLevelNumber:
; one tile for level $05CD from a table, QueueScreenBlockX2 at $016C
    LDA $05CD                   ; AE6F
    ASL A                       ; AE72
    TAY                         ; AE73
    LDA B1FD_AE93,Y             ; AE74
    STA $05                     ; AE77
    LDA B1FD_AE92,Y             ; AE79
    STA $04                     ; AE7C
    LDA #$01                    ; AE7E
    STA $06                     ; AE80
    LDA #$01                    ; AE82
    STA $07                     ; AE84
    LDA #$01                    ; AE86
    STA $03                     ; AE88
    LDA #$6C                    ; AE8A
    STA $02                     ; AE8C
    JSR QueueScreenBlockX2      ; AE8E
    RTS                         ; AE91
B1FD_AE92:
    .byte $00
B1FD_AE93:
    .byte $00,$08,$08,$0A,$08,$0C,$08,$0E,$08,$10,$08,$12,$08
CountDownDelay:
; 16-bit counter $057A/$057D -= 1; $057E = 0 once it reaches zero, else 1
    LDA $057A                   ; AEA0
    BNE B1FD_AEB0               ; AEA3
    CMP $057D                   ; AEA5
    BNE B1FD_AEB0               ; AEA8
    LDA #$00                    ; AEAA
    STA $057E                   ; AEAC
    RTS                         ; AEAF
B1FD_AEB0:
    LDA $057A                   ; AEB0
    SEC                         ; AEB3
    SBC #$01                    ; AEB4
    STA $057A                   ; AEB6
    LDA $057D                   ; AEB9
    SBC #$00                    ; AEBC
    STA $057D                   ; AEBE
    LDA #$01                    ; AEC1
    STA $057E                   ; AEC3
    RTS                         ; AEC6
RunStateMachine:
; stir RandomNext while Left/Right held, then JumpTableA on StateMajor >> 4 (six major states)
    LDA PadHeld                 ; AEC7
    AND #$03                    ; AEC9
    BEQ B1FD_AED0               ; AECB
    JSR RandomNext              ; AECD
B1FD_AED0:
    LDA StateMajor              ; AED0
    LSR A                       ; AED2
    LSR A                       ; AED3
    LSR A                       ; AED4
    LSR A                       ; AED5
    JSR JumpTableA              ; AED6
    .word StateMajor0           ; AED9
    .word StateMajor1           ; AEDB
    .word StateMajor2           ; AEDD
    .word StateMajor3           ; AEDF
; data region $3FAEE1-$3FAEE4 (table): jump table of 6 words after JSR JumpTableA at $AED6 (bank 1FD), entries 4,5 not taken in recorded play; their targets $B04A, $B083 decoded as code
    .word StateMajor4           ; AEE1
    .word StateMajor5           ; AEE3
StateMajor0:
    LDA #$88                    ; AEE5
    STA PPUCTRL_Shadow          ; AEE7
    LDA PPUMASK_Shadow          ; AEE9
    ORA #$1E                    ; AEEB
    STA PPUMASK_Shadow          ; AEED
    LDA #$48                    ; AEEF
    STA Reg2010_Shadow          ; AEF1
    LDA #$01                    ; AEF3
    STA Reg4106_Shadow          ; AEF5
    JSR ClearAllObjects         ; AEF7
    LDA #$10                    ; AEFA
    JSR SetStateMajor           ; AEFC
    RTS                         ; AEFF
StateMajor1:
    LDA #$00                    ; AF00
    STA $55                     ; AF02
    LDA #$00                    ; AF04
    STA $58                     ; AF06
    STA $59                     ; AF08
    LDA #$00                    ; AF0A
    STA $52                     ; AF0C
    JSR LoadStage               ; AF0E
B1FD_AF11:
    JSR BiosKeyFun              ; AF11
    LDA PadHeld                 ; AF14
    AND #$80                    ; AF16
    BEQ B1FD_AF11               ; AF18
    LDA #$00                    ; AF1A
    STA $05CD                   ; AF1C
    JSR StartNextLevel          ; AF1F
    LDA #$20                    ; AF22
    JSR SetStateMajor           ; AF24
    RTS                         ; AF27
StateMajor2:
    LDA #$68                    ; AF28
    STA $0C06                   ; AF2A
    LDA #$00                    ; AF2D
    STA $0C07                   ; AF2F
    LDA #$D0                    ; AF32
    STA $0C08                   ; AF34
    LDA #$00                    ; AF37
    STA $0C09                   ; AF39
    LDA #$00                    ; AF3C
    STA $0C0B                   ; AF3E
    JSR SpawnCursor             ; AF41
    JSR SpawnType6Object        ; AF44
    LDA #$00                    ; AF47
    STA $55                     ; AF49
    LDA #$00                    ; AF4B
    STA $58                     ; AF4D
    STA $59                     ; AF4F
    LDA #$01                    ; AF51
    STA $52                     ; AF53
    JSR LoadStage               ; AF55
    LDA #$02                    ; AF58
    STA $0CDF                   ; AF5A
    JSR DrawLevelNumber         ; AF5D
    LDA #$00                    ; AF60
    STA $0598                   ; AF62
    STA $0599                   ; AF65
    STA $059A                   ; AF68
    STA $059B                   ; AF6B
    STA $059C                   ; AF6E
    STA $059D                   ; AF71
    STA $059E                   ; AF74
    STA $059F                   ; AF77
    STA $05A0                   ; AF7A
    STA $05A1                   ; AF7D
    STA $05B2                   ; AF80
    STA $05B3                   ; AF83
    STA $05B4                   ; AF86
    STA $05B5                   ; AF89
    STA $05B6                   ; AF8C
    STA $05B7                   ; AF8F
    STA $05B8                   ; AF92
    STA $05B9                   ; AF95
    STA $05BA                   ; AF98
    STA $05BB                   ; AF9B
    STA $05BC                   ; AF9E
    STA $05BD                   ; AFA1
    STA $05D2                   ; AFA4
    LDA #$00                    ; AFA7
    STA $058A                   ; AFA9
    STA $058B                   ; AFAC
    STA $0590                   ; AFAF
    STA $05A2                   ; AFB2
    STA $05A3                   ; AFB5
    STA $05A4                   ; AFB8
    STA $05A5                   ; AFBB
    STA $0579                   ; AFBE
    STA $059D                   ; AFC1
    STA $059E                   ; AFC4
    STA $059F                   ; AFC7
    STA $05A0                   ; AFCA
    STA $057B                   ; AFCD
    STA $057C                   ; AFD0
    STA $0580                   ; AFD3
    STA $05AF                   ; AFD6
    STA $05AB                   ; AFD9
    STA $05AC                   ; AFDC
    STA $05AD                   ; AFDF
    STA $05AE                   ; AFE2
    STA $05B0                   ; AFE5
    STA $05BF                   ; AFE8
    STA $05C0                   ; AFEB
    STA $05C1                   ; AFEE
    STA $05C2                   ; AFF1
    STA $05D4                   ; AFF4
    STA $05C5                   ; AFF7
    STA $05C6                   ; AFFA
    STA $05C7                   ; AFFD
    STA $05C8                   ; B000
    STA $05C9                   ; B003
    STA $05CA                   ; B006
    STA $05CB                   ; B009
    STA $05CC                   ; B00C
B1FD_B00F:
    LDY $05D4                   ; B00F
    LDA #$00                    ; B012
    STA $05D4,Y                 ; B014
    STA $0608,Y                 ; B017
    LDA $05D4                   ; B01A
    CLC                         ; B01D
    ADC #$01                    ; B01E
    STA $05D4                   ; B020
    LDA $05D4                   ; B023
    CMP #$32                    ; B026
    BCC B1FD_B00F               ; B028
    LDA #$00                    ; B02A
    STA $05D4                   ; B02C
B1FD_B02F:
    JSR DrawSubListEntry        ; B02F
    LDA $058B                   ; B032
    CLC                         ; B035
    ADC #$01                    ; B036
    STA $058B                   ; B038
    LDA $058B                   ; B03B
    CMP #$04                    ; B03E
    BNE B1FD_B02F               ; B040
    LDA #$30                    ; B042
    JSR SetStateMajor           ; B044
    RTS                         ; B047
    .byte $60
StateMajor3:
    RTS                         ; B049
StateMajor4:
    JSR CountDownDelay          ; B04A
    LDA $057E                   ; B04D
    CMP #$00                    ; B050
    BEQ B1FD_B055               ; B052
    RTS                         ; B054
B1FD_B055:
    LDA #$18                    ; B055
    STA $0CDF                   ; B057
    LDA $05CD                   ; B05A
    CMP #$05                    ; B05D
    BEQ B1FD_B072               ; B05F
    LDA #$00                    ; B061
    STA $0C03                   ; B063
    JSR SpawnType9Object        ; B066
    LDA #$01                    ; B069
    STA $0C03                   ; B06B
    JSR SpawnType9Object        ; B06E
    RTS                         ; B071
B1FD_B072:
    LDA #$01                    ; B072
    STA $0C03                   ; B074
    JSR SpawnType9Object        ; B077
    LDA #$02                    ; B07A
    STA $0C03                   ; B07C
    JSR SpawnType9Object        ; B07F
    RTS                         ; B082
StateMajor5:
    RTS                         ; B083
SpawnCursor:
; object record at $0C02: type 0, position $0C06/$0C08 as set by the caller, SpawnObjectSlots0to1
    LDA #$00                    ; B084
    STA $0C02                   ; B086
    LDA #$00                    ; B089
    STA $0C03                   ; B08B
    LDA #$00                    ; B08E
    STA $0C04                   ; B090
    LDA #$00                    ; B093
    STA $0C05                   ; B095
    LDA #$01                    ; B098
    STA $0C0A                   ; B09A
    LDA #$FF                    ; B09D
    STA $0C0C                   ; B09F
    LDA #$00                    ; B0A2
    STA $0C0D                   ; B0A4
    LDA #$0A                    ; B0A7
    STA $0C0E                   ; B0A9
    LDA #$08                    ; B0AC
    STA $0C0F                   ; B0AE
    LDA #$08                    ; B0B1
    STA $0C10                   ; B0B3
    LDA #$00                    ; B0B6
    STA $0C11                   ; B0B8
    LDA #$02                    ; B0BB
    STA $04                     ; B0BD
    LDA #$0C                    ; B0BF
    STA $05                     ; B0C1
    JSR EmptyRoutine            ; B0C3
    JSR SpawnObjectSlots0to1    ; B0C6
    RTS                         ; B0C9
SpawnSubType1:
; record type 1, then SpawnRecordSlots2to8
    LDA #$01                    ; B0CA
    STA $0C02                   ; B0CC
    LDA #$00                    ; B0CF
    STA $0C03                   ; B0D1
    LDA #$00                    ; B0D4
    STA $0C04                   ; B0D6
    LDA #$00                    ; B0D9
    STA $0C05                   ; B0DB
    LDA #$03                    ; B0DE
    STA $0C0A                   ; B0E0
    JSR SpawnRecordSlots2to8    ; B0E3
    RTS                         ; B0E6
SpawnSubType2:
; record type 2, then SpawnRecordSlots2to8
    LDA #$02                    ; B0E7
    STA $0C02                   ; B0E9
    LDA #$00                    ; B0EC
    STA $0C03                   ; B0EE
    LDA #$00                    ; B0F1
    STA $0C04                   ; B0F3
    LDA #$00                    ; B0F6
    STA $0C05                   ; B0F8
    LDA #$03                    ; B0FB
    STA $0C0A                   ; B0FD
    JSR SpawnRecordSlots2to8    ; B100
    RTS                         ; B103
SpawnSubType3:
; record type 3, then SpawnRecordSlots2to8
    LDA #$03                    ; B104
    STA $0C02                   ; B106
    LDA #$00                    ; B109
    STA $0C03                   ; B10B
    LDA #$00                    ; B10E
    STA $0C04                   ; B110
    LDA #$00                    ; B113
    STA $0C05                   ; B115
    LDA #$03                    ; B118
    STA $0C0A                   ; B11A
    JSR SpawnRecordSlots2to8    ; B11D
    RTS                         ; B120
SpawnSubType4:
; record type 4, then SpawnRecordSlots2to8
    LDA #$04                    ; B121
    STA $0C02                   ; B123
    LDA #$00                    ; B126
    STA $0C03                   ; B128
    LDA #$00                    ; B12B
    STA $0C04                   ; B12D
    LDA #$00                    ; B130
    STA $0C05                   ; B132
    LDA #$03                    ; B135
    STA $0C0A                   ; B137
    JSR SpawnRecordSlots2to8    ; B13A
    RTS                         ; B13D
SpawnRecordSlots2to8:
; fill the rest of the record at $0C02 and SpawnObjectSlots2to8
    LDA #$00                    ; B13E
    STA $0C0B                   ; B140
    LDA #$FF                    ; B143
    STA $0C0C                   ; B145
    LDA #$00                    ; B148
    STA $0C0D                   ; B14A
    LDA #$0A                    ; B14D
    STA $0C0E                   ; B14F
    LDA #$08                    ; B152
    STA $0C0F                   ; B154
    LDA #$08                    ; B157
    STA $0C10                   ; B159
    LDA #$00                    ; B15C
    STA $0C11                   ; B15E
    LDA #$02                    ; B161
    STA $04                     ; B163
    LDA #$0C                    ; B165
    STA $05                     ; B167
    JSR EmptyRoutine            ; B169
    JSR SpawnObjectSlots2to8    ; B16C
    RTS                         ; B16F
FindSubUnderCursor:
; $0585 = 0-3: cursor $0583/$0584 inside list box n (tables $B1B2-$B1BB)? -> PickSubFromList; none -> FindPlacedSubUnderCursor
    LDA $0585                   ; B170
    ASL A                       ; B173
    TAY                         ; B174
    LDA B1FD_B1B2,Y             ; B175
    CMP $0583                   ; B178
    BCS B1FD_B19E               ; B17B
    LDA B1FD_B1B3,Y             ; B17D
    CMP $0584                   ; B180
    BCS B1FD_B19E               ; B183
    LDA $0585                   ; B185
    ASL A                       ; B188
    TAY                         ; B189
    LDA B1FD_B1BA,Y             ; B18A
    CMP $0583                   ; B18D
    BCC B1FD_B19E               ; B190
    LDA B1FD_B1BB,Y             ; B192
    CMP $0584                   ; B195
    BCC B1FD_B19E               ; B198
    JSR PickSubFromList         ; B19A
    RTS                         ; B19D
B1FD_B19E:
    LDA $0585                   ; B19E
    CLC                         ; B1A1
    ADC #$01                    ; B1A2
    STA $0585                   ; B1A4
    LDA $0585                   ; B1A7
    CMP #$04                    ; B1AA
    BCC FindSubUnderCursor      ; B1AC
    JSR FindPlacedSubUnderCursor; B1AE
    RTS                         ; B1B1
B1FD_B1B2:
    .byte $98
B1FD_B1B3:
    .byte $48,$A8,$58,$A8,$68,$B8,$78
B1FD_B1BA:
    .byte $D8
B1FD_B1BB:
    .byte $58,$D8,$68,$D8,$78,$D8,$88
PickSubFromList:
; sound $11; if submarine $0585 is not placed yet: ClearObject, position ($A8,$50), SpawnSubType1-4
    LDA #$11                    ; B1C2
    STA $0CDF                   ; B1C4
    LDA $0585                   ; B1C7
    AND #$03                    ; B1CA
    JSR JumpTableA              ; B1CC
    .word PickListSub0          ; B1CF
    .word PickListSub1          ; B1D1
    .word PickListSub2          ; B1D3
; data region $3FB1D5-$3FB1D6 (table): jump table of 4 words after JSR JumpTableA at $B1CC (bank 1FD), entries 3 not taken in recorded play; their targets $B23E decoded as code
    .word PickListSub3          ; B1D5
PickListSub0:
; PickSubFromList for submarine 0: unless placed ($05AB = 1), ClearObject and SpawnSubType1 at X $A8, Y $50
    LDA $05AB                   ; B1D7
    CMP #$01                    ; B1DA
    BEQ B1FD_B1F9               ; B1DC
    JSR ClearObject             ; B1DE
    LDA #$A8                    ; B1E1
    STA $0C06                   ; B1E3
    LDA #$00                    ; B1E6
    STA $0C07                   ; B1E8
    LDA #$50                    ; B1EB
    STA $0C08                   ; B1ED
    LDA #$00                    ; B1F0
    STA $0C09                   ; B1F2
    JSR SpawnSubType1           ; B1F5
    RTS                         ; B1F8
B1FD_B1F9:
    RTS                         ; B1F9
PickListSub1:
; submarine 1 ($05AC): SpawnSubType2
    LDA $05AC                   ; B1FA
    CMP #$01                    ; B1FD
    BEQ B1FD_B1F9               ; B1FF
    JSR ClearObject             ; B201
    LDA #$A8                    ; B204
    STA $0C06                   ; B206
    LDA #$00                    ; B209
    STA $0C07                   ; B20B
    LDA #$50                    ; B20E
    STA $0C08                   ; B210
    LDA #$00                    ; B213
    STA $0C09                   ; B215
    JSR SpawnSubType2           ; B218
    RTS                         ; B21B
PickListSub2:
; submarine 2 ($05AD): SpawnSubType3
    LDA $05AD                   ; B21C
    CMP #$01                    ; B21F
    BEQ B1FD_B1F9               ; B221
    JSR ClearObject             ; B223
    LDA #$A8                    ; B226
    STA $0C06                   ; B228
    LDA #$00                    ; B22B
    STA $0C07                   ; B22D
    LDA #$50                    ; B230
    STA $0C08                   ; B232
    LDA #$00                    ; B235
    STA $0C09                   ; B237
    JSR SpawnSubType3           ; B23A
    RTS                         ; B23D
PickListSub3:
; submarine 3 ($05AE): SpawnSubType4
    LDA $05AE                   ; B23E
    CMP #$01                    ; B241
    BEQ B1FD_B1F9               ; B243
    JSR ClearObject             ; B245
    LDA #$A8                    ; B248
    STA $0C06                   ; B24A
    LDA #$00                    ; B24D
    STA $0C07                   ; B24F
    LDA #$50                    ; B252
    STA $0C08                   ; B254
    LDA #$00                    ; B257
    STA $0C09                   ; B259
    JSR SpawnSubType4           ; B25C
    RTS                         ; B25F
DrawSubListEntry:
; 5x5 tiles for list entry $058B by QueueScreenBlockX2, then end the frame and WaitNMI
    LDA $058B                   ; B260
    ASL A                       ; B263
    TAY                         ; B264
    LDA B1FD_B294,Y             ; B265
    STA $05                     ; B268
    LDA B1FD_B293,Y             ; B26A
    STA $04                     ; B26D
    LDA #$05                    ; B26F
    STA $06                     ; B271
    LDA #$05                    ; B273
    STA $07                     ; B275
    LDA $058B                   ; B277
    ASL A                       ; B27A
    TAY                         ; B27B
    LDA B1FD_B29B,Y             ; B27C
    STA $02                     ; B27F
    LDA B1FD_B29C,Y             ; B281
    STA $03                     ; B284
    JSR QueueScreenBlockX2      ; B286
    LDA NMIFlag                 ; B289
    AND #$7F                    ; B28B
    STA NMIFlag                 ; B28D
    JSR WaitNMI                 ; B28F
    RTS                         ; B292
B1FD_B293:
    .byte $40
B1FD_B294:
    .byte $0C,$4A,$0C,$80,$0D,$8A,$0D
B1FD_B29B:
    .byte $64
B1FD_B29C:
    .byte $02,$6E,$02,$A4,$03,$AE,$03,$AD,$85,$05,$0A,$A8,$B9,$DE,$B2,$85
    .byte $05,$B9,$DD,$B2,$85,$04,$AD,$85,$05,$0A,$A8,$B9,$E6,$B2,$85,$06
    .byte $B9,$E5,$B2,$85,$07,$AD,$85,$05,$0A,$A8,$B9,$F1,$B2,$85,$02,$B9
    .byte $F2,$B2,$85,$03,$20,$20,$C4,$A5,$3E,$29,$7F,$85,$3E,$20,$94,$E0
    .byte $60,$40,$0C,$4A,$0C,$80,$0D,$8A,$0D,$04,$02,$02,$04,$06,$02,$02
    .byte $06,$08,$02,$02,$08,$80,$08,$90,$08,$AC,$08,$A0,$08,$80,$09,$90
    .byte $09
B1FD_B2FD:
    RTS                         ; B2FD
DrawSelectedListEntry:
; unless $05B0 = 1: tiles for entry $0585 by QueueScreenBlockX2 (size and source from tables)
    LDA $05B0                   ; B2FE
    CMP #$01                    ; B301
    BEQ B1FD_B2FD               ; B303
    LDA $0585                   ; B305
    ASL A                       ; B308
    TAY                         ; B309
    LDA B1FD_B32D,Y             ; B30A
    STA $05                     ; B30D
    LDA B1FD_B32C,Y             ; B30F
    STA $04                     ; B312
    LDA B1FD_B33D,Y             ; B314
    STA $07                     ; B317
    LDA B1FD_B33C,Y             ; B319
    STA $06                     ; B31C
    LDA B1FD_B335,Y             ; B31E
    STA $03                     ; B321
    LDA B1FD_B334,Y             ; B323
    STA $02                     ; B326
    JSR QueueScreenBlockX2      ; B328
    RTS                         ; B32B
B1FD_B32C:
    .byte $94
B1FD_B32D:
    .byte $0C,$18,$0D,$98,$0D,$1C,$0E
B1FD_B334:
    .byte $A6
B1FD_B335:
    .byte $02,$2A,$03,$AA,$03,$2E,$04
B1FD_B33C:
    .byte $08
B1FD_B33D:
    .byte $02,$06,$02,$06,$02,$04,$02
FindPlacedSubUnderCursor:
; for each placed submarine ($05A2+n = 2 or 3) test the cursor against its cells (CheckCursorOnSub)
    LDA #$00                    ; B344
    STA $05AF                   ; B346
B1FD_B349:
    LDA $05AF                   ; B349
    ASL A                       ; B34C
    TAY                         ; B34D
    LDA B1FD_B4A5,Y             ; B34E
    TAY                         ; B351
    LDA $05A2,Y                 ; B352
    CMP #$02                    ; B355
    BEQ B1FD_B37F               ; B357
    LDA $05AF                   ; B359
    ASL A                       ; B35C
    TAY                         ; B35D
    LDA B1FD_B4A5,Y             ; B35E
    TAY                         ; B361
    LDA $05A2,Y                 ; B362
    CMP #$03                    ; B365
    BEQ B1FD_B38E               ; B367
    LDA $05AF                   ; B369
    CLC                         ; B36C
    ADC #$01                    ; B36D
    STA $05AF                   ; B36F
    LDA $05AF                   ; B372
    CMP #$04                    ; B375
    BCC B1FD_B349               ; B377
    LDA #$00                    ; B379
    STA $05AF                   ; B37B
    RTS                         ; B37E
B1FD_B37F:
    LDA $05AF                   ; B37F
    ASL A                       ; B382
    TAY                         ; B383
    LDA B1FD_B4B5,Y             ; B384
    STA $058D                   ; B387
    JSR CheckCursorOnSub        ; B38A
    RTS                         ; B38D
B1FD_B38E:
    LDA $05AF                   ; B38E
    CLC                         ; B391
    ADC #$04                    ; B392
    STA $058D                   ; B394
    LDA $058D                   ; B397
    ASL A                       ; B39A
    TAY                         ; B39B
    LDA B1FD_B4B5,Y             ; B39C
    STA $058D                   ; B39F
    JSR CheckCursorOnSub        ; B3A2
    RTS                         ; B3A5
CheckCursorOnSub:
; cell offsets from tables by $058D plus the submarine's row/column, compared with the cursor $0583/$0584
    LDA $058D                   ; B3A6
    ASL A                       ; B3A9
    TAY                         ; B3AA
    LDA B1FD_B485,Y             ; B3AB
    STA $0591                   ; B3AE
    LDA $058D                   ; B3B1
    ASL A                       ; B3B4
    TAY                         ; B3B5
    LDA B1FD_B484,Y             ; B3B6
    STA $0592                   ; B3B9
    LDA $058D                   ; B3BC
    ASL A                       ; B3BF
    TAY                         ; B3C0
    LDA B1FD_B494,Y             ; B3C1
    TAY                         ; B3C4
    LDA $059D,Y                 ; B3C5
    CLC                         ; B3C8
    ADC $0591                   ; B3C9
    STA $0591                   ; B3CC
    LDA $058D                   ; B3CF
    ASL A                       ; B3D2
    TAY                         ; B3D3
    LDA B1FD_B495,Y             ; B3D4
    TAY                         ; B3D7
    LDA $0598,Y                 ; B3D8
    CLC                         ; B3DB
    ADC $0592                   ; B3DC
    STA $0592                   ; B3DF
    LDA $0583                   ; B3E2
    CMP $0591                   ; B3E5
    BCS B1FD_B3F6               ; B3E8
    LDA $0584                   ; B3EA
    CMP $0592                   ; B3ED
    BCS B1FD_B3F6               ; B3F0
    JSR PickUpPlacedSub         ; B3F2
    RTS                         ; B3F5
B1FD_B3F6:
    LDA $05AF                   ; B3F6
    CLC                         ; B3F9
    ADC #$01                    ; B3FA
    STA $05AF                   ; B3FC
    LDA $05AF                   ; B3FF
    CMP #$04                    ; B402
    BCC B1FD_B40F               ; B404
    LDA #$00                    ; B406
    STA $05AF                   ; B408
    STA $058D                   ; B40B
    RTS                         ; B40E
B1FD_B40F:
    JMP B1FD_B349               ; B40F
    .byte $60
PickUpPlacedSub:
; cursor on placed submarine $058D: EraseSubFromBoard, its row/column, placed flag and orientation code cleared, $0585 = it, PickSubFromList
; data region $3FB413-$3FB483 (code): bank 1FD $B413-$B484: reached from the not-taken side of BCS $B3E8
    LDA $058D                   ; B413
    ASL A                       ; B416
    TAY                         ; B417
    LDA B1FD_B495,Y             ; B418
    TAY                         ; B41B
    LDA $059D,Y                 ; B41C
    CMP $0583                   ; B41F
    BCS B1FD_B3F6               ; B422
    LDA $058D                   ; B424
    ASL A                       ; B427
    TAY                         ; B428
    LDA B1FD_B495,Y             ; B429
    TAY                         ; B42C
    LDA $0598,Y                 ; B42D
    CMP $0584                   ; B430
    BCS B1FD_B3F6               ; B433
    JSR EraseSubFromBoard       ; B435
    LDA $058D                   ; B438
    ASL A                       ; B43B
    TAY                         ; B43C
    LDA B1FD_B4A4,Y             ; B43D
    TAY                         ; B440
    LDA #$00                    ; B441
    STA $059D,Y                 ; B443
    LDA $058D                   ; B446
    ASL A                       ; B449
    TAY                         ; B44A
    LDA B1FD_B4A4,Y             ; B44B
    TAY                         ; B44E
    LDA #$00                    ; B44F
    STA $0598,Y                 ; B451
    LDA $058D                   ; B454
    ASL A                       ; B457
    TAY                         ; B458
    LDA B1FD_B4A5,Y             ; B459
    TAY                         ; B45C
    LDA #$00                    ; B45D
    STA $05AB,Y                 ; B45F
    LDA $058D                   ; B462
    ASL A                       ; B465
    TAY                         ; B466
    LDA B1FD_B4A5,Y             ; B467
    STA $0585                   ; B46A
    LDA $058D                   ; B46D
    ASL A                       ; B470
    TAY                         ; B471
    LDA B1FD_B4A5,Y             ; B472
    TAY                         ; B475
    LDA #$00                    ; B476
    STA $05A2,Y                 ; B478
    LDA #$00                    ; B47B
    STA $05AF                   ; B47D
    JSR PickSubFromList         ; B480
    RTS                         ; B483
B1FD_B484:
    .byte $10
B1FD_B485:
    .byte $40,$10,$30,$10,$30,$10,$20,$40,$10,$30,$10,$30,$10,$20,$10
B1FD_B494:
    .byte $01
B1FD_B495:
    .byte $01,$02,$02,$03,$03,$04,$04,$01,$01,$02,$02,$03,$03,$04,$04
B1FD_B4A4:
    .byte $01
B1FD_B4A5:
    .byte $00,$02,$01,$03,$02,$04,$03,$01,$00,$02,$01,$03,$02,$04,$03,$00
B1FD_B4B5:
    .byte $00,$00,$01,$00,$02,$00,$03,$00,$04,$00,$05,$00,$06,$00,$07
EraseSubFromBoard:
; $05AF = the submarine's slot from $058D (orientation group of 4), then EraseSubTiles
; data region $3FB4C4-$3FB535 (code): bank 1FD $B4C4-$B536: reached from the not-taken side of BCS $B3E8
    LDA $058D                   ; B4C4
    CMP #$04                    ; B4C7
    BCC B1FD_B4D8               ; B4C9
    LDA $058D                   ; B4CB
    SEC                         ; B4CE
    SBC #$03                    ; B4CF
    STA $05AF                   ; B4D1
    JSR EraseSubTiles           ; B4D4
    RTS                         ; B4D7
B1FD_B4D8:
    LDA $058D                   ; B4D8
    CLC                         ; B4DB
    ADC #$01                    ; B4DC
    STA $05AF                   ; B4DE
    JSR EraseSubTiles           ; B4E1
    RTS                         ; B4E4
EraseSubTiles:
; PPU address from row/column $0598+n/$059D+n; block of the submarine's size (table $B536) from screen offset $0AA0 by QueueScreenBlockX2
    LDY $05AF                   ; B4E5
    LDA $0598,Y                 ; B4E8
    LSR A                       ; B4EB
    LSR A                       ; B4EC
    LSR A                       ; B4ED
    LSR A                       ; B4EE
    LSR A                       ; B4EF
    STA $03                     ; B4F0
    LDY $05AF                   ; B4F2
    LDA $0598,Y                 ; B4F5
    LSR A                       ; B4F8
    AND #$0F                    ; B4F9
    ASL A                       ; B4FB
    ASL A                       ; B4FC
    ASL A                       ; B4FD
    ASL A                       ; B4FE
    STA $0592                   ; B4FF
    LDY $05AF                   ; B502
    LDA $059D,Y                 ; B505
    LSR A                       ; B508
    LSR A                       ; B509
    STA $0591                   ; B50A
    LDA $0591                   ; B50D
    CLC                         ; B510
    ADC $0592                   ; B511
    STA $02                     ; B514
    LDA $058D                   ; B516
    ASL A                       ; B519
    TAY                         ; B51A
    LDA B1FD_B537,Y             ; B51B
    STA $06                     ; B51E
    LDA $058D                   ; B520
    ASL A                       ; B523
    TAY                         ; B524
    LDA B1FD_B536,Y             ; B525
    STA $07                     ; B528
    LDA #$A0                    ; B52A
    STA $04                     ; B52C
    LDA #$0A                    ; B52E
    STA $05                     ; B530
    JSR QueueScreenBlockX2      ; B532
    RTS                         ; B535
B1FD_B536:
    .byte $02
B1FD_B537:
    .byte $08,$02,$06,$02,$06,$02,$04,$08,$02,$06,$02,$06,$02,$04,$02
SpawnType6Object:
; record type 6 at Y $20, X $80, SpawnObjectSlots2to8
    LDA #$06                    ; B546
    STA $0C02                   ; B548
    LDA #$00                    ; B54B
    STA $0C03                   ; B54D
    LDA #$00                    ; B550
    STA $0C04                   ; B552
    LDA #$00                    ; B555
    STA $0C05                   ; B557
    LDA #$04                    ; B55A
    STA $0C0A                   ; B55C
    LDA #$20                    ; B55F
    STA $0C06                   ; B561
    LDA #$00                    ; B564
    STA $0C07                   ; B566
    LDA #$80                    ; B569
    STA $0C08                   ; B56B
    LDA #$00                    ; B56E
    STA $0C09                   ; B570
    LDA #$00                    ; B573
    STA $0C0B                   ; B575
    LDA #$FF                    ; B578
    STA $0C0C                   ; B57A
    LDA #$00                    ; B57D
    STA $0C0D                   ; B57F
    LDA #$0A                    ; B582
    STA $0C0E                   ; B584
    LDA #$08                    ; B587
    STA $0C0F                   ; B589
    LDA #$08                    ; B58C
    STA $0C10                   ; B58E
    LDA #$00                    ; B591
    STA $0C11                   ; B593
    LDA #$02                    ; B596
    STA $04                     ; B598
    LDA #$0C                    ; B59A
    STA $05                     ; B59C
    JSR EmptyRoutine            ; B59E
    JSR SpawnObjectSlots2to8    ; B5A1
    RTS                         ; B5A4
    .byte $A5,$34,$29,$80,$F0,$04,$20,$8F,$B7,$60,$60,$A9,$07,$8D,$02,$0C
    .byte $A9,$00,$8D,$03,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D,$05,$0C,$A9
    .byte $03,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00
    .byte $8D,$0D,$0C,$A9,$0A,$8D,$0E,$0C,$A9,$08,$8D,$0F,$0C,$A9,$08,$8D
    .byte $10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20
    .byte $10,$EE,$20,$16,$ED,$60
PlaceComSubsRandomly:
; for submarines 0-3: random cell (RandomSeed & $2F, retried while >= $31) of the second board $05D4; lying across if it fits and the cells are free, else TryPlaceComSubUpright; cells = number 1-4, RecordComSubPlacement
; data region $3FB5FB-$3FB6C2 (code): bank 1FD $B5FB-$B6C3: reached from the not-taken side of BCC $A917
    LDA #$00                    ; B5FB
    STA $057E                   ; B5FD
    STA $058D                   ; B600
B1FD_B603:
    LDA $058D                   ; B603
    ASL A                       ; B606
    TAY                         ; B607
    LDA B1FD_B6C4,Y             ; B608
    STA $057D                   ; B60B
    LDA B1FD_B6C5,Y             ; B60E
    STA $058B                   ; B611
    LDY $058D                   ; B614
    LDA B1FD_B6D8,Y             ; B617
    STA $05BE                   ; B61A
B1FD_B61D:
    JSR RandomNext              ; B61D
    LDA RandomSeed              ; B620
    AND #$2F                    ; B622
    STA $05A7                   ; B624
    LDA $05A7                   ; B627
    CMP #$31                    ; B62A
    BCS B1FD_B61D               ; B62C
    LDA $05A7                   ; B62E
    ASL A                       ; B631
    TAY                         ; B632
    LDA B1FD_B8F2,Y             ; B633
    STA $05A8                   ; B636
    LDA B1FD_B8F1,Y             ; B639
    STA $05A9                   ; B63C
    LDA $05A8                   ; B63F
    CLC                         ; B642
    ADC $057D                   ; B643
    STA $0591                   ; B646
    BCS B1FD_B6B2               ; B649
    LDA $0591                   ; B64B
    CMP #$F8                    ; B64E
    BCS B1FD_B6B2               ; B650
B1FD_B652:
    LDY $057E                   ; B652
    LDA B1FD_B6CC,Y             ; B655
    CLC                         ; B658
    ADC $05A7                   ; B659
    STA $057A                   ; B65C
    LDY $057A                   ; B65F
    LDA $05D4,Y                 ; B662
    CMP #$00                    ; B665
    BNE B1FD_B6B2               ; B667
    INC $057E                   ; B669
    LDA $057E                   ; B66C
    CMP $058B                   ; B66F
    BCC B1FD_B652               ; B672
    LDA #$00                    ; B674
    STA $057E                   ; B676
B1FD_B679:
    LDY $057E                   ; B679
    LDA B1FD_B6CC,Y             ; B67C
    CLC                         ; B67F
    ADC $05A7                   ; B680
    STA $057A                   ; B683
    LDY $057A                   ; B686
    LDA $05BE                   ; B689
    STA $05D4,Y                 ; B68C
    INC $057E                   ; B68F
    LDA $057E                   ; B692
    CMP $058B                   ; B695
    BCC B1FD_B679               ; B698
    LDA #$02                    ; B69A
    STA $05AF                   ; B69C
    JSR RecordComSubPlacement   ; B69F
    INC $058D                   ; B6A2
    LDA $058D                   ; B6A5
    CMP #$04                    ; B6A8
    BCC B1FD_B6BB               ; B6AA
    LDA #$00                    ; B6AC
    STA $057E                   ; B6AE
    RTS                         ; B6B1
B1FD_B6B2:
    LDA #$00                    ; B6B2
    STA $057E                   ; B6B4
    JSR TryPlaceComSubUpright   ; B6B7
    RTS                         ; B6BA
B1FD_B6BB:
    LDA #$00                    ; B6BB
    STA $057E                   ; B6BD
    JMP B1FD_B603               ; B6C0
    .byte $60
B1FD_B6C4:
    .byte $40
B1FD_B6C5:
    .byte $04,$30,$03,$30,$03,$20,$02
B1FD_B6CC:
    .byte $00,$01,$02,$03,$00,$07,$0E,$15
B1FD_B6D4:
    .byte $08,$07,$07,$06
B1FD_B6D8:
    .byte $01,$02,$03,$04
B1FD_B6DC:
; data region $3FB6DC-$3FB6FD (code): bank 1FD $B6DC-$B6FE: reached from the not-taken side of BCC $A917
    LDA #$00                    ; B6DC
    STA $057E                   ; B6DE
    LDA $058D                   ; B6E1
    ASL A                       ; B6E4
    TAY                         ; B6E5
    LDA B1FD_B6C4,Y             ; B6E6
    STA $057D                   ; B6E9
    LDA B1FD_B6C5,Y             ; B6EC
    STA $058B                   ; B6EF
    LDY $058D                   ; B6F2
    LDA B1FD_B6D8,Y             ; B6F5
    STA $05BE                   ; B6F8
    JMP B1FD_B61D               ; B6FB
    .byte $60
TryPlaceComSubUpright:
; the upright variant for submarine $058D (cells 7 apart); on a clash a new random cell (back into PlaceComSubsRandomly's loop)
; data region $3FB6FF-$3FB78D (code): bank 1FD $B6FF-$B78E: reached from the not-taken side of BCC $A917
    LDA $05A9                   ; B6FF
    CLC                         ; B702
    ADC $057D                   ; B703
    STA $0592                   ; B706
    BCS B1FD_B6DC               ; B709
    LDA $0592                   ; B70B
    CMP #$B0                    ; B70E
    BCS B1FD_B6DC               ; B710
    LDY $058D                   ; B712
    LDA B1FD_B6D4,Y             ; B715
    STA $058B                   ; B718
    LDA #$04                    ; B71B
    STA $057E                   ; B71D
B1FD_B720:
    LDY $057E                   ; B720
    LDA B1FD_B6CC,Y             ; B723
    CLC                         ; B726
    ADC $05A7                   ; B727
    STA $057A                   ; B72A
    LDY $057A                   ; B72D
    LDA $05D4,Y                 ; B730
    CMP #$00                    ; B733
    BNE B1FD_B6DC               ; B735
    INC $057E                   ; B737
    LDA $057E                   ; B73A
    CMP $058B                   ; B73D
    BCC B1FD_B720               ; B740
    LDA #$04                    ; B742
    STA $057E                   ; B744
B1FD_B747:
    LDY $057E                   ; B747
    LDA B1FD_B6CC,Y             ; B74A
    CLC                         ; B74D
    ADC $05A7                   ; B74E
    STA $057A                   ; B751
    LDY $057A                   ; B754
    LDA $05BE                   ; B757
    STA $05D4,Y                 ; B75A
    INC $057E                   ; B75D
    LDA $057E                   ; B760
    CMP $058B                   ; B763
    BCC B1FD_B747               ; B766
    LDA #$01                    ; B768
    STA $05AF                   ; B76A
    JSR RecordComSubPlacement   ; B76D
    LDA $058D                   ; B770
    CLC                         ; B773
    ADC #$01                    ; B774
    STA $058D                   ; B776
    LDA $058D                   ; B779
    CMP #$04                    ; B77C
    BCC B1FD_B786               ; B77E
    LDA #$00                    ; B780
    STA $057E                   ; B782
    RTS                         ; B785
B1FD_B786:
    LDA #$00                    ; B786
    STA $057E                   ; B788
    JMP B1FD_B603               ; B78B
    .byte $60,$A9,$00,$8D,$AF,$05,$AD,$83,$05,$38,$E9,$08,$8D,$7D,$05,$AD
    .byte $84,$05,$38,$E9,$08,$8D,$7E,$05,$AD,$AF,$05,$0A,$A8,$B9,$F2,$B8
    .byte $CD,$7D,$05,$D0,$55,$B9,$F1,$B8,$CD,$7E,$05,$D0,$4D,$AC,$AF,$05
    .byte $B9,$D4,$05,$C9,$00,$F0,$54,$B9,$D4,$05,$C9,$01,$F0,$2D,$B9,$D4
    .byte $05,$C9,$02,$F0,$26,$B9,$D4,$05,$C9,$03,$F0,$1F,$B9,$D4,$05,$C9
    .byte $04,$F0,$18,$B9,$D4,$05,$C9,$05,$90,$11,$20,$13,$EA,$A9,$03,$8D
    .byte $B1,$05,$A9,$01,$8D,$C3,$05,$20,$01,$B8,$60,$20,$13,$EA,$A9,$01
    .byte $8D,$B1,$05,$20,$98,$BB,$20,$B0,$B5,$60,$AD,$AF,$05,$18,$69,$01
    .byte $8D,$AF,$05,$AD,$AF,$05,$C9,$32,$90,$8E,$60,$20,$13,$EA,$A9,$02
    .byte $8D,$B1,$05,$A9,$01,$8D,$C3,$05,$20,$98,$BB,$20,$B0,$B5,$60
B1FD_B82D:
    .byte $40
B1FD_B82E:
    .byte $08,$40,$18,$40,$28,$40,$38,$40,$48,$40,$58,$40,$68,$50,$08,$50
    .byte $18,$50,$28,$50,$38,$50,$48,$50,$58,$50,$68,$60,$08,$60,$18,$60
    .byte $28,$60,$38,$60,$48,$60,$58,$60,$68,$70,$08,$70,$18,$70,$28,$70
    .byte $38,$70,$48,$70,$58,$70,$68,$80,$08,$80,$18,$80,$28,$80,$38,$80
    .byte $48,$80,$58,$80,$68,$90,$08,$90,$18,$90,$28,$90,$38,$90,$48,$90
    .byte $58,$90,$68,$A0,$08,$A0,$18,$A0,$28,$A0,$38,$A0,$48,$A0,$58,$A0
    .byte $68,$50,$18,$50,$28,$50,$38,$50,$48,$50,$58,$50,$68,$50,$78,$60
    .byte $18,$60,$28,$60,$38,$60,$48,$60,$58,$60,$68,$60,$78,$70,$18,$70
    .byte $28,$70,$38,$70,$48,$70,$58,$70,$68,$70,$78,$80,$18,$80,$28,$80
    .byte $38,$80,$48,$80,$58,$80,$68,$80,$78,$90,$18,$90,$28,$90,$38,$90
    .byte $48,$90,$58,$90,$68,$90,$78,$A0,$18,$A0,$28,$A0,$38,$A0,$48,$A0
    .byte $58,$A0,$68,$A0,$78,$B0,$18,$B0,$28,$B0,$38,$B0,$48,$B0,$58,$B0
    .byte $68,$B0,$78
B1FD_B8F1:
    .byte $40
B1FD_B8F2:
    .byte $88,$40,$98,$40,$A8,$40,$B8,$40,$C8,$40,$D8,$40,$E8,$50,$88,$50
    .byte $98,$50,$A8,$50,$B8,$50,$C8,$50,$D8,$50,$E8,$60,$88,$60,$98,$60
    .byte $A8,$60,$B8,$60,$C8,$60,$D8,$60,$E8,$70,$88,$70,$98,$70,$A8,$70
    .byte $B8,$70,$C8,$70,$D8,$70,$E8,$80,$88,$80,$98,$80,$A8,$80,$B8,$80
    .byte $C8,$80,$D8,$80,$E8,$90,$88,$90,$98,$90,$A8,$90,$B8,$90,$C8,$90
    .byte $D8,$90,$E8,$A0,$88,$A0,$98,$A0,$A8,$A0,$B8,$A0,$C8,$A0,$D8,$A0
    .byte $E8,$50,$98,$50,$A8,$50,$B8,$50,$C8,$50,$D8,$50,$E8,$50,$F8,$60
    .byte $98,$60,$A8,$60,$B8,$60,$C8,$60,$D8,$60,$E8,$60,$F8,$70,$98,$70
    .byte $A8,$70,$B8,$70,$C8,$70,$D8,$70,$E8,$70,$F8,$80,$98,$80,$A8,$80
    .byte $B8,$80,$C8,$80,$D8,$80,$E8,$80,$F8,$90,$98,$90,$A8,$90,$B8,$90
    .byte $C8,$90,$D8,$90,$E8,$90,$F8,$A0,$98,$A0,$A8,$A0,$B8,$A0,$C8,$A0
    .byte $D8,$A0,$E8,$A0,$F8,$B0,$98,$B0,$A8,$B0,$B8,$B0,$C8,$B0,$D8,$B0
    .byte $E8,$B0,$F8
RecordComSubPlacement:
; JumpTableA on submarine $058D
; data region $3FB9B5-$3FB9BC (code): bank 1FD $B9B5-$B9BD: reached from the not-taken side of BCC $A917
    LDA $058D                   ; B9B5
    AND #$03                    ; B9B8
    JSR JumpTableA              ; B9BA
; data region $3FB9BD-$3FB9C4 (table): bank 1FD: JumpTableA word table after JSR at $B9BA; index $058D AND #$03 = 0-3, 4 words
    .word RecordComSub0         ; B9BD
    .word RecordComSub1         ; B9BF
    .word RecordComSub2         ; B9C1
    .word RecordComSub3         ; B9C3
RecordComSub0:
; $05B2 = 1 (upright) or 2 ($05AF = 2), screen position $05A9/$05A8 into $05B6/$05BA
; data region $3FB9C5-$3FBA3C (code): bank 1FD $B9C5-$BA3D: reached from the not-taken side of BCC $A917
    LDA #$01                    ; B9C5
    STA $05B2                   ; B9C7
    LDA $05AF                   ; B9CA
    CMP #$02                    ; B9CD
    BNE B1FD_B9D6               ; B9CF
    LDA #$02                    ; B9D1
    STA $05B2                   ; B9D3
B1FD_B9D6:
    LDA $05A9                   ; B9D6
    STA $05B6                   ; B9D9
    LDA $05A8                   ; B9DC
    STA $05BA                   ; B9DF
    RTS                         ; B9E2
RecordComSub1:
; the same into $05B3, $05B7/$05BB
    LDA #$01                    ; B9E3
    STA $05B3                   ; B9E5
    LDA $05AF                   ; B9E8
    CMP #$02                    ; B9EB
    BNE B1FD_B9F4               ; B9ED
    LDA #$02                    ; B9EF
    STA $05B3                   ; B9F1
B1FD_B9F4:
    LDA $05A9                   ; B9F4
    STA $05B7                   ; B9F7
    LDA $05A8                   ; B9FA
    STA $05BB                   ; B9FD
    RTS                         ; BA00
RecordComSub2:
; into $05B4, $05B8/$05BC
    LDA #$01                    ; BA01
    STA $05B4                   ; BA03
    LDA $05AF                   ; BA06
    CMP #$02                    ; BA09
    BNE B1FD_BA12               ; BA0B
    LDA #$02                    ; BA0D
    STA $05B4                   ; BA0F
B1FD_BA12:
    LDA $05A9                   ; BA12
    STA $05B8                   ; BA15
    LDA $05A8                   ; BA18
    STA $05BC                   ; BA1B
    RTS                         ; BA1E
RecordComSub3:
; into $05B5, $05B9/$05BD
    LDA #$01                    ; BA1F
    STA $05B5                   ; BA21
    LDA $05AF                   ; BA24
    CMP #$02                    ; BA27
    BNE B1FD_BA30               ; BA29
    LDA #$02                    ; BA2B
    STA $05B5                   ; BA2D
B1FD_BA30:
    LDA $05A9                   ; BA30
    STA $05B9                   ; BA33
    LDA $05A8                   ; BA36
    STA $05BD                   ; BA39
    RTS                         ; BA3C
    .byte $AC,$AF,$05,$B9,$D4,$05,$29,$07,$20,$49,$E1,$54,$BA,$55,$BA,$73
    .byte $BA,$91,$BA,$AF,$BA,$54,$BA,$60,$AC,$AF,$05,$A9,$05,$99,$D4,$05
    .byte $AD,$BF,$05,$18,$69,$01,$8D,$BF,$05,$A9,$00,$8D,$79,$05,$AD,$BF
    .byte $05,$C9,$04,$F0,$5B,$60,$AC,$AF,$05,$A9,$05,$99,$D4,$05,$AD,$C0
    .byte $05,$18,$69,$01,$8D,$C0,$05,$A9,$01,$8D,$79,$05,$AD,$C0,$05,$C9
    .byte $03,$F0,$3D,$60,$AC,$AF,$05,$A9,$05,$99,$D4,$05,$AD,$C1,$05,$18
    .byte $69,$01,$8D,$C1,$05,$A9,$02,$8D,$79,$05,$AD,$C1,$05,$C9,$03,$F0
    .byte $1F,$60,$AC,$AF,$05,$A9,$05,$99,$D4,$05,$AD,$C2,$05,$18,$69,$01
    .byte $8D,$C2,$05,$A9,$03,$8D,$79,$05,$AD,$C2,$05,$C9,$02,$F0,$01,$60
    .byte $A9,$16,$8D,$DF,$0C,$AC,$79,$05,$B9,$74,$BB,$A8,$B9,$B6,$05,$8D
    .byte $92,$05,$AD,$92,$05,$4A,$4A,$4A,$4A,$4A,$85,$03,$AD,$92,$05,$4A
    .byte $29,$0F,$0A,$0A,$0A,$0A,$8D,$92,$05,$AC,$79,$05,$B9,$74,$BB,$A8
    .byte $B9,$BA,$05,$8D,$91,$05,$AD,$91,$05,$4A,$4A,$8D,$91,$05,$AD,$91
    .byte $05,$18,$6D,$92,$05,$85,$02,$AC,$79,$05,$B9,$74,$BB,$A8,$B9,$B2
    .byte $05,$C9,$01,$F0,$1D,$AD,$79,$05,$0A,$A8,$B9,$79,$BB,$85,$05,$B9
    .byte $78,$BB,$85,$04,$B9,$89,$BB,$85,$06,$B9,$88,$BB,$85,$07,$20,$20
    .byte $C4,$60,$AD,$79,$05,$18,$69,$04,$8D,$79,$05,$AD,$79,$05,$0A,$A8
    .byte $B9,$79,$BB,$85,$05,$AD,$79,$05,$0A,$A8,$B9,$78,$BB,$85,$04,$AD
    .byte $79,$05,$0A,$A8,$B9,$89,$BB,$85,$06,$AD,$79,$05,$0A,$A8,$B9,$88
    .byte $BB,$85,$07,$20,$20,$C4,$60,$00,$01,$02,$03,$10,$0B,$20,$0A,$20
    .byte $0A,$18,$09,$8C,$09,$B8,$08,$B8,$08,$8C,$08,$02,$08,$02,$06,$02
    .byte $06,$02,$04,$08,$02,$06,$02,$06,$02,$04,$02,$BD,$40,$08,$8D,$81
    .byte $05,$BD,$40,$08,$E9,$20,$8D,$06,$0C,$BD,$50,$08,$8D,$07,$0C,$BD
    .byte $70,$08,$8D,$08,$0C,$BD,$80,$08,$8D,$09,$0C,$60,$A9,$00,$8D,$02
    .byte $0C,$A9,$00,$8D,$03,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D,$05,$0C
    .byte $A9,$01,$8D,$0A,$0C,$AC,$7F,$05,$B9,$40,$08,$8D,$06,$0C,$B9,$50
    .byte $08,$8D,$07,$0C,$B9,$70,$08,$8D,$08,$0C,$B9,$80,$08,$8D,$09,$0C
    .byte $A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00,$8D,$0D,$0C,$A9
    .byte $0A,$8D,$0E,$0C,$A9,$08,$8D,$0F,$0C,$A9,$08,$8D,$10,$0C,$A9,$00
    .byte $8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$10,$EE,$20,$0A
    .byte $ED,$60,$AD,$8D,$05,$0A,$A8,$B9,$6F,$BC,$85,$00,$B9,$70,$BC,$85
    .byte $01,$AD,$8B,$05,$C9,$04,$90,$09,$AD,$8B,$05,$38,$E9,$04,$8D,$8B
    .byte $05,$AD,$8B,$05,$0A,$A8,$B1,$00,$85,$05,$C8,$B1,$00,$85,$04,$AD
    .byte $8B,$05,$18,$69,$04,$8D,$8B,$05,$AD,$8B,$05,$0A,$A8,$B1,$00,$85
    .byte $03,$C8,$B1,$00,$85,$02,$A9,$01,$85,$06,$A9,$01,$85,$07,$20,$20
    .byte $C4,$60,$77,$BC,$87,$BC,$95,$BC,$A3,$BC,$08,$38,$08,$3A,$08,$3C
    .byte $08,$3E,$00,$F4,$00,$F6,$00,$F8,$00,$FA,$08,$38,$08,$3A,$08,$3E
    .byte $08,$3E,$01,$36,$01,$38,$01,$3A,$08,$38,$08,$3A,$08,$3E,$08,$3E
    .byte $01,$76,$01,$78,$01,$7A,$08,$38,$08,$3E,$08,$3C,$08,$3E,$01,$B8
    .byte $01,$BA,$AD,$AA,$05,$0A,$A8,$B9,$62,$BD,$85,$05,$B9,$61,$BD,$85
    .byte $04,$A9,$04,$85,$06,$A9,$03,$85,$07,$AD,$AA,$05,$0A,$A8,$B9,$66
    .byte $BD,$85,$03,$B9,$65,$BD,$85,$02,$20,$20,$C4,$AD,$AA,$05,$0A,$A8
    .byte $B9,$6A,$BD,$85,$05,$B9,$69,$BD,$85,$04,$A9,$04,$85,$06,$A9,$03
    .byte $85,$07,$B9,$6E,$BD,$85,$03,$B9,$6D,$BD,$85,$02,$20,$20,$C4,$60
    .byte $AD,$C5,$05,$18,$69,$01,$8D,$C5,$05,$AD,$C5,$05,$0A,$A8,$B9,$72
    .byte $BD,$85,$05,$B9,$71,$BD,$85,$04,$A9,$01,$85,$06,$A9,$02,$85,$07
    .byte $A9,$06,$85,$03,$A9,$22,$85,$02,$20,$20,$C4,$AD,$C5,$05,$C9,$0A
    .byte $F0,$01,$60,$A9,$00,$8D,$C5,$05,$AD,$C6,$05,$18,$69,$01,$8D,$C6
    .byte $05,$AD,$C6,$05,$0A,$A8,$B9,$72,$BD,$85,$05,$B9,$71,$BD,$85,$04
    .byte $A9,$01,$85,$06,$A9,$02,$85,$07,$A9,$06,$85,$03,$A9,$1C,$85,$02
    .byte $20,$20,$C4,$60,$80,$0B,$88,$0B,$C2,$05,$F6,$05,$98,$0B,$90,$0B
    .byte $F6,$05,$C2,$05,$2E,$08,$1C,$08,$1E,$08,$20,$08,$22,$08,$24,$08
    .byte $26,$08,$28,$08,$2A,$08,$2C,$08,$2E,$08
B1FD_BD87:
; data region $3FBD87-$3FBE28 (code): bank 1FD $BD87-$BE29: reached from the not-taken side of BCC $A917
    RTS                         ; BD87
MarkRandomComCells:
; $05CE times (level setting): a random free cell of board $05D4 (RandomSeed & $2F, retried while >= $31) set to 5 and a 2 x 2 block drawn there (screen offset $0A30 or $0A2C by cell parity)
    LDA $05CE                   ; BD88
    CMP #$00                    ; BD8B
    BEQ B1FD_BD87               ; BD8D
    LDA #$00                    ; BD8F
    STA $0585                   ; BD91
B1FD_BD94:
    JSR RandomNext              ; BD94
    LDA RandomSeed              ; BD97
    AND #$2F                    ; BD99
    STA $05A7                   ; BD9B
    LDA $05A7                   ; BD9E
    CMP #$31                    ; BDA1
    BCS B1FD_BD94               ; BDA3
    LDA $05A7                   ; BDA5
    ASL A                       ; BDA8
    TAY                         ; BDA9
    LDA B1FD_B8F2,Y             ; BDAA
    STA $05A8                   ; BDAD
    LDA B1FD_B8F1,Y             ; BDB0
    STA $05A9                   ; BDB3
    LDY $05A7                   ; BDB6
    LDA $05D4,Y                 ; BDB9
    CMP #$00                    ; BDBC
    BNE B1FD_BD94               ; BDBE
    LDY $05A7                   ; BDC0
    LDA #$05                    ; BDC3
    STA $05D4,Y                 ; BDC5
    LDA $05A9                   ; BDC8
    LSR A                       ; BDCB
    LSR A                       ; BDCC
    LSR A                       ; BDCD
    LSR A                       ; BDCE
    LSR A                       ; BDCF
    STA $03                     ; BDD0
    LDA $05A9                   ; BDD2
    LSR A                       ; BDD5
    AND #$0F                    ; BDD6
    ASL A                       ; BDD8
    ASL A                       ; BDD9
    ASL A                       ; BDDA
    ASL A                       ; BDDB
    STA $0592                   ; BDDC
    LDA $05A8                   ; BDDF
    LSR A                       ; BDE2
    LSR A                       ; BDE3
    STA $0591                   ; BDE4
    LDA $0591                   ; BDE7
    CLC                         ; BDEA
    ADC $0592                   ; BDEB
    STA $02                     ; BDEE
    LDA #$02                    ; BDF0
    STA $06                     ; BDF2
    LDA #$02                    ; BDF4
    STA $07                     ; BDF6
    LDA #$30                    ; BDF8
    STA $04                     ; BDFA
    LDA #$0A                    ; BDFC
    STA $05                     ; BDFE
    LDA $05A7                   ; BE00
    AND #$01                    ; BE03
    STA $057D                   ; BE05
    CMP #$01                    ; BE08
    BNE B1FD_BE14               ; BE0A
    LDA #$2C                    ; BE0C
    STA $04                     ; BE0E
    LDA #$0A                    ; BE10
    STA $05                     ; BE12
B1FD_BE14:
    JSR QueueScreenBlockX2      ; BE14
    LDA $0585                   ; BE17
    CLC                         ; BE1A
    ADC #$01                    ; BE1B
    STA $0585                   ; BE1D
    CMP $05CE                   ; BE20
    BCC B1FD_BE26               ; BE23
    RTS                         ; BE25
B1FD_BE26:
    JMP B1FD_BD94               ; BE26
    .byte $60,$A9,$16,$8D,$DF,$0C,$AC,$79,$05,$B9,$A0,$BE,$A8,$B9,$98,$05
    .byte $8D,$92,$05,$AD,$92,$05,$4A,$4A,$4A,$4A,$4A,$85,$03,$AD,$92,$05
    .byte $4A,$29,$0F,$0A,$0A,$0A,$0A,$8D,$92,$05,$AC,$79,$05,$B9,$A0,$BE
    .byte $A8,$B9,$9D,$05,$8D,$91,$05,$AD,$91,$05,$4A,$4A,$8D,$91,$05,$AD
    .byte $91,$05,$18,$6D,$92,$05,$85,$02,$AC,$79,$05,$B9,$74,$BB,$A8,$B9
    .byte $A2,$05,$C9,$03,$F0,$1D,$AD,$79,$05,$0A,$A8,$B9,$79,$BB,$85,$05
    .byte $B9,$78,$BB,$85,$04,$B9,$89,$BB,$85,$06,$B9,$88,$BB,$85,$07,$20
    .byte $20,$C4,$60,$20,$3F,$BB,$60,$01,$02,$03,$04,$A9,$08,$8D,$02,$0C
    .byte $A9,$00,$8D,$03,$0C
SpawnRecordSlots9to13:
; fill the rest of the record at $0C02 and SpawnObjectSlots9to13
    LDA #$00                    ; BEAE
    STA $0C04                   ; BEB0
    LDA #$00                    ; BEB3
    STA $0C05                   ; BEB5
    LDA #$00                    ; BEB8
    STA $0C0A                   ; BEBA
    LDA #$00                    ; BEBD
    STA $0C0B                   ; BEBF
    LDA #$FF                    ; BEC2
    STA $0C0C                   ; BEC4
    LDA #$00                    ; BEC7
    STA $0C0D                   ; BEC9
    LDA #$0A                    ; BECC
    STA $0C0E                   ; BECE
    LDA #$08                    ; BED1
    STA $0C0F                   ; BED3
    LDA #$08                    ; BED6
    STA $0C10                   ; BED8
    LDA #$00                    ; BEDB
    STA $0C11                   ; BEDD
    LDA #$02                    ; BEE0
    STA $04                     ; BEE2
    LDA #$0C                    ; BEE4
    STA $05                     ; BEE6
    JSR EmptyRoutine            ; BEE8
    JSR SpawnObjectSlots9to13   ; BEEB
    RTS                         ; BEEE
SpawnType9Object:
; record type 9 (action in $0C03 from the caller), SpawnRecordSlots9to13
    LDA #$09                    ; BEEF
    STA $0C02                   ; BEF1
    JSR SpawnRecordSlots9to13   ; BEF4
    RTS                         ; BEF7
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00
