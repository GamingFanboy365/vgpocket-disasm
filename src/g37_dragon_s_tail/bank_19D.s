; Dragon's Tail -- bank $19D, file $33A000-$33BFFF, CPU $A000-$BFFF
; code 1265 bytes, CPU data 5520, graphics 0, untouched 1520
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
    JSR CheckObjectAnimEnd      ; BAC4
    BNE B19D_BAE6               ; BAC7
    LDA PauseObjStep            ; BAC9
    TAY                         ; BACC
    LDA B19D_BB09,Y             ; BACD
    CMP #$FF                    ; BAD0
    BEQ B19D_BAFB               ; BAD2
    STA PauseObjX               ; BAD4
    LDA PauseObjStep            ; BAD7
    CLC                         ; BADA
    ADC #$01                    ; BADB
    STA PauseObjStep            ; BADD
    LDA B19D_BB0F,Y             ; BAE0
    STA ObjAnimTicks,X          ; BAE3
B19D_BAE6:
    LDA ObjMoveMask,X           ; BAE6
    ORA #$80                    ; BAE9
    STA ObjMoveMask,X           ; BAEB
    LDA PauseObjY               ; BAEE
    STA ObjDispY,X              ; BAF1
    LDA PauseObjX               ; BAF4
    STA ObjDispX,X              ; BAF7
    RTS                         ; BAFA
B19D_BAFB:
    LDA #$42                    ; BAFB
    JSR SetStateMajor           ; BAFD
    JSR ClearObject             ; BB00
    LDA #$01                    ; BB03
    STA DrawDragonOn            ; BB05
    RTS                         ; BB08
B19D_BB09:
; data region $33BB09-$33BB0E (table): bank 19D: list read at $BACD (run handler $BAC4, type 3) with Y = $05C3 counting up until the $FF entry (index 5)
    .byte $60,$40,$20,$10,$00,$FF
B19D_BB0F:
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
    RTS                         ; BB24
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
    LDA StageIndex              ; BB34
    CMP #$00                    ; BB37
    BNE B19D_BB42               ; BB39
    JSR ClearObject             ; BB3B
    JSR SpawnAllStagesClearObject; BB3E
    RTS                         ; BB41
B19D_BB42:
    JSR CheckObjectAnimEnd      ; BB42
    BNE B19D_BB6E               ; BB45
    LDA PassLetter1Step         ; BB47
    CMP #$01                    ; BB4A
    BNE B19D_BB51               ; BB4C
    JSR SpawnPassLetter2        ; BB4E
B19D_BB51:
    LDA PassLetter1Step         ; BB51
    TAY                         ; BB54
    LDA B19D_BB84,Y             ; BB55
    CMP #$FF                    ; BB58
    BEQ B19D_BB83               ; BB5A
    STA PassLetter1Y            ; BB5C
    LDA PassLetter1Step         ; BB5F
    CLC                         ; BB62
    ADC #$01                    ; BB63
    STA PassLetter1Step         ; BB65
    LDA B19D_BBC3,Y             ; BB68
    STA ObjAnimTicks,X          ; BB6B
B19D_BB6E:
    LDA ObjMoveMask,X           ; BB6E
    ORA #$80                    ; BB71
    STA ObjMoveMask,X           ; BB73
    LDA PassLetter1Y            ; BB76
    STA ObjDispY,X              ; BB79
    LDA PassLetter1X            ; BB7C
    STA ObjDispX,X              ; BB7F
    RTS                         ; BB82
B19D_BB83:
    RTS                         ; BB83
B19D_BB84:
; data region $33BB84-$33BBC2 (table): bank 19D: list read at $BB55/$BC24/$BC75/$BCBC (run handlers of types 5-8) with Y = $05CB counting up until the $FF entry (index $3E)
    .byte $20,$30,$40,$50,$60,$70,$60,$50,$40,$30,$20,$30,$40,$50,$60,$70
    .byte $60,$50,$40,$30,$40,$50,$60,$70,$68,$60,$58,$50,$58,$60,$68,$70
    .byte $68,$64,$60,$5C,$60,$64,$68,$70,$6C,$68,$64,$68,$6C,$70,$6E,$6C
    .byte $6A,$6C,$6E,$70,$6F,$6E,$6D,$6E,$6F,$70,$6F,$6E,$6F,$70,$FF
