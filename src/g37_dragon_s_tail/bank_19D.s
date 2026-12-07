; Dragon's Tail -- bank $19D, file $33A000-$33BFFF, CPU $A000-$BFFF
; code 473 bytes, CPU data 5305, graphics 0, untouched 2414
.segment "BANK_19D"

    .incbin "baserom.bin", $33A000, $1826   ; 83% read by CPU
    LDA $05BA                   ; B826
    CMP #$01                    ; B829
    BNE B19D_B831               ; B82B
    JSR ClearObject             ; B82D
    RTS                         ; B830
B19D_B831:
    LDA $0664,X                 ; B831
    ORA #$80                    ; B834
    STA $0664,X                 ; B836
    LDA $08F1                   ; B839
    STA $0624,X                 ; B83C
    LDA $08F0                   ; B83F
    STA $0628,X                 ; B842
    RTS                         ; B845
    .byte $48,$B8,$4A,$B8,$4C,$B8,$57,$B8,$05,$03,$00,$00,$00,$00,$07,$08
    .byte $09
    LDA #$00                    ; B857
    STA $05B2                   ; B859
    LDA #$19                    ; B85C
    STA $07CD                   ; B85E
    LDA $05BB                   ; B861
    ASL A                       ; B864
    TAY                         ; B865
    LDA $0A01,Y                 ; B866
    STA $05BD                   ; B869
    LDA $0A00,Y                 ; B86C
    STA $05BC                   ; B86F
    JSR EraseSegmentTile        ; B872
    JSR CheckObjectAnimEnd      ; B875
    BNE B19D_B883               ; B878
    LDA $05BB                   ; B87A
    CLC                         ; B87D
    ADC #$01                    ; B87E
    STA $05BB                   ; B880
B19D_B883:
    LDA $05BB                   ; B883
    ASL A                       ; B886
    TAY                         ; B887
    LDA $0A00,Y                 ; B888
    CMP #$FF                    ; B88B
    BEQ B19D_B8A4               ; B88D
    LDA $0664,X                 ; B88F
    ORA #$80                    ; B892
    STA $0664,X                 ; B894
    LDA $0A01,Y                 ; B897
    STA $0624,X                 ; B89A
    LDA $0A00,Y                 ; B89D
    STA $0628,X                 ; B8A0
    RTS                         ; B8A3
B19D_B8A4:
    JSR ClearObject             ; B8A4
    JSR SpawnObjectType2        ; B8A7
    RTS                         ; B8AA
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
    LDA $05BC                   ; B8BC
    LSR A                       ; B8BF
    LSR A                       ; B8C0
    LSR A                       ; B8C1
    STA $0590                   ; B8C2
    LDA $05BD                   ; B8C5
    LSR A                       ; B8C8
    LSR A                       ; B8C9
    LSR A                       ; B8CA
    STA $0591                   ; B8CB
    LDA $0591                   ; B8CE
    STA $0585                   ; B8D1
    LDA #$40                    ; B8D4
    STA $0583                   ; B8D6
    JSR MultiplyByAdding        ; B8D9
    LDA $0581                   ; B8DC
    CLC                         ; B8DF
    ADC $0590                   ; B8E0
    STA $0581                   ; B8E3
    LDA $0582                   ; B8E6
    ADC #$00                    ; B8E9
    STA $0582                   ; B8EB
    LDA $0581                   ; B8EE
    CLC                         ; B8F1
    ADC $0590                   ; B8F2
    STA $0581                   ; B8F5
    LDA $0582                   ; B8F8
    ADC #$00                    ; B8FB
    STA $0582                   ; B8FD
    LDA $0581                   ; B900
    STA $02                     ; B903
    LDA $0582                   ; B905
    STA $03                     ; B908
    JSR QueueScreenBlockX2      ; B90A
    RTS                         ; B90D
