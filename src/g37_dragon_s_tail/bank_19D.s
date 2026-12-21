; Dragon's Tail -- bank $19D, file $33A000-$33BFFF, CPU $A000-$BFFF
; code 499 bytes, CPU data 5305, graphics 0, untouched 2414
.segment "BANK_19D"

    .incbin "baserom.bin", $33A000, $1801   ; 83% read by CPU
B19D_B801:
    .addr B19D_B815             ; B801
    .addr B19D_B846             ; B803
    .addr B19D_B97E             ; B805
    .addr B19D_BA2C             ; B807
; data region $33B809-$33B814 (table): bank 19D: object type table: EVTCVTFun (fixed bank) reads $B801 + type * 2 with the object's bank at $A000; 10 words, up to the first per-type table at $B815
    .addr B19D_BB15             ; B809
    .addr B19D_BB25             ; B80B
    .addr B19D_BC02             ; B80D
    .addr B19D_BC53             ; B80F
    .addr B19D_BCA4             ; B811
    .addr B19D_BE79             ; B813
B19D_B815:
    .addr B19D_B817             ; B815
B19D_B817:
    .addr B19D_B819             ; B817
B19D_B819:
    .addr B19D_B81B             ; B819
B19D_B81B:
    .addr B19D_B826             ; B81B
    .byte $10,$03,$00,$00,$00,$00,$00,$01,$02
B19D_B826:
    LDA Crashed                 ; B826
    CMP #$01                    ; B829
    BNE B19D_B831               ; B82B
    JSR ClearObject             ; B82D
    RTS                         ; B830
B19D_B831:
    LDA ObjMoveMask,X           ; B831
    ORA #$80                    ; B834
    STA ObjMoveMask,X           ; B836
    LDA FlameList+1             ; B839
    STA ObjDispY,X              ; B83C
    LDA FlameList               ; B83F
    STA ObjDispX,X              ; B842
    RTS                         ; B845
B19D_B846:
; data region $33B846-$33B846 (table): bank 19D $B846: first byte of the table of object type 1 (low byte of its word $B848, the list for animation set 0); it is reached through the word $B846 at $B803 and read by LDA ($02),Y at $E95A (Y = 0) in EVTCVTFun (bank 19F) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $B845 sets it too; the bytes after it are read in the recordings
    .addr B19D_B848             ; B846
B19D_B848:
    .addr B19D_B84A             ; B848
B19D_B84A:
    .addr B19D_B84C             ; B84A
B19D_B84C:
    .addr B19D_B857             ; B84C
    .byte $05,$03,$00,$00,$00,$00,$07,$08,$09
B19D_B857:
    LDA #$00                    ; B857
    STA DrawDragonOn            ; B859
    LDA #$19                    ; B85C
    STA SndRequest              ; B85E
    LDA CrashSegment            ; B861
    ASL A                       ; B864
    TAY                         ; B865
    LDA SegmentPos+1,Y          ; B866
    STA EraseY                  ; B869
    LDA SegmentPos,Y            ; B86C
    STA EraseX                  ; B86F
    JSR EraseSegmentTile        ; B872
    JSR CheckObjectAnimEnd      ; B875
    BNE B19D_B883               ; B878
    LDA CrashSegment            ; B87A
    CLC                         ; B87D
    ADC #$01                    ; B87E
    STA CrashSegment            ; B880
B19D_B883:
    LDA CrashSegment            ; B883
    ASL A                       ; B886
    TAY                         ; B887
    LDA SegmentPos,Y            ; B888
    CMP #$FF                    ; B88B
    BEQ B19D_B8A4               ; B88D
    LDA ObjMoveMask,X           ; B88F
    ORA #$80                    ; B892
    STA ObjMoveMask,X           ; B894
    LDA SegmentPos+1,Y          ; B897
    STA ObjDispY,X              ; B89A
    LDA SegmentPos,Y            ; B89D
    STA ObjDispX,X              ; B8A0
    RTS                         ; B8A3