B19D_BBC3:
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
    JSR CheckObjectAnimEnd      ; BC11
    BNE B19D_BC3D               ; BC14
    LDA PassLetter2Step         ; BC16
    CMP #$02                    ; BC19
    BNE B19D_BC20               ; BC1B
    JSR SpawnPassLetter3        ; BC1D
B19D_BC20:
    LDA PassLetter2Step         ; BC20
    TAY                         ; BC23
    LDA B19D_BB84,Y             ; BC24
    CMP #$FF                    ; BC27
    BEQ B19D_BC52               ; BC29
    STA PassLetter2Y            ; BC2B
    LDA PassLetter2Step         ; BC2E
    CLC                         ; BC31
    ADC #$01                    ; BC32
    STA PassLetter2Step         ; BC34
    LDA B19D_BBC3,Y             ; BC37
    STA ObjAnimTicks,X          ; BC3A
B19D_BC3D:
    LDA ObjMoveMask,X           ; BC3D
    ORA #$80                    ; BC40
    STA ObjMoveMask,X           ; BC42
    LDA PassLetter2Y            ; BC45
    STA ObjDispY,X              ; BC48
    LDA PassLetter2X            ; BC4B
    STA ObjDispX,X              ; BC4E
    RTS                         ; BC51
B19D_BC52:
    RTS                         ; BC52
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
    JSR CheckObjectAnimEnd      ; BC62
    BNE B19D_BC8E               ; BC65
    LDA PassLetter3Step         ; BC67
    CMP #$03                    ; BC6A
    BNE B19D_BC71               ; BC6C
    JSR SpawnPassLetter4        ; BC6E
B19D_BC71:
    LDA PassLetter3Step         ; BC71
    TAY                         ; BC74
    LDA B19D_BB84,Y             ; BC75
    CMP #$FF                    ; BC78
    BEQ B19D_BCA3               ; BC7A
    STA PassLetter3Y            ; BC7C
    LDA PassLetter3Step         ; BC7F
    CLC                         ; BC82
    ADC #$01                    ; BC83
    STA PassLetter3Step         ; BC85
    LDA B19D_BBC3,Y             ; BC88
    STA ObjAnimTicks,X          ; BC8B
B19D_BC8E:
    LDA ObjMoveMask,X           ; BC8E
    ORA #$80                    ; BC91
    STA ObjMoveMask,X           ; BC93
    LDA PassLetter3Y            ; BC96
    STA ObjDispY,X              ; BC99
    LDA PassLetter3X            ; BC9C
    STA ObjDispX,X              ; BC9F
    RTS                         ; BCA2
B19D_BCA3:
    RTS                         ; BCA3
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
    JSR CheckObjectAnimEnd      ; BCB3
    BNE B19D_BCD5               ; BCB6
    LDA PassLetter4Step         ; BCB8
    TAY                         ; BCBB
    LDA B19D_BB84,Y             ; BCBC
    CMP #$FF                    ; BCBF
    BEQ B19D_BCEA               ; BCC1
    STA PassLetter4Y            ; BCC3
    LDA PassLetter4Step         ; BCC6
    CLC                         ; BCC9
    ADC #$01                    ; BCCA
    STA PassLetter4Step         ; BCCC
    LDA B19D_BBC3,Y             ; BCCF
    STA ObjAnimTicks,X          ; BCD2
B19D_BCD5:
    LDA ObjMoveMask,X           ; BCD5
    ORA #$80                    ; BCD8
    STA ObjMoveMask,X           ; BCDA
    LDA PassLetter4Y            ; BCDD
    STA ObjDispY,X              ; BCE0
    LDA PassLetter4X            ; BCE3
    STA ObjDispX,X              ; BCE6
    RTS                         ; BCE9
B19D_BCEA:
    LDA #$40                    ; BCEA
    JSR SetStateMajor           ; BCEC
    RTS                         ; BCEF