SpawnObjectType2:
; object type 2 at ($60,$10) in slots 1-3; its path index $05C0 = 0
    LDA #$00                    ; B90E
    STA $05C0                   ; B910
    LDA #$02                    ; B913
    STA $0502                   ; B915
    LDA #$60                    ; B918
    STA $05BE                   ; B91A
    LDA #$10                    ; B91D
    STA $05BF                   ; B91F
    LDA #$00                    ; B922
    STA $0503                   ; B924
    LDA #$00                    ; B927
    STA $0504                   ; B929
    LDA #$00                    ; B92C
    STA $0505                   ; B92E
    LDA $05BF                   ; B931
    STA $0506                   ; B934
    LDA #$00                    ; B937
    STA $0507                   ; B939
    LDA $05BE                   ; B93C
    STA $0508                   ; B93F
    LDA #$00                    ; B942
    STA $0509                   ; B944
    LDA #$03                    ; B947
    STA $050A                   ; B949
    LDA #$00                    ; B94C
    STA $050B                   ; B94E
    LDA #$FF                    ; B951
    STA $050C                   ; B953
    LDA #$00                    ; B956
    STA $050D                   ; B958
    LDA #$0A                    ; B95B
    STA $050E                   ; B95D
    LDA #$0C                    ; B960
    STA $050F                   ; B962
    LDA #$01                    ; B965
    STA $0510                   ; B967
    LDA #$00                    ; B96A
    STA $0511                   ; B96C
    LDA #$02                    ; B96F
    STA $04                     ; B971
    LDA #$05                    ; B973
    STA $05                     ; B975
    JSR EmptyStub               ; B977
    JSR SpawnObjectSlots1to3    ; B97A
    RTS                         ; B97D
    .byte $80,$B9,$82,$B9,$84,$B9,$8D,$B9,$03,$01,$00,$00,$00,$00,$0A
    JSR CheckObjectAnimEnd      ; B98D
    BNE B19D_B9AF               ; B990
    LDA $05C0                   ; B992
    TAY                         ; B995
    LDA B19D_B9D2,Y             ; B996
    CMP #$FF                    ; B999
    BEQ B19D_B9C4               ; B99B
    STA $05BF                   ; B99D
    LDA $05C0                   ; B9A0
    CLC                         ; B9A3
    ADC #$01                    ; B9A4
    STA $05C0                   ; B9A6
    LDA B19D_B9FF,Y             ; B9A9
    STA $0638,X                 ; B9AC
B19D_B9AF:
    LDA $0664,X                 ; B9AF
    ORA #$80                    ; B9B2
    STA $0664,X                 ; B9B4
    LDA $05BF                   ; B9B7
    STA $0624,X                 ; B9BA
    LDA $05BE                   ; B9BD
    STA $0628,X                 ; B9C0
    RTS                         ; B9C3
B19D_B9C4:
    LDA #$20                    ; B9C4
    JSR SetStateMajor           ; B9C6
    LDA #$FE                    ; B9C9
    STA $07CD                   ; B9CB
    JSR ClearObject             ; B9CE
    RTS                         ; B9D1
B19D_B9D2:
    .byte $18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$70,$68,$60,$58
    .byte $64,$68,$6C,$70,$70,$6C,$68,$64,$6A,$6C,$6E,$70,$70,$6E,$6C,$6A
    .byte $6D,$6E,$6F,$70,$70,$6F,$6F,$70,$70,$6F,$6F,$70,$FF
B19D_B9FF:
    .byte $04,$04,$04,$04,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$FF,$2E,$BA,$30
    .byte $BA,$36,$BA,$90,$BA,$BB,$BA,$3F,$BA,$04,$01,$00,$00,$00,$00,$0C
    JSR CheckObjectAnimEnd      ; BA3F
    BNE B19D_BA61               ; BA42
    LDA $05C3                   ; BA44
    TAY                         ; BA47
    LDA B19D_BA86,Y             ; BA48
    CMP #$FF                    ; BA4B
    BEQ B19D_BA76               ; BA4D
    STA $05C1                   ; BA4F
    LDA $05C3                   ; BA52
    CLC                         ; BA55
    ADC #$01                    ; BA56
    STA $05C3                   ; BA58
    LDA B19D_BA8B,Y             ; BA5B
    STA $0638,X                 ; BA5E
B19D_BA61:
    LDA $0664,X                 ; BA61
    ORA #$80                    ; BA64
    STA $0664,X                 ; BA66
    LDA $05C2                   ; BA69
    STA $0624,X                 ; BA6C
    LDA $05C1                   ; BA6F
    STA $0628,X                 ; BA72
    RTS                         ; BA75
B19D_BA76:
    LDA #$01                    ; BA76
    STA $0604,X                 ; BA78
    LDA $065C,X                 ; BA7B
    AND #$8F                    ; BA7E
    ORA #$80                    ; BA80
    STA $065C,X                 ; BA82
    RTS                         ; BA85
B19D_BA86:
    .byte $CC,$B8,$7C,$70,$FF
B19D_BA8B:
    .byte $02,$02,$01,$01,$FF,$9A,$BA,$10,$02,$00,$00,$00,$00,$0C,$0D
    LDA PadPressed              ; BA9A
    AND #$10                    ; BA9C
    BEQ B19D_BABA               ; BA9E
    .byte $A9,$20,$8D,$CD,$07,$A9,$00,$8D,$C3,$05,$A9,$02,$9D,$04,$06,$BD
    .byte $5C,$06,$29,$8F,$09,$80,$9D,$5C,$06,$60
B19D_BABA:
    RTS                         ; BABA
    .incbin "baserom.bin", $33BABB, $0545   ; 0% read by CPU