B19D_B8A4:
    JSR ClearObject             ; B8A4
    JSR SpawnObjectType2        ; B8A7
    RTS                         ; B8AA
; data region $33B8AB-$33B8AB (unused): bank 19D $B8AB: a lone RTS right after the RTS at $B8AA: nothing reaches it (it does not end the code before it, and no JSR/JMP operand, branch, pointer word or lo/hi immediate pair in banks 198-19F gives $B8AB); the read flag in the log is only the discarded read after the RTS at $B8AA; the bytes after it are decoded as code
    .byte $60
EraseSegmentTile:
; queues a 1x1 blank stage block at the screen address of $05BC/$05BD
    LDA #$02                    ; B8AC
    STA $04                     ; B8AE
    LDA #$00                    ; B8B0
    STA $05                     ; B8B2
    LDA #$01                    ; B8B4
    STA $06                     ; B8B6
    LDA #$01                    ; B8B8
    STA $07                     ; B8BA
    LDA EraseX                  ; B8BC
    LSR A                       ; B8BF
    LSR A                       ; B8C0
    LSR A                       ; B8C1
    STA TileCol                 ; B8C2
    LDA EraseY                  ; B8C5
    LSR A                       ; B8C8
    LSR A                       ; B8C9
    LSR A                       ; B8CA
    STA TileRow                 ; B8CB
    LDA TileRow                 ; B8CE
    STA MultiplyCount           ; B8D1
    LDA #$40                    ; B8D4
    STA Multiplicand            ; B8D6
    JSR MultiplyByAdding        ; B8D9
    LDA Product                 ; B8DC
    CLC                         ; B8DF
    ADC TileCol                 ; B8E0
    STA Product                 ; B8E3
    LDA Product+1               ; B8E6
    ADC #$00                    ; B8E9
    STA Product+1               ; B8EB
    LDA Product                 ; B8EE
    CLC                         ; B8F1
    ADC TileCol                 ; B8F2
    STA Product                 ; B8F5
    LDA Product+1               ; B8F8
    ADC #$00                    ; B8FB
    STA Product+1               ; B8FD
B19D_B900:
    LDA Product                 ; B900
    STA $02                     ; B903
    LDA Product+1               ; B905
    STA $03                     ; B908
    JSR QueueScreenBlockX2      ; B90A
    RTS                         ; B90D
SpawnObjectType2:
; object type 2 at ($60,$10) in slots 1-3; its path index $05C0 = 0
    LDA #$00                    ; B90E
    STA EndObjStep              ; B910
    LDA #$02                    ; B913
    STA SpawnType               ; B915
    LDA #$60                    ; B918
    STA EndObjX                 ; B91A
    LDA #$10                    ; B91D
    STA EndObjY                 ; B91F
    LDA #$00                    ; B922
    STA SpawnAction             ; B924
    LDA #$00                    ; B927
    STA SpawnAnimSet            ; B929
    LDA #$00                    ; B92C
    STA SpawnAngle              ; B92E
    LDA EndObjY                 ; B931
    STA SpawnY                  ; B934
    LDA #$00                    ; B937
    STA SpawnYHi                ; B939
    LDA EndObjX                 ; B93C
    STA SpawnX                  ; B93F
    LDA #$00                    ; B942
    STA SpawnXHi                ; B944
    LDA #$03                    ; B947
    STA SpawnHitClass           ; B949
    LDA #$00                    ; B94C
    STA SpawnFlags              ; B94E
    LDA #$FF                    ; B951
    STA SpawnHealth             ; B953
    LDA #$00                    ; B956
    STA SpawnDamage             ; B958
    LDA #$0A                    ; B95B
    STA SpawnProBank            ; B95D
    LDA #$0C                    ; B960
    STA SpawnFrameBank          ; B962
    LDA #$01                    ; B965
    STA SpawnSpriteAttr         ; B967
    LDA #$00                    ; B96A
    STA SpawnByte15             ; B96C
    LDA #$02                    ; B96F
    STA $04                     ; B971
    LDA #$05                    ; B973
    STA $05                     ; B975
    JSR EmptyStub               ; B977
    JSR SpawnObjectSlots1to3    ; B97A
    RTS                         ; B97D