SpawnPassLetter2:
; object type 6 at ($78,$10) in slots 1-3, step $05CE = 0: the second letter of the "pass" shown when a stage is cleared; spawned by the first one (type 5) at its step 1
    LDA #$06                    ; BCF0
    STA SpawnType               ; BCF2
    LDA #$00                    ; BCF5
    STA SpawnAction             ; BCF7
    LDA #$00                    ; BCFA
    STA SpawnAnimSet            ; BCFC
    LDA #$00                    ; BCFF
    STA SpawnAngle              ; BD01
    LDA #$00                    ; BD04
    STA PassLetter2Step         ; BD06
    LDA #$10                    ; BD09
    STA PassLetter2Y            ; BD0B
    STA SpawnY                  ; BD0E
    LDA #$00                    ; BD11
    STA SpawnYHi                ; BD13
    LDA #$78                    ; BD16
    STA PassLetter2X            ; BD18
    STA SpawnX                  ; BD1B
    LDA #$00                    ; BD1E
    STA SpawnXHi                ; BD20
    LDA #$07                    ; BD23
    STA SpawnHitClass           ; BD25
    LDA #$00                    ; BD28
    STA SpawnFlags              ; BD2A
    LDA #$FF                    ; BD2D
    STA SpawnHealth             ; BD2F
    LDA #$00                    ; BD32
    STA SpawnDamage             ; BD34
    LDA #$0A                    ; BD37
    STA SpawnProBank            ; BD39
    LDA #$0C                    ; BD3C
    STA SpawnFrameBank          ; BD3E
    LDA #$22                    ; BD41
    STA SpawnSpriteAttr         ; BD43
    LDA #$00                    ; BD46
    STA SpawnByte15             ; BD48
    LDA #$02                    ; BD4B
    STA $04                     ; BD4D
    LDA #$05                    ; BD4F
    STA $05                     ; BD51
    JSR EmptyStub               ; BD53
    JSR SpawnObjectSlots1to3    ; BD56
    RTS                         ; BD59
SpawnPassLetter3:
; object type 7 at ($88,$10), step $05D1 = 0: third letter; spawned by type 6 at its step 2
    LDA #$07                    ; BD5A
    STA SpawnType               ; BD5C
    LDA #$00                    ; BD5F
    STA SpawnAction             ; BD61
    LDA #$00                    ; BD64
    STA SpawnAnimSet            ; BD66
    LDA #$00                    ; BD69
    STA SpawnAngle              ; BD6B
    LDA #$00                    ; BD6E
    STA PassLetter3Step         ; BD70
    LDA #$10                    ; BD73
    STA PassLetter3Y            ; BD75
    STA SpawnY                  ; BD78
    LDA #$00                    ; BD7B
    STA SpawnYHi                ; BD7D
    LDA #$88                    ; BD80
    STA PassLetter3X            ; BD82
    STA SpawnX                  ; BD85
    LDA #$00                    ; BD88
    STA SpawnXHi                ; BD8A
    LDA #$07                    ; BD8D
    STA SpawnHitClass           ; BD8F
    LDA #$00                    ; BD92
    STA SpawnFlags              ; BD94
    LDA #$FF                    ; BD97
    STA SpawnHealth             ; BD99
    LDA #$00                    ; BD9C
    STA SpawnDamage             ; BD9E
    LDA #$0A                    ; BDA1
    STA SpawnProBank            ; BDA3
    LDA #$0C                    ; BDA6
    STA SpawnFrameBank          ; BDA8
    LDA #$22                    ; BDAB
    STA SpawnSpriteAttr         ; BDAD
    LDA #$00                    ; BDB0
    STA SpawnByte15             ; BDB2
    LDA #$02                    ; BDB5
    STA $04                     ; BDB7
    LDA #$05                    ; BDB9
    STA $05                     ; BDBB
    JSR EmptyStub               ; BDBD
    JSR SpawnObjectSlots1to3    ; BDC0
    RTS                         ; BDC3
