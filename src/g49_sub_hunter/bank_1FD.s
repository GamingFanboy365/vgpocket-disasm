; Sub Hunter -- bank $1FD, file $3FA000-$3FBFFF, CPU $A000-$BFFF
; code 2827 bytes, CPU data 1001, graphics 0, untouched 4717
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
    .byte $60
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
    .word B1FD_A613             ; A60B
    .word B1FD_A637             ; A60D
    .word B1FD_A65B             ; A60F
    .word B1FD_A67F             ; A611
B1FD_A613:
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
B1FD_A637:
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
B1FD_A65B:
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
B1FD_A67F:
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
B1FD_A6F4:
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
    BCC B1FD_A6F4               ; A70C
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
    JSR B1FD_A6F4               ; A75D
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
    .byte $60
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
    .byte $A9,$15,$8D,$DF,$0C,$A9,$00,$8D,$8B,$05,$A9,$01,$8D,$B0,$05,$20
    .byte $55,$A9,$20,$FB,$B5,$20,$71,$AA,$20,$88,$BD,$20,$13,$EA,$A9,$68
    .byte $8D,$06,$0C,$A9,$00,$8D,$07,$0C,$A9,$D0,$8D,$08,$0C,$A9,$00,$8D
    .byte $09,$0C,$A9,$00,$8D,$0B,$0C,$20,$84,$B0,$60
B1FD_A954:
    RTS                         ; A954
    .incbin "baserom.bin", $3FA955, $04AF   ; 0% read by CPU
StartNextLevel:
; $05CD += 1, JumpTableA on it: level settings $05CF/$05CE, SetStateMajor $20
    LDA $05CD                   ; AE04
    CLC                         ; AE07
    ADC #$01                    ; AE08
    STA $05CD                   ; AE0A
    AND #$07                    ; AE0D
    JSR JumpTableA              ; AE0F
    .word B1FD_AE1E             ; AE12
    .word B1FD_AE1F             ; AE14
    .word B1FD_AE2F             ; AE16
    .word B1FD_AE3F             ; AE18
    .word B1FD_AE4F             ; AE1A
    .word B1FD_AE5F             ; AE1C
B1FD_AE1E:
    RTS                         ; AE1E
B1FD_AE1F:
    LDA #$04                    ; AE1F
    STA $05CF                   ; AE21
    LDA #$07                    ; AE24
    STA $05CE                   ; AE26
    LDA #$20                    ; AE29
    JSR SetStateMajor           ; AE2B
    RTS                         ; AE2E
B1FD_AE2F:
    LDA #$03                    ; AE2F
    STA $05CF                   ; AE31
    LDA #$05                    ; AE34
    STA $05CE                   ; AE36
    LDA #$20                    ; AE39
    JSR SetStateMajor           ; AE3B
    RTS                         ; AE3E
B1FD_AE3F:
    LDA #$03                    ; AE3F
    STA $05CF                   ; AE41
    LDA #$03                    ; AE44
    STA $05CE                   ; AE46
    LDA #$20                    ; AE49
    JSR SetStateMajor           ; AE4B
    RTS                         ; AE4E
B1FD_AE4F:
    LDA #$03                    ; AE4F
    STA $05CF                   ; AE51
    LDA #$00                    ; AE54
    STA $05CE                   ; AE56
    LDA #$20                    ; AE59
    JSR SetStateMajor           ; AE5B
    RTS                         ; AE5E
B1FD_AE5F:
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
    .word B1FD_B1D7             ; B1CF
    .word B1FD_B1FA             ; B1D1
    .word B1FD_B21C             ; B1D3
    .word B1FD_B23E             ; B1D5
B1FD_B1D7:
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
B1FD_B1FA:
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
B1FD_B21C:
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
B1FD_B23E:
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
    .byte $AD,$84,$05,$CD,$92,$05,$B0,$04,$20,$13,$B4,$60
B1FD_B3F6:
    LDA $05AF                   ; B3F6
    CLC                         ; B3F9
    ADC #$01                    ; B3FA
    STA $05AF                   ; B3FC
    LDA $05AF                   ; B3FF
    CMP #$04                    ; B402
    BCC B1FD_B40F               ; B404
    .byte $A9,$00,$8D,$AF,$05,$8D,$8D,$05,$60
B1FD_B40F:
    JMP B1FD_B349               ; B40F
    .byte $60,$AD,$8D,$05,$0A,$A8,$B9,$95,$B4,$A8,$B9,$9D,$05,$CD,$83,$05
    .byte $B0,$D2,$AD,$8D,$05,$0A,$A8,$B9,$95,$B4,$A8,$B9,$98,$05,$CD,$84
    .byte $05,$B0,$C1,$20,$C4,$B4,$AD,$8D,$05,$0A,$A8,$B9,$A4,$B4,$A8,$A9
    .byte $00,$99,$9D,$05,$AD,$8D,$05,$0A,$A8,$B9,$A4,$B4,$A8,$A9,$00,$99
    .byte $98,$05,$AD,$8D,$05,$0A,$A8,$B9,$A5,$B4,$A8,$A9,$00,$99,$AB,$05
    .byte $AD,$8D,$05,$0A,$A8,$B9,$A5,$B4,$8D,$85,$05,$AD,$8D,$05,$0A,$A8
    .byte $B9,$A5,$B4,$A8,$A9,$00,$99,$A2,$05,$A9,$00,$8D,$AF,$05,$20,$C2
    .byte $B1,$60
B1FD_B484:
    .byte $10
B1FD_B485:
    .byte $40,$10,$30,$10,$30,$10,$20,$40,$10,$30,$10,$30,$10,$20,$10
B1FD_B494:
    .byte $01
B1FD_B495:
    .byte $01,$02,$02,$03,$03,$04,$04,$01,$01,$02,$02,$03,$03,$04,$04,$01
B1FD_B4A5:
    .byte $00,$02,$01,$03,$02,$04,$03,$01,$00,$02,$01,$03,$02,$04,$03,$00
B1FD_B4B5:
    .byte $00,$00,$01,$00,$02,$00,$03,$00,$04,$00,$05,$00,$06,$00,$07,$AD
    .byte $8D,$05,$C9,$04,$90,$0D,$AD,$8D,$05,$38,$E9,$03,$8D,$AF,$05,$20
    .byte $E5,$B4,$60,$AD,$8D,$05,$18,$69,$01,$8D,$AF,$05,$20,$E5,$B4,$60
    .byte $AC,$AF,$05,$B9,$98,$05,$4A,$4A,$4A,$4A,$4A,$85,$03,$AC,$AF,$05
    .byte $B9,$98,$05,$4A,$29,$0F,$0A,$0A,$0A,$0A,$8D,$92,$05,$AC,$AF,$05
    .byte $B9,$9D,$05,$4A,$4A,$8D,$91,$05,$AD,$91,$05,$18,$6D,$92,$05,$85
    .byte $02,$AD,$8D,$05,$0A,$A8,$B9,$37,$B5,$85,$06,$AD,$8D,$05,$0A,$A8
    .byte $B9,$36,$B5,$85,$07,$A9,$A0,$85,$04,$A9,$0A,$85,$05,$20,$20,$C4
    .byte $60,$02,$08,$02,$06,$02,$06,$02,$04,$08,$02,$06,$02,$06,$02,$04
    .byte $02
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
    .incbin "baserom.bin", $3FB5A5, $0909   ; 0% read by CPU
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