B19D_B97E:
; data region $33B97E-$33B97E (table): bank 19D $B97E: first byte of the table of object type 2 (low byte of its word $B980, the list for animation set 0); it is reached through the word $B97E at $B805 and read by LDA ($02),Y at $E95A (Y = 0) in EVTCVTFun (bank 19F) when such an object is converted; the bytes after it have real read flags, so this byte was read on the same pass; the read flag in the log is no evidence by itself, since the discarded read after the RTS at $B97D sets it too; the bytes after it are read in the recordings
    .addr B19D_B980             ; B97E
B19D_B980:
    .addr B19D_B982             ; B980
B19D_B982:
    .addr B19D_B984             ; B982
B19D_B984:
    .addr B19D_B98D             ; B984
    .byte $03,$01,$00,$00,$00,$00,$0A
B19D_B98D:
    JSR CheckObjectAnimEnd      ; B98D
    BNE B19D_B9AF               ; B990
    LDA EndObjStep              ; B992
    TAY                         ; B995
    LDA B19D_B9D2,Y             ; B996
    CMP #$FF                    ; B999
    BEQ B19D_B9C4               ; B99B
    STA EndObjY                 ; B99D
    LDA EndObjStep              ; B9A0
    CLC                         ; B9A3
    ADC #$01                    ; B9A4
    STA EndObjStep              ; B9A6
    LDA B19D_B9FF,Y             ; B9A9
    STA ObjAnimTicks,X          ; B9AC
B19D_B9AF:
    LDA ObjMoveMask,X           ; B9AF
    ORA #$80                    ; B9B2
    STA ObjMoveMask,X           ; B9B4
    LDA EndObjY                 ; B9B7
    STA ObjDispY,X              ; B9BA
    LDA EndObjX                 ; B9BD
    STA ObjDispX,X              ; B9C0
    RTS                         ; B9C3
B19D_B9C4:
    LDA #$20                    ; B9C4
    JSR SetStateMajor           ; B9C6
    LDA #$FE                    ; B9C9
    STA SndRequest              ; B9CB
    JSR ClearObject             ; B9CE
    RTS                         ; B9D1