SpawnPassLetter4:
; object type 8 at ($98,$10), step $05D4 = 0: fourth letter; spawned by type 7 at its step 3; at the end of its Y list it sets state $40
    LDA #$08                    ; BDC4
    STA SpawnType               ; BDC6
    LDA #$00                    ; BDC9
    STA SpawnAction             ; BDCB
    LDA #$00                    ; BDCE
    STA SpawnAnimSet            ; BDD0
    LDA #$00                    ; BDD3
    STA SpawnAngle              ; BDD5
    LDA #$00                    ; BDD8
    STA PassLetter4Step         ; BDDA
    LDA #$10                    ; BDDD
    STA PassLetter4Y            ; BDDF
    STA SpawnY                  ; BDE2
    LDA #$00                    ; BDE5
    STA SpawnYHi                ; BDE7
    LDA #$98                    ; BDEA
    STA PassLetter4X            ; BDEC
    STA SpawnX                  ; BDEF
    LDA #$00                    ; BDF2
    STA SpawnXHi                ; BDF4
    LDA #$07                    ; BDF7
    STA SpawnHitClass           ; BDF9
    LDA #$00                    ; BDFC
    STA SpawnFlags              ; BDFE
    LDA #$FF                    ; BE01
    STA SpawnHealth             ; BE03
    LDA #$00                    ; BE06
    STA SpawnDamage             ; BE08
    LDA #$0A                    ; BE0B
    STA SpawnProBank            ; BE0D
    LDA #$0C                    ; BE10
    STA SpawnFrameBank          ; BE12
    LDA #$22                    ; BE15
    STA SpawnSpriteAttr         ; BE17
    LDA #$00                    ; BE1A
    STA SpawnByte15             ; BE1C
    LDA #$02                    ; BE1F
    STA $04                     ; BE21
    LDA #$05                    ; BE23
    STA $05                     ; BE25
    JSR EmptyStub               ; BE27
    JSR SpawnObjectSlots1to3    ; BE2A
    RTS                         ; BE2D
SpawnAllStagesClearObject:
; object type 9 (frame $0B, shown at $90,$70, then state $40) in slots 1-3: replaces the letters when StageIndex is 0, which CheckStageClear has by then set back after stage 20
    LDA #$09                    ; BE2E
    STA SpawnType               ; BE30
    LDA #$00                    ; BE33
    STA SpawnAction             ; BE35
    LDA #$00                    ; BE38
    STA SpawnAnimSet            ; BE3A
    LDA #$00                    ; BE3D
    STA SpawnAngle              ; BE3F
    LDA #$00                    ; BE42
    STA SpawnHitClass           ; BE44
    LDA #$00                    ; BE47
    STA SpawnFlags              ; BE49
    LDA #$FF                    ; BE4C
    STA SpawnHealth             ; BE4E
    LDA #$00                    ; BE51
    STA SpawnDamage             ; BE53
    LDA #$0A                    ; BE56
    STA SpawnProBank            ; BE58
    LDA #$0C                    ; BE5B
    STA SpawnFrameBank          ; BE5D
    LDA #$68                    ; BE60
    STA SpawnSpriteAttr         ; BE62
    LDA #$00                    ; BE65
    STA SpawnByte15             ; BE67
    LDA #$02                    ; BE6A
    STA $04                     ; BE6C
    LDA #$05                    ; BE6E
    STA $05                     ; BE70
    JSR EmptyStub               ; BE72
    JSR SpawnObjectSlots1to3    ; BE75
    RTS                         ; BE78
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
    JSR CheckObjectAnimEnd      ; BE8B
    BNE B19D_BE96               ; BE8E
    LDA #$40                    ; BE90
    JSR SetStateMajor           ; BE92
    RTS                         ; BE95
B19D_BE96:
    LDA ObjMoveMask,X           ; BE96
    ORA #$80                    ; BE99
    STA ObjMoveMask,X           ; BE9B
    LDA #$70                    ; BE9E
    STA ObjDispY,X              ; BEA0
    LDA #$90                    ; BEA3
    STA ObjDispX,X              ; BEA5
    RTS                         ; BEA8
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