B19D_B9D2:
; data region $33B9D2-$33B9D2 (table): bank 19D $B9D2: entry 0 ($18) of the Y list at $B9D2 (44 values and a $FF end mark) of the end-of-game object (type 2), read by LDA $B9D2,Y at $B996 in its handler $B98D with Y = the step $05C0: set to 0 when the object is spawned (STA at $B910) and raised by one after each read ($B9A0-$B9A6), so the first step reads this entry (the entries after it have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $B9D1 sets it too; the bytes after it are read in the recordings
    .byte $18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$70,$68,$60,$58
    .byte $64,$68,$6C,$70,$70,$6C,$68,$64,$6A,$6C,$6E,$70,$70,$6E,$6C,$6A
    .byte $6D,$6E,$6F,$70,$70,$6F,$6F,$70,$70,$6F,$6F,$70,$FF
B19D_B9FF:
    .byte $04,$04,$04,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01
; data region $33BA2B-$33BA2B (unused): $FF end mark of the 44-entry tick list $B9FF, never read: the end-object handler reads $B9FF,Y at $B9A9 only after $B9D2,Y passed CMP #$FF at $B999, and $B9D2 has its $FF at index 44 ($B9FE), so Y stays 0-43
    .byte $FF
B19D_BA2C:
    .addr B19D_BA2E             ; BA2C
B19D_BA2E:
    .addr B19D_BA30             ; BA2E
B19D_BA30:
    .addr B19D_BA36             ; BA30
    .addr B19D_BA90             ; BA32
; data region $33BA34-$33BA35 (table): bank 19D: object action table at $BA30 (type 3): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BABB             ; BA34
B19D_BA36:
    .addr B19D_BA3F             ; BA36
    .byte $04,$01,$00,$00,$00,$00,$0C
B19D_BA3F:
    JSR CheckObjectAnimEnd      ; BA3F
    BNE B19D_BA61               ; BA42
    LDA PauseObjStep            ; BA44
    TAY                         ; BA47
    LDA B19D_BA86,Y             ; BA48
    CMP #$FF                    ; BA4B
    BEQ B19D_BA76               ; BA4D
    STA PauseObjX               ; BA4F
    LDA PauseObjStep            ; BA52
    CLC                         ; BA55
    ADC #$01                    ; BA56
    STA PauseObjStep            ; BA58
    LDA B19D_BA8B,Y             ; BA5B
    STA ObjAnimTicks,X          ; BA5E
B19D_BA61:
    LDA ObjMoveMask,X           ; BA61
    ORA #$80                    ; BA64
    STA ObjMoveMask,X           ; BA66
    LDA PauseObjY               ; BA69
    STA ObjDispY,X              ; BA6C
    LDA PauseObjX               ; BA6F
    STA ObjDispX,X              ; BA72
    RTS                         ; BA75
B19D_BA76:
    LDA #$01                    ; BA76
    STA ObjAction,X             ; BA78
    LDA ObjConvert,X            ; BA7B
    AND #$8F                    ; BA7E
    ORA #$80                    ; BA80
    STA ObjConvert,X            ; BA82
    RTS                         ; BA85
B19D_BA86:
; data region $33BA86-$33BA86 (table): bank 19D $BA86: entry 0 ($CC) of the X list at $BA86 ($CC, $B8, $7C, $70 and a $FF end mark) of the pause object (type 3), read by LDA $BA86,Y at $BA48 in its handler $BA3F with Y = the step $05C3: set to 0 when the object is spawned (STA at $CE73) and raised by one after each read ($BA52-$BA58), so the first step reads this entry (entries 1-4 have real read flags); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $BA85 sets it too; the bytes after it are read in the recordings
    .byte $CC,$B8,$7C,$70,$FF
B19D_BA8B:
    .byte $02,$02,$01,$01
; data region $33BA8F-$33BA8F (unused): $FF end mark of the tick list $BA8B, never read: the pause-object handler reads $BA8B,Y at $BA5B only after $BA86,Y passed CMP #$FF at $BA4B, and $BA86 has its $FF at index 4, so Y stays 0-3
    .byte $FF
B19D_BA90:
    .addr B19D_BA9A             ; BA90
    .byte $10,$02,$00,$00,$00,$00,$0C,$0D
B19D_BA9A:
    LDA PadPressed              ; BA9A
    AND #$10                    ; BA9C
    BEQ B19D_BABA               ; BA9E
    LDA #$20                    ; BAA0
    STA SndRequest              ; BAA2
    LDA #$00                    ; BAA5
    STA PauseObjStep            ; BAA7
    LDA #$02                    ; BAAA
    STA ObjAction,X             ; BAAC
    LDA ObjConvert,X            ; BAAF
    AND #$8F                    ; BAB2
    ORA #$80                    ; BAB4
    STA ObjConvert,X            ; BAB6
    RTS                         ; BAB9
B19D_BABA:
    RTS                         ; BABA
B19D_BABB:
; data region $33BABB-$33BABB (table): bank 19D $BABB: first byte of the action record at $BABB of object type 3 (the pause object): low byte of its handler word $BAC4. The record is entry 2 (word $BABB at $BA34) of the type's action table $BA30; action 2 is set by the handler of action 1 (LDA #$02 / STA ObjAction,X at $BAAA) when Start is pressed (PadPressed AND #$10 at $BA9A, BEQ $BABA at $BA9E not taken), and EVTCVTFun then reads this byte with LDA ($04),Y at $E98C (bank 19F, Y = 0) into the handler pointer; no recording takes that path (the record bytes after it have no read flag): the read flag in the log is only the discarded read after the RTS at $BABA; the rest of the record is noted at $BABC
    .addr B19D_BAC4             ; BABB
    .byte $04,$01,$00,$00,$00,$00,$0C
B19D_BAC4:
; data region $33BAC4-$33BB08 (code): bank 19D $BAC4-$BB09: run handler $BAC4 of object action record $BABB (type 3, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$D0,$ED,$D0,$1D,$AD,$C3,$05,$A8,$B9,$09,$BB,$C9,$FF,$F0,$27
    .byte $8D,$C1,$05,$AD,$C3,$05,$18,$69,$01,$8D,$C3,$05,$B9,$0F,$BB,$9D
    .byte $38,$06,$BD,$64,$06,$09,$80,$9D,$64,$06,$AD,$C2,$05,$9D,$24,$06
    .byte $AD,$C1,$05,$9D,$28,$06,$60,$A9,$42,$20,$5E,$E1,$20,$FB,$E9,$A9
    .byte $01,$8D,$B2,$05,$60
; data region $33BB09-$33BB0E (table): bank 19D: list read at $BACD (run handler $BAC4, type 3) with Y = $05C3 counting up until the $FF entry (index 5)
    .byte $60,$40,$20,$10,$00,$FF
; data region $33BB0F-$33BB13 (table): bank 19D: list read at $BAE0 with the same Y as $BB09 (indices 0-4, before $BB09 reaches $FF)
    .byte $02,$02,$01,$01,$01
; data region $33BB14-$33BB14 (unused): $FF end mark of the list $BB0F, never read: the handler at $BAC4 reads $BB0F,Y only after $BB09,Y passed CMP #$FF, and $BB09 has its $FF at index 5, so Y stays 0-4
    .byte $FF
B19D_BB15:
; data region $33BB15-$33BB16 (table): bank 19D: per-type table of type 4 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BB17             ; BB15
B19D_BB17:
; data region $33BB17-$33BB18 (table): bank 19D: object state table at $BB17 (reached from type 4): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BB19             ; BB17
B19D_BB19:
; data region $33BB19-$33BB1A (table): bank 19D: object action table at $BB19 (type 4): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BB1B             ; BB19
B19D_BB1B:
; data region $33BB1B-$33BB23 (table): bank 19D: object action record at $BB1B (type 4): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BB24             ; BB1B
    .byte $10,$01,$00,$00,$00,$00,$06
B19D_BB24:
; data region $33BB24-$33BB24 (code): bank 19D $BB24-$BB25: run handler $BB24 of object action record $BB1B (type 4, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $60
B19D_BB25:
; data region $33BB25-$33BB26 (table): bank 19D: per-type table of type 5 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BB27             ; BB25
B19D_BB27:
; data region $33BB27-$33BB28 (table): bank 19D: object state table at $BB27 (reached from type 5): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BB29             ; BB27
B19D_BB29:
; data region $33BB29-$33BB2A (table): bank 19D: object action table at $BB29 (type 5): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BB2B             ; BB29
B19D_BB2B:
; data region $33BB2B-$33BB33 (table): bank 19D: object action record at $BB2B (type 5): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BB34             ; BB2B
    .byte $03,$01,$00,$00,$00,$00,$03
B19D_BB34:
; data region $33BB34-$33BB83 (code): bank 19D $BB34-$BB84: run handler $BB34 of object action record $BB2B (type 5, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$B4,$05,$C9,$00,$D0,$07,$20,$FB,$E9,$20,$2E,$BE,$60,$20,$D0
    .byte $ED,$D0,$27,$AD,$CB,$05,$C9,$01,$D0,$03,$20,$F0,$BC,$AD,$CB,$05
    .byte $A8,$B9,$84,$BB,$C9,$FF,$F0,$27,$8D,$CA,$05,$AD,$CB,$05,$18,$69
    .byte $01,$8D,$CB,$05,$B9,$C3,$BB,$9D,$38,$06,$BD,$64,$06,$09,$80,$9D
    .byte $64,$06,$AD,$CA,$05,$9D,$24,$06,$AD,$C9,$05,$9D,$28,$06,$60,$60
; data region $33BB84-$33BBC2 (table): bank 19D: list read at $BB55/$BC24/$BC75/$BCBC (run handlers of types 5-8) with Y = $05CB counting up until the $FF entry (index $3E)
    .byte $20,$30,$40,$50,$60,$70,$60,$50,$40,$30,$20,$30,$40,$50,$60,$70
    .byte $60,$50,$40,$30,$40,$50,$60,$70,$68,$60,$58,$50,$58,$60,$68,$70
    .byte $68,$64,$60,$5C,$60,$64,$68,$70,$6C,$68,$64,$68,$6C,$70,$6E,$6C
    .byte $6A,$6C,$6E,$70,$6F,$6E,$6D,$6E,$6F,$70,$6F,$6E,$6F,$70,$FF
; data region $33BBC3-$33BC00 (table): bank 19D: list read at $BB68/$BC37/$BC88/$BCCF with the same Y as $BB84 (indices 0-$3D)
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
; data region $33BC01-$33BC01 (unused): $FF end mark of the list $BBC3, never read: the type 5-8 handlers read $BBC3,Y only after $BB84,Y passed CMP #$FF, and $BB84 has its $FF at index $3E, so Y stays 0-$3D
    .byte $FF
B19D_BC02:
; data region $33BC02-$33BC03 (table): bank 19D: per-type table of type 6 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BC04             ; BC02
B19D_BC04:
; data region $33BC04-$33BC05 (table): bank 19D: object state table at $BC04 (reached from type 6): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BC06             ; BC04
B19D_BC06:
; data region $33BC06-$33BC07 (table): bank 19D: object action table at $BC06 (type 6): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BC08             ; BC06
B19D_BC08:
; data region $33BC08-$33BC10 (table): bank 19D: object action record at $BC08 (type 6): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BC11             ; BC08
    .byte $03,$01,$00,$00,$00,$00,$04
B19D_BC11:
; data region $33BC11-$33BC52 (code): bank 19D $BC11-$BC53: run handler $BC11 of object action record $BC08 (type 6, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$D0,$ED,$D0,$27,$AD,$CE,$05,$C9,$02,$D0,$03,$20,$5A,$BD,$AD
    .byte $CE,$05,$A8,$B9,$84,$BB,$C9,$FF,$F0,$27,$8D,$CD,$05,$AD,$CE,$05
    .byte $18,$69,$01,$8D,$CE,$05,$B9,$C3,$BB,$9D,$38,$06,$BD,$64,$06,$09
    .byte $80,$9D,$64,$06,$AD,$CD,$05,$9D,$24,$06,$AD,$CC,$05,$9D,$28,$06
    .byte $60,$60
B19D_BC53:
; data region $33BC53-$33BC54 (table): bank 19D: per-type table of type 7 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BC55             ; BC53
B19D_BC55:
; data region $33BC55-$33BC56 (table): bank 19D: object state table at $BC55 (reached from type 7): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BC57             ; BC55
B19D_BC57:
; data region $33BC57-$33BC58 (table): bank 19D: object action table at $BC57 (type 7): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BC59             ; BC57
B19D_BC59:
; data region $33BC59-$33BC61 (table): bank 19D: object action record at $BC59 (type 7): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BC62             ; BC59
    .byte $03,$01,$00,$00,$00,$00,$05
B19D_BC62:
; data region $33BC62-$33BCA3 (code): bank 19D $BC62-$BCA4: run handler $BC62 of object action record $BC59 (type 7, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$D0,$ED,$D0,$27,$AD,$D1,$05,$C9,$03,$D0,$03,$20,$C4,$BD,$AD
    .byte $D1,$05,$A8,$B9,$84,$BB,$C9,$FF,$F0,$27,$8D,$D0,$05,$AD,$D1,$05
    .byte $18,$69,$01,$8D,$D1,$05,$B9,$C3,$BB,$9D,$38,$06,$BD,$64,$06,$09
    .byte $80,$9D,$64,$06,$AD,$D0,$05,$9D,$24,$06,$AD,$CF,$05,$9D,$28,$06
    .byte $60,$60
B19D_BCA4:
; data region $33BCA4-$33BCA5 (table): bank 19D: per-type table of type 8 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BCA6             ; BCA4
B19D_BCA6:
; data region $33BCA6-$33BCA7 (table): bank 19D: object state table at $BCA6 (reached from type 8): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BCA8             ; BCA6
B19D_BCA8:
; data region $33BCA8-$33BCA9 (table): bank 19D: object action table at $BCA8 (type 8): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BCAA             ; BCA8
B19D_BCAA:
; data region $33BCAA-$33BCB2 (table): bank 19D: object action record at $BCAA (type 8): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BCB3             ; BCAA
    .byte $03,$01,$00,$00,$00,$00,$05
B19D_BCB3:
; data region $33BCB3-$33BE78 (code): bank 19D $BCB3-$BE79: run handler $BCB3 of object action record $BCAA (type 8, bank 19D object tables), called through JMP ($0004) in EVTRunFun; run handler $BB34 of object action record $BB2B (type 5, bank 19D object tables), called through JMP ($0004) in EVTRunFun; run handler $BC11 of object action record $BC08 (type 6, bank 19D object tables), called through JMP ($0004) in EVTRunFun; run handler $BC62 of object action record $BC59 (type 7, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$D0,$ED,$D0,$1D,$AD,$D4,$05,$A8,$B9,$84,$BB,$C9,$FF,$F0,$27
    .byte $8D,$D3,$05,$AD,$D4,$05,$18,$69,$01,$8D,$D4,$05,$B9,$C3,$BB,$9D
    .byte $38,$06,$BD,$64,$06,$09,$80,$9D,$64,$06,$AD,$D3,$05,$9D,$24,$06
    .byte $AD,$D2,$05,$9D,$28,$06,$60,$A9,$40,$20,$5E,$E1,$60,$A9,$06,$8D
    .byte $02,$05,$A9,$00,$8D,$03,$05,$A9,$00,$8D,$04,$05,$A9,$00,$8D,$05
    .byte $05,$A9,$00,$8D,$CE,$05,$A9,$10,$8D,$CD,$05,$8D,$06,$05,$A9,$00
    .byte $8D,$07,$05,$A9,$78,$8D,$CC,$05,$8D,$08,$05,$A9,$00,$8D,$09,$05
    .byte $A9,$07,$8D,$0A,$05,$A9,$00,$8D,$0B,$05,$A9,$FF,$8D,$0C,$05,$A9
    .byte $00,$8D,$0D,$05,$A9,$0A,$8D,$0E,$05,$A9,$0C,$8D,$0F,$05,$A9,$22
    .byte $8D,$10,$05,$A9,$00,$8D,$11,$05,$A9,$02,$85,$04,$A9,$05,$85,$05
    .byte $20,$F8,$ED,$20,$FE,$EC,$60,$A9,$07,$8D,$02,$05,$A9,$00,$8D,$03
    .byte $05,$A9,$00,$8D,$04,$05,$A9,$00,$8D,$05,$05,$A9,$00,$8D,$D1,$05
    .byte $A9,$10,$8D,$D0,$05,$8D,$06,$05,$A9,$00,$8D,$07,$05,$A9,$88,$8D
    .byte $CF,$05,$8D,$08,$05,$A9,$00,$8D,$09,$05,$A9,$07,$8D,$0A,$05,$A9
    .byte $00,$8D,$0B,$05,$A9,$FF,$8D,$0C,$05,$A9,$00,$8D,$0D,$05,$A9,$0A
    .byte $8D,$0E,$05,$A9,$0C,$8D,$0F,$05,$A9,$22,$8D,$10,$05,$A9,$00,$8D
    .byte $11,$05,$A9,$02,$85,$04,$A9,$05,$85,$05,$20,$F8,$ED,$20,$FE,$EC
    .byte $60,$A9,$08,$8D,$02,$05,$A9,$00,$8D,$03,$05,$A9,$00,$8D,$04,$05
    .byte $A9,$00,$8D,$05,$05,$A9,$00,$8D,$D4,$05,$A9,$10,$8D,$D3,$05,$8D
    .byte $06,$05,$A9,$00,$8D,$07,$05,$A9,$98,$8D,$D2,$05,$8D,$08,$05,$A9
    .byte $00,$8D,$09,$05,$A9,$07,$8D,$0A,$05,$A9,$00,$8D,$0B,$05,$A9,$FF
    .byte $8D,$0C,$05,$A9,$00,$8D,$0D,$05,$A9,$0A,$8D,$0E,$05,$A9,$0C,$8D
    .byte $0F,$05,$A9,$22,$8D,$10,$05,$A9,$00,$8D,$11,$05,$A9,$02,$85,$04
    .byte $A9,$05,$85,$05,$20,$F8,$ED,$20,$FE,$EC,$60,$A9,$09,$8D,$02,$05
    .byte $A9,$00,$8D,$03,$05,$A9,$00,$8D,$04,$05,$A9,$00,$8D,$05,$05,$A9
    .byte $00,$8D,$0A,$05,$A9,$00,$8D,$0B,$05,$A9,$FF,$8D,$0C,$05,$A9,$00
    .byte $8D,$0D,$05,$A9,$0A,$8D,$0E,$05,$A9,$0C,$8D,$0F,$05,$A9,$68,$8D
    .byte $10,$05,$A9,$00,$8D,$11,$05,$A9,$02,$85,$04,$A9,$05,$85,$05,$20
    .byte $F8,$ED,$20,$FE,$EC,$60
B19D_BE79:
; data region $33BE79-$33BE7A (table): bank 19D: per-type table of type 9 (type table): words indexed by ($0820 & $F0) >> 3 in EVTCVTFun
    .addr B19D_BE7B             ; BE79
B19D_BE7B:
; data region $33BE7B-$33BE7C (table): bank 19D: object state table at $BE7B (reached from type 9): words indexed by ($0820 & $0F) * 2 in EVTCVTFun
    .addr B19D_BE7D             ; BE7B
B19D_BE7D:
; data region $33BE7D-$33BE7E (table): bank 19D: object action table at $BE7D (type 9): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B19D_BE7F             ; BE7D
B19D_BE7F:
; data region $33BE7F-$33BE8A (table): bank 19D: object action record at $BE7F (type 9): run handler word (to $0A20/$0A30), frame delay, frame count 4 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B19D_BE8B             ; BE7F
    .byte $60,$04,$00,$00,$00,$00,$0B,$0B,$0B,$0B
B19D_BE8B:
; data region $33BE8B-$33BEA8 (code): bank 19D $BE8B-$BEA9: run handler $BE8B of object action record $BE7F (type 9, bank 19D object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$D0,$ED,$D0,$06,$A9,$40,$20,$5E,$E1,$60,$BD,$64,$06,$09,$80
    .byte $9D,$64,$06,$A9,$70,$9D,$24,$06,$A9,$90,$9D,$28,$06,$60
; data region $33BEA9-$33BEA9 (unused): a lone RTS after the RTS that ends run handler $BE8B ($BEA8), before the $00 fill: no branch, call or word reaches $BEA9 (the bytes $A9 $BE at $F8DB are LDA #<$FABE and the next opcode)
    .byte $60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00
