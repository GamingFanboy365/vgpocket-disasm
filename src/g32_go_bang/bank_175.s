; Go Bang -- bank $175, file $2EA000-$2EBFFF, CPU $8000-$9FFF
; code 2842 bytes, CPU data 862, graphics 0, untouched 6281
.segment "BANK_175"

    .byte $05
; data region $2EA001-$2EA042 (table): sprite frame pointer table at $8001 of this bank, 33 words up to the first frame record, read by DrawSpriteRecord $F96E callers with the frame number
    .addr B175_8043             ; 8001
    .addr B175_8067             ; 8003
    .addr B175_808B             ; 8005
    .addr B175_80BF             ; 8007
    .addr B175_80F3             ; 8009
    .addr B175_8113             ; 800B
    .addr B175_8137             ; 800D
    .addr B175_814F             ; 800F
    .addr B175_8167             ; 8011
    .addr B175_817F             ; 8013
    .addr B175_8197             ; 8015
    .addr B175_81AF             ; 8017
    .addr B175_81C7             ; 8019
    .addr B175_81DF             ; 801B
    .addr B175_81F7             ; 801D
    .addr B175_820F             ; 801F
    .addr B175_8227             ; 8021
    .addr B175_8243             ; 8023
    .addr B175_8277             ; 8025
    .addr B175_82A3             ; 8027
    .addr B175_82D7             ; 8029
    .addr B175_830B             ; 802B
    .addr B175_8347             ; 802D
    .addr B175_839B             ; 802F
    .addr B175_83CF             ; 8031
    .addr B175_8403             ; 8033
    .addr B175_8437             ; 8035
    .addr B175_846B             ; 8037
    .addr B175_84D3             ; 8039
    .addr B175_853B             ; 803B
    .addr B175_85A3             ; 803D
    .addr B175_860B             ; 803F
    .addr B175_8647             ; 8041
B175_8043:
    .byte $00,$00
    .addr B175_8673             ; 8045
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F
; data region $2EA056-$2EA066 (sprite): frame 0 (pointer $8043): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$F8,$F8,$00,$00,$F8,$00,$01,$00,$00,$F8,$02,$00,$00,$00,$03
    .byte $00
B175_8067:
    .byte $00,$00
    .addr B175_8673             ; 8069
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F
; data region $2EA07A-$2EA08A (sprite): frame 1 (pointer $8067): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $04,$F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07
    .byte $00
B175_808B:
    .byte $00,$00
    .addr B175_8673             ; 808D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA09E-$2EA0BE (sprite): frame 2 (pointer $808B): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$08,$00,$F8,$F8,$09,$00,$F8,$00,$0A,$00,$F8,$08,$0B
    .byte $00,$00,$F0,$0C,$00,$00,$F8,$0D,$00,$00,$00,$0E,$00,$00,$08,$0F
    .byte $00
B175_80BF:
    .byte $00,$00
    .addr B175_8673             ; 80C1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA0D2-$2EA0F2 (sprite): frame 3 (pointer $80BF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$10,$00,$F8,$F8,$11,$00,$F8,$00,$12,$00,$F8,$08,$13
    .byte $00,$00,$F0,$14,$00,$00,$F8,$15,$00,$00,$00,$16,$00,$00,$08,$17
    .byte $00
B175_80F3:
    .byte $00,$00
    .addr B175_8673             ; 80F5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F
; data region $2EA106-$2EA112 (sprite): frame 4 (pointer $80F3): sprite count at +$13 and 3 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $03,$F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$00,$1A,$00
B175_8113:
    .byte $00,$00
    .addr B175_8673             ; 8115
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$8F,$04
    .byte $F8,$F8,$1B,$00,$F8,$00,$1B,$40,$00,$F8,$1B,$80,$00,$00,$1B,$C0
B175_8137:
    .byte $00,$00
    .addr B175_8673             ; 8139
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1C,$00
B175_814F:
    .byte $00,$00
    .addr B175_8673             ; 8151
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1D,$00
B175_8167:
    .byte $00,$00
    .addr B175_8673             ; 8169
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1E,$00
B175_817F:
    .byte $00,$00
    .addr B175_8673             ; 8181
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$1F,$00
B175_8197:
    .byte $00,$00
    .addr B175_8673             ; 8199
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$20,$00
B175_81AF:
    .byte $00,$00
    .addr B175_8673             ; 81B1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$21,$00
B175_81C7:
    .byte $00,$00
    .addr B175_8673             ; 81C9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$22,$00
B175_81DF:
    .byte $00,$00
    .addr B175_8673             ; 81E1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$23,$00
B175_81F7:
    .byte $00,$00
    .addr B175_8673             ; 81F9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$24,$00
B175_820F:
    .byte $00,$00
    .addr B175_8673             ; 8211
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$8F,$01
    .byte $FC,$FC,$25,$00
B175_8227:
    .byte $00,$00
    .addr B175_8673             ; 8229
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$8F,$02
    .byte $F8,$FC,$26,$00,$00,$FC,$27,$00
B175_8243:
    .byte $00,$00
    .addr B175_8673             ; 8245
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08
    .byte $F8,$F0,$28,$00,$F8,$F8,$29,$00,$F8,$00,$2A,$00,$F8,$08,$2B,$00
    .byte $00,$F0,$2C,$00,$00,$F8,$2D,$00,$00,$00,$2E,$00,$00,$08,$2F,$00
B175_8277:
    .byte $00,$00
    .addr B175_8673             ; 8279
    .addr B175_8683             ; 827B
    .byte $00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$8F
; data region $2EA28A-$2EA2A2 (sprite): frame 18 (pointer $8277): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $06,$F8,$F4,$30,$00,$F8,$FC,$31,$00,$F8,$04,$32,$00,$00,$F4,$33
    .byte $01,$00,$FC,$34,$00,$00,$04,$35,$01
B175_82A3:
    .byte $00,$00
    .addr B175_8673             ; 82A5
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA2B6-$2EA2D6 (sprite): frame 19 (pointer $82A3): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$36,$00,$F8,$F8,$31,$00,$F8,$00,$37,$00,$F8,$08,$2B
    .byte $00,$00,$F0,$38,$00,$00,$F8,$34,$00,$00,$00,$39,$00,$00,$08,$2F
    .byte $00
B175_82D7:
    .byte $00,$00
    .addr B175_8673             ; 82D9
    .addr B175_8683             ; 82DB
    .byte $00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08,$F8,$F0
    .byte $29,$00,$F8,$F8,$3A,$00,$F8,$00,$2B,$00,$F8,$08,$3B,$00,$00,$F0
    .byte $2D,$00,$00,$F8,$3C,$01,$00,$00,$2F,$00,$00,$08,$3D,$00
B175_830B:
    .byte $00,$00
    .addr B175_8673             ; 830D
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$8F
; data region $2EA31E-$2EA346 (sprite): frame 21 (pointer $830B): sprite count at +$13 and 10 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $0A,$F8,$EC,$3E,$00,$F8,$F4,$2B,$00,$F8,$FC,$3F,$00,$F8,$04,$00
    .byte $04,$F8,$0C,$2B,$00,$00,$EC,$01,$04,$00,$F4,$2F,$00,$00,$FC,$02
    .byte $04,$00,$04,$03,$04,$00,$0C,$2F,$00
B175_8347:
    .byte $00,$00
    .addr B175_8673             ; 8349
    .addr B175_8683             ; 834B
    .byte $00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$8F
; data region $2EA35A-$2EA39A (sprite): frame 22 (pointer $8347): sprite count at +$13 and 16 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $10,$F8,$E0,$00,$04,$F8,$E8,$29,$00,$F8,$F0,$32,$00,$F8,$F8,$36
    .byte $00,$F8,$00,$31,$00,$F8,$08,$32,$00,$F8,$10,$3F,$00,$F8,$18,$2B
    .byte $00,$00,$E0,$03,$04,$00,$E8,$2D,$00,$00,$F0,$35,$01,$00,$F8,$38
    .byte $00,$00,$00,$34,$00,$00,$08,$35,$01,$00,$10,$02,$04,$00,$18,$2F
    .byte $00
B175_839B:
    .byte $00,$00
    .addr B175_8673             ; 839D
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA3AE-$2EA3CE (sprite): frame 23 (pointer $839B): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$04,$04,$F8,$F8,$05,$04,$F8,$00,$06,$04,$F8,$08,$07
    .byte $04,$00,$F0,$08,$04,$00,$F8,$09,$04,$00,$00,$0A,$04,$00,$08,$0B
    .byte $04
B175_83CF:
    .byte $00,$00
    .addr B175_8673             ; 83D1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA3E2-$2EA3FF (sprite): frame 24 (pointer $83CF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$0C,$04,$F8,$F8,$0D,$04,$F8,$00,$0E,$04,$F8,$08,$0F
    .byte $04,$00,$F0,$10,$04,$00,$F8,$11,$04,$00,$00,$12,$04,$00,$08,$13
    .byte $04
B175_8403:
    .byte $00,$00
    .addr B175_8673             ; 8405
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F,$08
    .byte $F8,$F0,$14,$04,$F8,$F8,$15,$04,$F8,$00,$16,$04,$F8,$08,$14,$44
    .byte $00,$F0,$14,$84,$00,$F8,$17,$04,$00,$00,$18,$04,$00,$08,$14,$C4
B175_8437:
    .byte $00,$00
    .addr B175_8673             ; 8439
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$8F
; data region $2EA44A-$2EA46A (sprite): frame 26 (pointer $8437): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $08,$F8,$F0,$19,$04,$F8,$F8,$1A,$04,$F8,$00,$1B,$04,$F8,$08,$19
    .byte $44,$00,$F0,$19,$84,$00,$F8,$1C,$04,$00,$00,$1D,$04,$00,$08,$19
    .byte $C4
B175_846B:
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 846F
    .byte $00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4
    .byte $1E,$05,$F4,$EC,$1F,$05,$F4,$F4,$20,$05,$F4,$FC,$21,$05,$F4,$04
    .byte $22,$05,$F4,$0C,$23,$05,$F4,$14,$1E,$45,$FC,$E4,$24,$05,$FC,$EC
    .byte $25,$05,$FC,$F4,$26,$05,$FC,$FC,$27,$05,$FC,$04,$28,$05,$FC,$0C
    .byte $29,$05,$FC,$14,$24,$45,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4
    .byte $2B,$05,$04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14
    .byte $2A,$45
B175_84D3:
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 84D7
    .byte $00,$00,$00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4
    .byte $1E,$05,$F4,$EC,$23,$45,$F4,$F4,$2C,$05,$F4,$FC,$2D,$05,$F4,$04
    .byte $2E,$05,$F4,$0C,$2F,$05,$F4,$14,$1E,$45,$FC,$E4,$24,$05,$FC,$EC
    .byte $30,$05,$FC,$F4,$31,$05,$FC,$FC,$32,$05,$FC,$04,$33,$05,$FC,$0C
    .byte $34,$05,$FC,$14,$24,$45,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4
    .byte $2B,$05,$04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14
    .byte $2A,$45
B175_853B:
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 853F
    .addr B175_8693             ; 8541
    .byte $00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4,$35,$06
    .byte $F4,$EC,$36,$06,$F4,$F4,$37,$06,$F4,$FC,$38,$06,$F4,$04,$39,$06
    .byte $F4,$0C,$3A,$06,$F4,$14,$35,$46,$FC,$E4,$3B,$06,$FC,$EC,$3C,$06
    .byte $FC,$F4,$3D,$06,$FC,$FC,$3E,$06,$FC,$04,$3F,$06,$FC,$0C,$00,$0A
    .byte $FC,$14,$3B,$46,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4,$2B,$05
    .byte $04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14,$2A,$45
B175_85A3:
    .byte $00,$00,$00,$00
    .addr B175_8683             ; 85A7
    .addr B175_8693             ; 85A9
    .byte $00,$00,$0C,$1C,$0C,$1C,$0C,$1C,$0C,$1C,$8F,$15,$F4,$E4,$35,$06
    .byte $F4,$EC,$3A,$46,$F4,$F4,$01,$0A,$F4,$FC,$02,$0A,$F4,$04,$03,$0A
    .byte $F4,$0C,$04,$0A,$F4,$14,$35,$46,$FC,$E4,$3B,$06,$FC,$EC,$05,$0A
    .byte $FC,$F4,$06,$0A,$FC,$FC,$07,$0A,$FC,$04,$08,$0A,$FC,$0C,$09,$0A
    .byte $FC,$14,$3B,$46,$04,$E4,$2A,$05,$04,$EC,$2B,$05,$04,$F4,$2B,$05
    .byte $04,$FC,$2B,$05,$04,$04,$2B,$05,$04,$0C,$2B,$05,$04,$14,$2A,$45
B175_860B:
    .byte $00,$00
    .addr B175_8673             ; 860D
    .byte $00,$00,$00,$00,$00,$00,$08,$14,$08,$14,$08,$14,$08,$14,$8F
; data region $2EA61E-$2EA646 (sprite): frame 31 (pointer $860B): sprite count at +$13 and 10 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $0A,$F8,$EC,$3B,$00,$F8,$F4,$0A,$08,$F8,$FC,$3F,$00,$F8,$04,$2A
    .byte $00,$F8,$0C,$2B,$00,$00,$EC,$0B,$08,$00,$F4,$0C,$08,$00,$FC,$02
    .byte $04,$00,$04,$2E,$00,$00,$0C,$2F,$00
B175_8647:
    .byte $00,$00
    .addr B175_8673             ; 8649
    .byte $00,$00,$00,$00,$00,$00,$08,$0C,$08,$0C,$08,$0C,$08,$0C,$8F
; data region $2EA65A-$2EA672 (sprite): frame 32 (pointer $8647): sprite count at +$13 and 6 four-byte sprite entries, read by DrawSpriteRecord $F96E (LDY #$13)
    .byte $06,$F8,$F4,$0D,$08,$F8,$FC,$29,$00,$F8,$04,$3F,$00,$00,$F4,$0E
    .byte $08,$00,$FC,$2D,$00,$00,$04,$02,$04
B175_8673:
    .byte $29,$38,$27,$08,$20,$0E,$07,$00,$3D,$16,$32,$02,$33,$0C,$14,$06
B175_8683:
    .byte $29,$0B,$04,$06,$02,$0C,$1A,$14,$2A,$16,$0E,$39,$33,$20,$10,$0E
B175_8693:
    .byte $29,$0B,$1A,$2A,$27,$0E,$39,$20,$10,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
StopAllChannels:
; clears the channel sound numbers $0507-$050C and $056A, then SilenceApu
    LDA #$00                    ; 86B3
    STX $F2                     ; 86B5
    TAX                         ; 86B7
B175_86B8:
    STA $0507,X                 ; 86B8
    INX                         ; 86BB
    CPX #$06                    ; 86BC
    BCC B175_86B8               ; 86BE
    STA $056A                   ; 86C0
    LDX $F2                     ; 86C3
SilenceApu:
; triangle off, square/noise volume $30, sweeps $7F
    LDA #$0B                    ; 86C5
    STA SND_CHN                 ; 86C7
    LDA #$00                    ; 86CA
    STA TRI_LINEAR              ; 86CC
    LDA #$0F                    ; 86CF
    STA SND_CHN                 ; 86D1
    LDA #$30                    ; 86D4
    STA SQ1_VOL                 ; 86D6
    JSR ApuWriteDelay           ; 86D9
    STA SQ2_VOL                 ; 86DC
    JSR ApuWriteDelay           ; 86DF
    STA NOISE_VOL               ; 86E2
    JSR ApuWriteDelay           ; 86E5
    LDA #$7F                    ; 86E8
    JSR ApuWriteDelay           ; 86EA
    STA SQ1_SWEEP               ; 86ED
    JSR ApuWriteDelay           ; 86F0
    STA SQ2_SWEEP               ; 86F3
    RTS                         ; 86F6
StartSound:
; A = sound number ($055E); $37+ goes to the DMC sample path, $28+ stops all channels first; per-channel data pointers $0525/$052B from the sound's header, if its number is not below the channel's current one ($0507,X)
    STA $055E                   ; 86F7
    CMP #$37                    ; 86FA
    BCC B175_8701               ; 86FC
    JMP PlayDmcSample           ; 86FE
B175_8701:
    CMP #$28                    ; 8701
    BCC B175_8708               ; 8703
    JSR StopAllChannels         ; 8705
B175_8708:
    JMP StartSoundTracks        ; 8708
StartSoundTracks:
; sound driver: the sound's track list from a pointer table; each track whose sound outranks the channel's current one gets the channel's data pointer and a reset state
    STX $F4                     ; 870B
    STY $F5                     ; 870D
    LDA $055E                   ; 870F
    ASL A                       ; 8712
    TAY                         ; 8713
    LDA B175_977E,Y             ; 8714
    STA $F8                     ; 8717
    INY                         ; 8719
    LDA B175_977E,Y             ; 871A
    STA $F9                     ; 871D
    LDY #$00                    ; 871F
    LDA ($F8),Y                 ; 8721
    STA $FA                     ; 8723
B175_8725:
    INY                         ; 8725
    LDA ($F8),Y                 ; 8726
    TAX                         ; 8728
    LDA $055E                   ; 8729
    CMP $0507,X                 ; 872C
    BCS B175_8736               ; 872F
    INY                         ; 8731
    INY                         ; 8732
    JMP B175_879C               ; 8733
B175_8736:
    INY                         ; 8736
    LDA ($F8),Y                 ; 8737
    STA $0525,X                 ; 8739
    STA $F6                     ; 873C
    INY                         ; 873E
    LDA ($F8),Y                 ; 873F
    STA $052B,X                 ; 8741
    STA $F7                     ; 8744
    LDA #$00                    ; 8746
    STA $0519,X                 ; 8748
    LDA #$01                    ; 874B
    STA $0501,X                 ; 874D
    CPX #$03                    ; 8750
    BEQ B175_8780               ; 8752
    LDA #$F8                    ; 8754
    STA $0555,X                 ; 8756
    CPX #$05                    ; 8759
    BEQ B175_8780               ; 875B
    LDA #$00                    ; 875D
    STA $0572,X                 ; 875F
    STA $056D,X                 ; 8762
    STA $0586,X                 ; 8765
    CPX #$04                    ; 8768
    BEQ B175_8780               ; 876A
    STA $058E,X                 ; 876C
    CPX #$02                    ; 876F
    BEQ B175_8780               ; 8771
    STA $05B9,X                 ; 8773
    LDA #$01                    ; 8776
    STA $05AD,X                 ; 8778
    LDA #$80                    ; 877B
    STA $05BB,X                 ; 877D
B175_8780:
    STY $F2                     ; 8780
    LDY #$00                    ; 8782
    LDA ($F6),Y                 ; 8784
    INY                         ; 8786
    CMP #$10                    ; 8787
    BCC B175_8790               ; 8789
    CPX #$04                    ; 878B
    BEQ B175_8790               ; 878D
    DEY                         ; 878F
B175_8790:
    TYA                         ; 8790
    STA $0513,X                 ; 8791
    LDY $F2                     ; 8794
    LDA $055E                   ; 8796
    STA $0507,X                 ; 8799
B175_879C:
    DEC $FA                     ; 879C
    BMI B175_87A3               ; 879E
    JMP B175_8725               ; 87A0
B175_87A3:
    LDX $F4                     ; 87A3
    LDY $F5                     ; 87A5
    RTS                         ; 87A7
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$C5,$86,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$CE,$87,$60
B175_87C4:
    LDA #$30                    ; 87C4
    STA SQ1_VOL,X               ; 87C6
    JSR ApuWriteDelay           ; 87C9
    BNE B175_87E0               ; 87CC
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA $0513,X                 ; 87CE
    AND #$41                    ; 87D1
    ORA $0569                   ; 87D3
    BNE B175_87C4               ; 87D6
    LDA $055B,X                 ; 87D8
    JSR RewriteChannelVolume    ; 87DB
    LDX #$00                    ; 87DE
B175_87E0:
    LDA $05A9,X                 ; 87E0
    STA SQ1_LO,Y                ; 87E3
    JSR ApuWriteDelay           ; 87E6
    LDA $0555,X                 ; 87E9
    ORA #$08                    ; 87EC
    STA SQ1_HI,Y                ; 87EE
    JMP ApuWriteDelay           ; 87F1
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$A8
    .byte $87
UpdateSoundChannels:
; UpdateSoundChannel for each of the 6 channels whose $0507,X is not 0
    LDX #$00                    ; 8815
    LDY #$00                    ; 8817
B175_8819:
    STX $0558                   ; 8819
    STY $055D                   ; 881C
    LDA $0507,X                 ; 881F
    BEQ B175_8827               ; 8822
    JSR UpdateSoundChannel      ; 8824
B175_8827:
    INX                         ; 8827
    CPX #$06                    ; 8828
    BEQ B175_8833               ; 882A
    LDA B175_9479,X             ; 882C
    TAY                         ; 882F
    JMP B175_8819               ; 8830
B175_8833:
    RTS                         ; 8833
UpdateSoundChannel:
; counts down the note length $0501,X; at 0 reads the next command from ($0525/$052B,X)
    JSR SelectSoundStubY        ; 8834
    LDA $0569                   ; 8837
    BEQ B175_8843               ; 883A
    LDA $0507,X                 ; 883C
    CMP #$27                    ; 883F
    BNE B175_8833               ; 8841
B175_8843:
    DEC $0501,X                 ; 8843
    BNE B175_885A               ; 8846
    LDY #$00                    ; 8848
    LDA $0525,X                 ; 884A
    STA $F0                     ; 884D
    LDA $052B,X                 ; 884F
    STA $F1                     ; 8852
    LDA $0513,X                 ; 8854
    JMP ReadChannelCommand      ; 8857
B175_885A:
    CPX #$02                    ; 885A
    BEQ B175_88CF               ; 885C
    BCS B175_8833               ; 885E
    LDA $0513,X                 ; 8860
    AND #$41                    ; 8863
    BNE B175_8833               ; 8865
    LDA $05BB,X                 ; 8867
    BMI B175_8890               ; 886A
    LDA $050D,X                 ; 886C
    STA $F2                     ; 886F
    LDA $05BB,X                 ; 8871
    AND #$10                    ; 8874
    BEQ B175_887D               ; 8876
    LDA $F2                     ; 8878
    ASL A                       ; 887A
    STA $F2                     ; 887B
B175_887D:
    LDA $0501,X                 ; 887D
B175_8880:
    SEC                         ; 8880
    SBC $F2                     ; 8881
    BEQ B175_88BF               ; 8883
    BCS B175_8880               ; 8885
B175_8887:
    LDA $0513,X                 ; 8887
    AND #$06                    ; 888A
    CMP #$06                    ; 888C
    BEQ B175_889F               ; 888E
B175_8890:
    LDA $0572,X                 ; 8890
    AND #$10                    ; 8893
    BEQ B175_889F               ; 8895
    DEC $05AD,X                 ; 8897
    BNE B175_889F               ; 889A
    INC $05AD,X                 ; 889C
B175_889F:
    DEC $0599,X                 ; 889F
    BNE B175_88BE               ; 88A2
    INC $0599,X                 ; 88A4
    JSR CheckNoteRelease        ; 88A7
    LDA $0513,X                 ; 88AA
    AND #$06                    ; 88AD
    TAY                         ; 88AF
    LDA B175_947F,Y             ; 88B0
    STA $F2                     ; 88B3
    INY                         ; 88B5
    LDA B175_947F,Y             ; 88B6
    STA $F3                     ; 88B9
    JMP ($00F2)                 ; 88BB
B175_88BE:
    RTS                         ; 88BE
B175_88BF:
    LDA $0591,X                 ; 88BF
    STA $FC                     ; 88C2
    LDA $0594,X                 ; 88C4
    STA $FD                     ; 88C7
    JSR StorePeriodHistory      ; 88C9
    JMP B175_8887               ; 88CC
B175_88CF:
    INC $0564                   ; 88CF
    LDA $0564                   ; 88D2
    AND #$40                    ; 88D5
    BNE B175_88FA               ; 88D7
    LDA $0564                   ; 88D9
    AND #$0F                    ; 88DC
    BNE B175_88FA               ; 88DE
    LDA $0561,X                 ; 88E0
    BEQ B175_88FA               ; 88E3
    CMP #$80                    ; 88E5
    BCS B175_88FA               ; 88E7
    LDA $0589                   ; 88E9
    SEC                         ; 88EC
    SBC #$40                    ; 88ED
    BCC B175_88FA               ; 88EF
    STA $0589                   ; 88F1
    STA TRI_LINEAR              ; 88F4
    JSR ApuWriteDelay           ; 88F7
B175_88FA:
    RTS                         ; 88FA
UpdateVolumeEnvelope:
; volume envelope $0597,X (pointer table) step $059B,X to the channel volume
    LDA $0597,X                 ; 88FB
    ASL A                       ; 88FE
    TAY                         ; 88FF
    LDA B175_94F7,Y             ; 8900
    STA $F2                     ; 8903
    INY                         ; 8905
    LDA B175_94F7,Y             ; 8906
    STA $F3                     ; 8909
B175_890B:
    LDA $059B,X                 ; 890B
    TAY                         ; 890E
    LDA ($F2),Y                 ; 890F
    CMP #$FB                    ; 8911
    BCS B175_8970               ; 8913
    CMP #$10                    ; 8915
    BCC B175_8920               ; 8917
    LSR A                       ; 8919
    LSR A                       ; 891A
    LSR A                       ; 891B
    LSR A                       ; 891C
    STA $0599,X                 ; 891D
B175_8920:
    INC $059B,X                 ; 8920
    LDA ($F2),Y                 ; 8923
    AND #$0F                    ; 8925
    BEQ WriteChannelVolume      ; 8927
    SEC                         ; 8929
    SBC $05BF,X                 ; 892A
    BCC B175_8933               ; 892D
    BEQ B175_8933               ; 892F
    BNE WriteChannelVolume      ; 8931
B175_8933:
    LDA #$01                    ; 8933
WriteChannelVolume:
; A to $055B,X, limited by $056D,X, ORed with $0567,X duty and written to SQ1_VOL+X
    STA $055B,X                 ; 8935
RewriteChannelVolume:
; A ORed with the level $055B,X, limited by $056D,X, with duty $0567,X to SQ1_VOL+X
    ORA $055B,X                 ; 8938
    BEQ B175_8945               ; 893B
    SEC                         ; 893D
    SBC $056D,X                 ; 893E
    BCC B175_8962               ; 8941
    BEQ B175_8962               ; 8943
B175_8945:
    STA $F2                     ; 8945
    LDA $0572,X                 ; 8947
    AND #$20                    ; 894A
    BNE B175_8966               ; 894C
    LDA $F2                     ; 894E
    ORA $0567,X                 ; 8950
B175_8953:
    JSR GetChannelApuOffset     ; 8953
    BCS B175_895E               ; 8956
    STA SQ1_VOL,X               ; 8958
    JSR ApuWriteDelay           ; 895B
B175_895E:
    LDX $0558                   ; 895E
    RTS                         ; 8961
B175_8962:
    LDA #$01                    ; 8962
    BNE B175_8945               ; 8964
B175_8966:
    LDA $05B9,X                 ; 8966
    AND #$F0                    ; 8969
    ORA $F2                     ; 896B
    JMP B175_8953               ; 896D
B175_8970:
    CMP #$FE                    ; 8970
    BEQ B175_8982               ; 8972
    BCS B175_89F5               ; 8974
    INC $059B,X                 ; 8976
    LDA $059B,X                 ; 8979
    STA $059F,X                 ; 897C
    JMP B175_890B               ; 897F
B175_8982:
    INY                         ; 8982
    INC $059D,X                 ; 8983
    LDA ($F2),Y                 ; 8986
    CMP $059D,X                 ; 8988
    BNE B175_899E               ; 898B
    LDA #$00                    ; 898D
    STA $059D,X                 ; 898F
    STA $059F,X                 ; 8992
    INC $059B,X                 ; 8995
    INC $059B,X                 ; 8998
    JMP B175_890B               ; 899B
B175_899E:
    LDA $059F,X                 ; 899E
    STA $059B,X                 ; 89A1
    JMP B175_890B               ; 89A4
B175_89A7:
; data region $2EA9A7-$2EA9C1 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $88AD, reached by BCS fall-through at $885E
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$35,$89
    .byte $FE,$5B,$05,$60
B175_89BB:
    .byte $BD,$13,$05,$29,$02,$D0,$4A
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA $0513,X                 ; 89C2
    AND #$06                    ; 89C5
    CMP #$06                    ; 89C7
    BEQ B175_89FF               ; 89C9
    LDA $0501,X                 ; 89CB
    CMP $05A1,X                 ; 89CE
    BCS B175_89FF               ; 89D1
    LDA $0513,X                 ; 89D3
    ORA #$06                    ; 89D6
    STA $0513,X                 ; 89D8
    LDA $05B9,X                 ; 89DB
    AND #$0C                    ; 89DE
    BNE B175_8A00               ; 89E0
    JMP SetAltDutyFlagFromBit1  ; 89E2
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA $05B9,X                 ; 89E5
    AND #$02                    ; 89E8
    BEQ B175_89F4               ; 89EA
    LDA $0572,X                 ; 89EC
    ORA #$20                    ; 89EF
    STA $0572,X                 ; 89F1
B175_89F4:
    RTS                         ; 89F4
B175_89F5:
    LDA $0513,X                 ; 89F5
    ORA #$04                    ; 89F8
    AND #$FD                    ; 89FA
    STA $0513,X                 ; 89FC
B175_89FF:
    RTS                         ; 89FF
B175_8A00:
    LSR A                       ; 8A00
    LSR A                       ; 8A01
    STA $F2                     ; 8A02
    JSR SetAltDutyFlagFromBit1  ; 8A04
    LDA $F2                     ; 8A07
    JMP WriteChannelVolume      ; 8A09
B175_8A0C:
; data region $2EAA0C-$2EAA8E (code): code reachable from executed code but not decoded: BNE at $89E0, reached by BCS fall-through at $885E
    .byte $BD,$BB,$05,$30,$2A,$84,$F2,$BD,$BB,$05,$29,$0F,$85,$F4,$BD,$BD
    .byte $05,$38,$E9,$01,$29,$03,$38,$E5,$F4,$29,$03,$E0,$01,$D0,$02,$09
    .byte $04,$A8,$B9,$C1,$05,$85,$FC,$B9,$C9,$05,$85,$FD,$20,$B7,$8E,$BD
    .byte $B9,$05,$29,$0C,$D0,$BD,$BD,$97,$05,$30,$25,$BD,$9B,$05,$30,$20
    .byte $DE,$A7,$05,$F0,$03,$4C,$FB,$88,$FE,$BF,$05,$BD,$BF,$05,$C9,$10
    .byte $90,$05,$A9,$0F,$9D,$BF,$05,$BD,$A5,$05,$9D,$A7,$05,$4C,$FB,$88
    .byte $DE,$A7,$05,$D0,$8E,$BD,$A5,$05,$9D,$A7,$05,$DE,$5B,$05,$30,$09
    .byte $A9,$01,$DD,$5B,$05,$F0,$02,$B0,$06,$BD,$5B,$05,$4C,$38,$89,$FE
    .byte $5B,$05,$60
UpdatePitchEnvelope:
; pitch envelope $05B1,X step $05B3,X, scaled by $05AF,X, added to or subtracted from the period $0591/$0594
    LDA $05B1,X                 ; 8A8F
    ASL A                       ; 8A92
    TAY                         ; 8A93
    LDA B175_94F7,Y             ; 8A94
    STA $F2                     ; 8A97
    INY                         ; 8A99
    LDA B175_94F7,Y             ; 8A9A
    STA $F3                     ; 8A9D
    LDA $05B3,X                 ; 8A9F
    TAY                         ; 8AA2
    LDA ($F2),Y                 ; 8AA3
    CMP #$FB                    ; 8AA5
    BCS B175_8B1B               ; 8AA7
    CMP #$10                    ; 8AA9
    BCC B175_8AB4               ; 8AAB
    LSR A                       ; 8AAD
    LSR A                       ; 8AAE
    LSR A                       ; 8AAF
    LSR A                       ; 8AB0
    STA $05AD,X                 ; 8AB1
B175_8AB4:
    INC $05B3,X                 ; 8AB4
    LDA ($F2),Y                 ; 8AB7
    AND #$0F                    ; 8AB9
    STA $F2                     ; 8ABB
    CMP #$08                    ; 8ABD
    BCS B175_8AC8               ; 8ABF
    JSR ScalePitchStep          ; 8AC1
    JSR AddPitchStep            ; 8AC4
    RTS                         ; 8AC7
B175_8AC8:
    LDA #$10                    ; 8AC8
    SEC                         ; 8ACA
    SBC $F2                     ; 8ACB
    STA $F2                     ; 8ACD
    JSR ScalePitchStep          ; 8ACF
    JSR SubtractPitchStep       ; 8AD2
    RTS                         ; 8AD5
ScalePitchStep:
; $F2 times $05AF,X
    LDA $05AF,X                 ; 8AD6
    TAX                         ; 8AD9
    LDA $F2                     ; 8ADA
B175_8ADC:
    DEX                         ; 8ADC
    BEQ B175_8AE5               ; 8ADD
    CLC                         ; 8ADF
    ADC $F2                     ; 8AE0
    JMP B175_8ADC               ; 8AE2
B175_8AE5:
    LDX $0558                   ; 8AE5
    STA $F2                     ; 8AE8
    RTS                         ; 8AEA
AddPitchStep:
; $FC/$FD = period $0591/$0594,X + A
    CLC                         ; 8AEB
    ADC $0591,X                 ; 8AEC
    STA $FC                     ; 8AEF
    BCC B175_8AFB               ; 8AF1
    LDA $0594,X                 ; 8AF3
    STA $FD                     ; 8AF6
    INC $FD                     ; 8AF8
    RTS                         ; 8AFA
B175_8AFB:
    LDA $0594,X                 ; 8AFB
    STA $FD                     ; 8AFE
    RTS                         ; 8B00
SubtractPitchStep:
; $FC/$FD = period $0591/$0594,X - $F2
    LDA $0591,X                 ; 8B01
    SEC                         ; 8B04
    SBC $F2                     ; 8B05
    BCS B175_8B13               ; 8B07
    STA $FC                     ; 8B09
    LDA $0594,X                 ; 8B0B
    STA $FD                     ; 8B0E
    DEC $FD                     ; 8B10
    RTS                         ; 8B12
B175_8B13:
    STA $FC                     ; 8B13
    LDA $0594,X                 ; 8B15
    STA $FD                     ; 8B18
    RTS                         ; 8B1A
B175_8B1B:
    CMP #$FE                    ; 8B1B
    BEQ B175_8B2D               ; 8B1D
    BCS B175_8B52               ; 8B1F
    INC $05B3,X                 ; 8B21
    LDA $05B3,X                 ; 8B24
    STA $05B5,X                 ; 8B27
    JMP UpdatePitchEnvelope     ; 8B2A
B175_8B2D:
    INY                         ; 8B2D
    INC $05B7,X                 ; 8B2E
    LDA ($F2),Y                 ; 8B31
    CMP $05B7,X                 ; 8B33
    BNE B175_8B49               ; 8B36
    LDA #$00                    ; 8B38
    STA $05B7,X                 ; 8B3A
    STA $05B5,X                 ; 8B3D
    INC $05B3,X                 ; 8B40
    INC $05B3,X                 ; 8B43
    JMP UpdatePitchEnvelope     ; 8B46
B175_8B49:
    LDA $05B5,X                 ; 8B49
    STA $05B3,X                 ; 8B4C
    JMP UpdatePitchEnvelope     ; 8B4F
B175_8B52:
    LDA #$FF                    ; 8B52
    STA $05AD,X                 ; 8B54
    RTS                         ; 8B57
ReadChannelCommand:
; dispatches the command byte at ($F0),Y: notes, $C0-$F0 commands through a pointer table, flow commands
    LSR A                       ; 8B58
    BCC ParseCommandsFormat0    ; 8B59
    JMP ParseCommandsFormat1    ; 8B5B
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA $0558                   ; 8B5E
    CMP #$03                    ; 8B61
    BEQ B175_8B8B               ; 8B63
    LDA ($F0),Y                 ; 8B65
    AND #$F0                    ; 8B67
    CMP #$C0                    ; 8B69
    BCS B175_8B70               ; 8B6B
    JMP StartChannelNote        ; 8B6D
B175_8B70:
    AND #$30                    ; 8B70
    LSR A                       ; 8B72
    LSR A                       ; 8B73
    LSR A                       ; 8B74
    TAX                         ; 8B75
    LDA B175_9493,X             ; 8B76
    STA $F2                     ; 8B79
    INX                         ; 8B7B
    LDA B175_9493,X             ; 8B7C
    STA $F3                     ; 8B7F
    LDX $0558                   ; 8B81
    LDA ($F0),Y                 ; 8B84
    AND #$0F                    ; 8B86
    JMP ($00F2)                 ; 8B88
B175_8B8B:
    LDA ($F0),Y                 ; 8B8B
    AND #$F0                    ; 8B8D
    CMP #$F0                    ; 8B8F
    BNE B175_8BA1               ; 8B91
    LDA ($F0),Y                 ; 8B93
    AND #$0F                    ; 8B95
    CMP #$0B                    ; 8B97
    BCS B175_8B9E               ; 8B99
    JMP SetNoteLength           ; 8B9B
B175_8B9E:
    JMP RunChannelFlowCommand   ; 8B9E
B175_8BA1:
    CMP #$E0                    ; 8BA1
    BEQ B175_8BE7               ; 8BA3
    CMP #$D0                    ; 8BA5
    BEQ B175_8BAC               ; 8BA7
    JMP SetNoteLength           ; 8BA9
B175_8BAC:
    LDA ($F0),Y                 ; 8BAC
    AND #$0F                    ; 8BAE
    STA $050D,X                 ; 8BB0
    LDA $0513,X                 ; 8BB3
    AND #$7F                    ; 8BB6
    STA $0513,X                 ; 8BB8
    INY                         ; 8BBB
    JMP B175_8B8B               ; 8BBC
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA ($F0),Y                 ; 8BBF
    LSR A                       ; 8BC1
    LSR A                       ; 8BC2
    LSR A                       ; 8BC3
    LSR A                       ; 8BC4
    CMP #$0F                    ; 8BC5
    BNE B175_8BCF               ; 8BC7
    LDA #$0F                    ; 8BC9
    STA SND_CHN                 ; 8BCB
    RTS                         ; 8BCE
B175_8BCF:
    CMP #$0C                    ; 8BCF
    BNE B175_8BD4               ; 8BD1
    RTS                         ; 8BD3
B175_8BD4:
    TAX                         ; 8BD4
    LDA $0516                   ; 8BD5
    BMI B175_8C12               ; 8BD8
    LDA B175_946D,X             ; 8BDA
    LDX $0558                   ; 8BDD
    CMP #$37                    ; 8BE0
    BCS PlayDmcSample           ; 8BE2
    JMP PlayDrumSound           ; 8BE4
B175_8BE7:
    LDA $0513,X                 ; 8BE7
    ORA #$80                    ; 8BEA
    STA $0513,X                 ; 8BEC
    LDA ($F0),Y                 ; 8BEF
    AND #$0F                    ; 8BF1
    CMP #$04                    ; 8BF3
    BNE B175_8C00               ; 8BF5
    LDA #$03                    ; 8BF7
    STA $0584                   ; 8BF9
B175_8BFC:
    INY                         ; 8BFC
    JMP B175_8B8B               ; 8BFD
B175_8C00:
    CMP #$03                    ; 8C00
    BNE B175_8C09               ; 8C02
    LDA #$0F                    ; 8C04
    STA $0584                   ; 8C06
B175_8C09:
    BNE B175_8BFC               ; 8C09
    LDA #$1B                    ; 8C0B
    STA $0584                   ; 8C0D
    BNE B175_8BFC               ; 8C10
B175_8C12:
    TXA                         ; 8C12
    CLC                         ; 8C13
    ADC $0584                   ; 8C14
    BNE B175_8C22               ; 8C17
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8C19
    SBC #$35                    ; 8C1A
    STA $055E                   ; 8C1C
    LDA $055E                   ; 8C1F
B175_8C22:
    ASL A                       ; 8C22
    ASL A                       ; 8C23
    TAX                         ; 8C24
    LDA #$0F                    ; 8C25
    STA SND_CHN                 ; 8C27
    LDA B175_96C1,X             ; 8C2A
    STA DMC_FREQ                ; 8C2D
    LDA B175_96C2,X             ; 8C30
    STA DMC_RAW                 ; 8C33
    LDA B175_96C3,X             ; 8C36
    STA DMC_START               ; 8C39
    LDA B175_96C4,X             ; 8C3C
    STA DMC_LEN                 ; 8C3F
    LDA #$1F                    ; 8C42
    STA SND_CHN                 ; 8C44
    LDX #$03                    ; 8C47
    RTS                         ; 8C49
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA ($F0),Y                 ; 8C4A
    CMP #$E6                    ; 8C4C
    BCS B175_8C53               ; 8C4E
    JMP B175_8C68               ; 8C50
B175_8C53:
    CMP #$F0                    ; 8C53
    BCC B175_8C64               ; 8C55
    AND #$0F                    ; 8C57
    CMP #$0B                    ; 8C59
    BCC B175_8C60               ; 8C5B
    JMP RunChannelFlowCommand   ; 8C5D
B175_8C60:
    LDA ($F0),Y                 ; 8C60
    BNE B175_8C68               ; 8C62
B175_8C64:
    CPX #$05                    ; 8C64
    BEQ B175_8C68               ; 8C66
B175_8C68:
    AND #$F0                    ; 8C68
    CMP #$00                    ; 8C6A
    BNE B175_8CE1               ; 8C6C
    LDA ($F0),Y                 ; 8C6E
    AND #$0F                    ; 8C70
    BNE B175_8C77               ; 8C72
    JMP B175_8CE1               ; 8C74
B175_8C77:
    STA $050D,X                 ; 8C77
    LDA $0513,X                 ; 8C7A
    AND #$F9                    ; 8C7D
    STA $0513,X                 ; 8C7F
    INY                         ; 8C82
    LDA ($F0),Y                 ; 8C83
    CPX #$02                    ; 8C85
    BEQ B175_8CCF               ; 8C87
    CPX #$05                    ; 8C89
    BNE B175_8C95               ; 8C8B
    LDA #$30                    ; 8C8D
    STA $0567,X                 ; 8C8F
    JMP B175_8CD9               ; 8C92
B175_8C95:
    STA $0567,X                 ; 8C95
    INY                         ; 8C98
    LDA ($F0),Y                 ; 8C99
    CMP #$88                    ; 8C9B
    BEQ B175_8CC2               ; 8C9D
    LDA $0513,X                 ; 8C9F
    ORA #$80                    ; 8CA2
    STA $0513,X                 ; 8CA4
    LDA ($F0),Y                 ; 8CA7
B175_8CA9:
    CPX #$04                    ; 8CA9
    BNE B175_8CB0               ; 8CAB
    STA $057A                   ; 8CAD
B175_8CB0:
    JSR GetChannelApuOffset     ; 8CB0
    BCS B175_8CBB               ; 8CB3
    STA SQ1_SWEEP,X             ; 8CB5
    JSR ApuWriteDelay           ; 8CB8
B175_8CBB:
    LDX $0558                   ; 8CBB
    INY                         ; 8CBE
B175_8CBF:
    JMP ParseCommandsFormat1    ; 8CBF
B175_8CC2:
    LDA $0513,X                 ; 8CC2
    AND #$7F                    ; 8CC5
    STA $0513,X                 ; 8CC7
    LDA #$7F                    ; 8CCA
    JMP B175_8CA9               ; 8CCC
B175_8CCF:
    STA TRI_LINEAR              ; 8CCF
    JSR ApuWriteDelay           ; 8CD2
    INY                         ; 8CD5
    JMP ParseCommandsFormat1    ; 8CD6
B175_8CD9:
    CMP #$00                    ; 8CD9
    BNE B175_8CBF               ; 8CDB
    INY                         ; 8CDD
    JMP ParseCommandsFormat1    ; 8CDE
B175_8CE1:
    CPX #$05                    ; 8CE1
    BNE B175_8CEC               ; 8CE3
    LDA ($F0),Y                 ; 8CE5
    CMP #$10                    ; 8CE7
    BNE B175_8CEC               ; 8CE9
    INY                         ; 8CEB
B175_8CEC:
    LDA $050D,X                 ; 8CEC
    STA $0501,X                 ; 8CEF
    LDA ($F0),Y                 ; 8CF2
    CPX #$02                    ; 8CF4
    BEQ B175_8D1B               ; 8CF6
    LSR A                       ; 8CF8
    LSR A                       ; 8CF9
    LSR A                       ; 8CFA
    LSR A                       ; 8CFB
    STA $0561,X                 ; 8CFC
    CPX #$05                    ; 8CFF
    BEQ B175_8D0D               ; 8D01
    LDA $0567,X                 ; 8D03
    AND #$10                    ; 8D06
    BEQ B175_8D37               ; 8D08
    LDA $0561,X                 ; 8D0A
B175_8D0D:
    ORA $0567,X                 ; 8D0D
B175_8D10:
    JSR GetChannelApuOffset     ; 8D10
    BCS B175_8D1B               ; 8D13
    STA SQ1_VOL,X               ; 8D15
    JSR ApuWriteDelay           ; 8D18
B175_8D1B:
    LDX $0558                   ; 8D1B
    LDA ($F0),Y                 ; 8D1E
    AND #$0F                    ; 8D20
    CPX #$05                    ; 8D22
    BEQ B175_8D2F               ; 8D24
    STA $FD                     ; 8D26
    LDA ($F0),Y                 ; 8D28
    BEQ B175_8D2F               ; 8D2A
    INY                         ; 8D2C
    LDA ($F0),Y                 ; 8D2D
B175_8D2F:
    STA $FC                     ; 8D2F
    JSR WriteChannelPeriod      ; 8D31
    JMP SaveChannelPointer      ; 8D34
B175_8D37:
    LDA $0567,X                 ; 8D37
    JMP B175_8D10               ; 8D3A
StartTriangleNote:
; triangle linear counter from $0563 and the command's low nibble
    LDA ($F0),Y                 ; 8D3D
    AND #$0F                    ; 8D3F
    TAX                         ; 8D41
    INX                         ; 8D42
    LDA #$00                    ; 8D43
    STA $0564                   ; 8D45
    LDA $0563                   ; 8D48
    STA $F2                     ; 8D4B
    BEQ B175_8D66               ; 8D4D
    CMP #$80                    ; 8D4F
    BCS B175_8D7D               ; 8D51
    INC $F2                     ; 8D53
    LDA $F2                     ; 8D55
B175_8D57:
    DEX                         ; 8D57
    BEQ B175_8D62               ; 8D58
    CLC                         ; 8D5A
    ADC $F2                     ; 8D5B
    BCS B175_8D66               ; 8D5D
    JMP B175_8D57               ; 8D5F
B175_8D62:
    CMP #$80                    ; 8D62
    BCC B175_8D68               ; 8D64
B175_8D66:
    LDA #$90                    ; 8D66
B175_8D68:
    STA TRI_LINEAR              ; 8D68
    JSR ApuWriteDelay           ; 8D6B
    STA $0589                   ; 8D6E
    LDX $0558                   ; 8D71
    LDA $0572,X                 ; 8D74
    BPL B175_8D7A               ; 8D77
    RTS                         ; 8D79
B175_8D7A:
    JMP SetNotePeriod           ; 8D7A
B175_8D7D:
    SEC                         ; 8D7D
    SBC #$80                    ; 8D7E
    JMP B175_8D68               ; 8D80
B175_8D83:
    LDA #$01                    ; 8D83
    STA $0599,X                 ; 8D85
    LDA $0561,X                 ; 8D88
    JSR WriteChannelVolume      ; 8D8B
    LDA $0597,X                 ; 8D8E
    AND #$0F                    ; 8D91
    STA $059B,X                 ; 8D93
    LDA $0513,X                 ; 8D96
    AND #$BB                    ; 8D99
    ORA #$02                    ; 8D9B
    STA $0513,X                 ; 8D9D
    LDA $0572,X                 ; 8DA0
    AND #$DF                    ; 8DA3
    STA $0572,X                 ; 8DA5
    JMP SetNotePeriod           ; 8DA8
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA $0572,X                 ; 8DAB
    AND #$DF                    ; 8DAE
    STA $0572,X                 ; 8DB0
    LDA $05B9,X                 ; 8DB3
    LSR A                       ; 8DB6
    BCC B175_8DC1               ; 8DB7
    LDA $0572,X                 ; 8DB9
    ORA #$20                    ; 8DBC
    STA $0572,X                 ; 8DBE
B175_8DC1:
    RTS                         ; 8DC1
B175_8DC2:
    AND #$7F                    ; 8DC2
    STA $F4                     ; 8DC4
    TXA                         ; 8DC6
    SEC                         ; 8DC7
    SBC $F4                     ; 8DC8
    BCS B175_8E34               ; 8DCA
    SEC                         ; 8DCC
    SBC #$E8                    ; 8DCD
    TAX                         ; 8DCF
    LDA B175_949B,X             ; 8DD0
    STA $FC                     ; 8DD3
    INX                         ; 8DD5
    LDA B175_949B,X             ; 8DD6
    STA $FD                     ; 8DD9
    JMP B175_8E40               ; 8DDB
StartChannelNote:
; note command: length, envelopes, then SetNotePeriod
    JSR SetNoteLength           ; 8DDE
    CPX #$02                    ; 8DE1
    BNE B175_8DE8               ; 8DE3
    JMP StartTriangleNote       ; 8DE5
B175_8DE8:
    JSR SetAltDutyFlagFromBit0  ; 8DE8
    LDA $0597,X                 ; 8DEB
    BMI B175_8D83               ; 8DEE
    LDA #$00                    ; 8DF0
    STA $05BF,X                 ; 8DF2
    STA $059B,X                 ; 8DF5
    STA $059F,X                 ; 8DF8
    STA $059D,X                 ; 8DFB
    STA $0599,X                 ; 8DFE
    INC $0599,X                 ; 8E01
    STY $F4                     ; 8E04
    JSR UpdateVolumeEnvelope    ; 8E06
    LDY $F4                     ; 8E09
    LDA $0513,X                 ; 8E0B
    AND #$B9                    ; 8E0E
    STA $0513,X                 ; 8E10
    LDA $0572,X                 ; 8E13
    AND #$DF                    ; 8E16
    STA $0572,X                 ; 8E18
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $058E,X, octave shift $058B,X) to $0591/$0594,X and the APU
    LDA ($F0),Y                 ; 8E1B
    AND #$F0                    ; 8E1D
    LSR A                       ; 8E1F
    LSR A                       ; 8E20
    LSR A                       ; 8E21
    TAX                         ; 8E22
    TYA                         ; 8E23
    PHA                         ; 8E24
    LDY $0558                   ; 8E25
    LDA $058E,Y                 ; 8E28
    BEQ B175_8E35               ; 8E2B
    BMI B175_8DC2               ; 8E2D
    TXA                         ; 8E2F
    CLC                         ; 8E30
    ADC $058E,Y                 ; 8E31
B175_8E34:
    TAX                         ; 8E34
B175_8E35:
    LDA B175_94B3,X             ; 8E35
    STA $FC                     ; 8E38
    INX                         ; 8E3A
    LDA B175_94B3,X             ; 8E3B
    STA $FD                     ; 8E3E
B175_8E40:
    PLA                         ; 8E40
    TAY                         ; 8E41
    LDX $0558                   ; 8E42
    LDA $058B,X                 ; 8E45
    TAX                         ; 8E48
B175_8E49:
    CPX #$05                    ; 8E49
    BEQ B175_8E54               ; 8E4B
    LSR $FD                     ; 8E4D
    ROR $FC                     ; 8E4F
    INX                         ; 8E51
    BNE B175_8E49               ; 8E52
B175_8E54:
    LDX $0558                   ; 8E54
    LDA $FC                     ; 8E57
    STA $0591,X                 ; 8E59
    LDA $FD                     ; 8E5C
    STA $0594,X                 ; 8E5E
    CPX #$02                    ; 8E61
    BEQ B175_8E80               ; 8E63
    LDA $05BB,X                 ; 8E65
    BMI B175_8E6D               ; 8E68
    JSR StorePeriodHistory      ; 8E6A
B175_8E6D:
    LDA $0572,X                 ; 8E6D
    AND #$10                    ; 8E70
    BEQ B175_8E80               ; 8E72
    LDA $05AB,X                 ; 8E74
    BNE B175_8E80               ; 8E77
    TYA                         ; 8E79
    PHA                         ; 8E7A
    JSR UpdatePitchEnvelope     ; 8E7B
    PLA                         ; 8E7E
    TAY                         ; 8E7F
B175_8E80:
    JSR WriteChannelPeriod      ; 8E80
    JMP SaveChannelPointer      ; 8E83
WriteChannelPeriod:
; $FC/$FD to SQ1_LO/SQ1_HI+X (high byte cached in $0555,X)
    CPX #$05                    ; 8E86
    BEQ B175_8EB7               ; 8E88
    JSR ApplyPeriodOffset       ; 8E8A
    CPX #$02                    ; 8E8D
    BEQ B175_8EB7               ; 8E8F
    LDA $0572,X                 ; 8E91
    AND #$10                    ; 8E94
    BEQ B175_8EA0               ; 8E96
    LDA $05AD,X                 ; 8E98
    CMP #$FF                    ; 8E9B
    BNE B175_8EA0               ; 8E9D
    RTS                         ; 8E9F
B175_8EA0:
    LDA $FD                     ; 8EA0
    CMP $0555,X                 ; 8EA2
    BNE B175_8EB9               ; 8EA5
    LDA $0513,X                 ; 8EA7
    AND #$81                    ; 8EAA
    CMP #$81                    ; 8EAC
    BEQ B175_8EB7               ; 8EAE
    LDA $0567,X                 ; 8EB0
    AND #$10                    ; 8EB3
    BNE B175_8EC9               ; 8EB5
B175_8EB7:
    LDA $FD                     ; 8EB7
B175_8EB9:
    STA $0555,X                 ; 8EB9
    ORA #$08                    ; 8EBC
    JSR GetChannelApuOffset     ; 8EBE
    BCS B175_8EC9               ; 8EC1
    STA SQ1_HI,X                ; 8EC3
    JSR ApuWriteDelay           ; 8EC6
B175_8EC9:
    LDA $FC                     ; 8EC9
    LDX $0558                   ; 8ECB
    CPX #$02                    ; 8ECE
    BCS B175_8ED5               ; 8ED0
    STA $05A9,X                 ; 8ED2
B175_8ED5:
    JSR GetChannelApuOffset     ; 8ED5
    BCS B175_8EE0               ; 8ED8
    STA SQ1_LO,X                ; 8EDA
    JSR ApuWriteDelay           ; 8EDD
B175_8EE0:
    LDX $0558                   ; 8EE0
    RTS                         ; 8EE3
StorePeriodHistory:
; $FC/$FD into a 4-entry ring at $05C1/$05C9 (index $05BD,X)
    STY $F2                     ; 8EE4
    LDA $05BD,X                 ; 8EE6
    CPX #$01                    ; 8EE9
    BNE B175_8EEF               ; 8EEB
    ORA #$04                    ; 8EED
B175_8EEF:
    TAY                         ; 8EEF
    LDA $FD                     ; 8EF0
    STA $05C9,Y                 ; 8EF2
    LDA $FC                     ; 8EF5
    STA $05C1,Y                 ; 8EF7
    LDA $05BB,X                 ; 8EFA
    AND #$40                    ; 8EFD
    BEQ B175_8F1C               ; 8EFF
    LDA $05BB,X                 ; 8F01
    AND #$BF                    ; 8F04
    STA $05BB,X                 ; 8F06
    LDA #$03                    ; 8F09
    STA $F4                     ; 8F0B
B175_8F0D:
    INY                         ; 8F0D
    LDA $FD                     ; 8F0E
    STA $05C9,Y                 ; 8F10
    LDA $FC                     ; 8F13
    STA $05C1,Y                 ; 8F15
    DEC $F4                     ; 8F18
    BNE B175_8F0D               ; 8F1A
B175_8F1C:
    LDY $F2                     ; 8F1C
    INC $05BD,X                 ; 8F1E
    LDA $05BD,X                 ; 8F21
    AND #$03                    ; 8F24
    STA $05BD,X                 ; 8F26
    RTS                         ; 8F29
ApplyPeriodOffset:
; adds the channel's signed offset $0586,X to the period $FC/$FD
    LDA $0586,X                 ; 8F2A
    STA $F2                     ; 8F2D
    BEQ B175_8F42               ; 8F2F
    BPL B175_8F43               ; 8F31
    AND #$7F                    ; 8F33
    STA $F2                     ; 8F35
    LDA $FC                     ; 8F37
    CLC                         ; 8F39
    ADC $F2                     ; 8F3A
    STA $FC                     ; 8F3C
    BCC B175_8F42               ; 8F3E
    INC $FD                     ; 8F40
B175_8F42:
    RTS                         ; 8F42
B175_8F43:
    LDA $FC                     ; 8F43
    SEC                         ; 8F45
    SBC $F2                     ; 8F46
    STA $FC                     ; 8F48
    BCS B175_8F4E               ; 8F4A
    DEC $FD                     ; 8F4C
B175_8F4E:
    RTS                         ; 8F4E
B175_8F4F:
    JSR SaveChannelPointer      ; 8F4F
    DEY                         ; 8F52
    JMP PlayDrumNote            ; 8F53
SetNoteLength:
; length $0501,X = $050D,X times the low nibble of the command; restarts the pitch envelope
    LDA ($F0),Y                 ; 8F56
    AND #$0F                    ; 8F58
SetNoteLengthA:
; SetNoteLength with the multiplier in A
    STA $F2                     ; 8F5A
    BEQ B175_8F6B               ; 8F5C
    LDA $050D,X                 ; 8F5E
B175_8F61:
    CLC                         ; 8F61
    ADC $050D,X                 ; 8F62
    DEC $F2                     ; 8F65
    BNE B175_8F61               ; 8F67
    BEQ B175_8F6E               ; 8F69
B175_8F6B:
    LDA $050D,X                 ; 8F6B
B175_8F6E:
    STA $0501,X                 ; 8F6E
    CPX #$02                    ; 8F71
    BCS B175_8F90               ; 8F73
    LDA $0572,X                 ; 8F75
    AND #$10                    ; 8F78
    BEQ B175_8F90               ; 8F7A
    LDA $05AB,X                 ; 8F7C
    STA $05AD,X                 ; 8F7F
    INC $05AD,X                 ; 8F82
    LDA #$00                    ; 8F85
    STA $05B3,X                 ; 8F87
    STA $05B7,X                 ; 8F8A
    STA $05B5,X                 ; 8F8D
B175_8F90:
    CPX #$02                    ; 8F90
    BEQ B175_8FA6               ; 8F92
    CPX #$03                    ; 8F94
    BEQ B175_8F4F               ; 8F96
    LDA $05A3,X                 ; 8F98
    JSR ScaleNoteLength         ; 8F9B
    STA $05A1,X                 ; 8F9E
    LDA #$01                    ; 8FA1
    STA $05A7,X                 ; 8FA3
B175_8FA6:
    RTS                         ; 8FA6
ScaleNoteLength:
; length $0501,X times the low nibble of A, divided by 16
    AND #$0F                    ; 8FA7
    STA $F2                     ; 8FA9
    LDA #$00                    ; 8FAB
    STA $F4                     ; 8FAD
    STA $F5                     ; 8FAF
B175_8FB1:
    DEC $F2                     ; 8FB1
    BMI B175_8FC3               ; 8FB3
    CLC                         ; 8FB5
    LDA $0501,X                 ; 8FB6
    ADC $F4                     ; 8FB9
    STA $F4                     ; 8FBB
    BCC B175_8FB1               ; 8FBD
    INC $F5                     ; 8FBF
    BNE B175_8FB1               ; 8FC1
B175_8FC3:
    ASL A                       ; 8FC3
    ROL $F5                     ; 8FC4
    ASL A                       ; 8FC6
    ROL $F5                     ; 8FC7
    ASL A                       ; 8FC9
    ROL $F5                     ; 8FCA
    ASL A                       ; 8FCC
    ROL $F5                     ; 8FCD
    LDA $F5                     ; 8FCF
    RTS                         ; 8FD1
GetChannelApuOffset:
; X = channel -> APU register offset (table: 0,4,8,$C,0,$C); carry set (skip the write) for channel 0 while channel 4 ($050B) plays
    PHA                         ; 8FD2
    CPX #$00                    ; 8FD3
    BEQ B175_8FDE               ; 8FD5
B175_8FD7:
    CLC                         ; 8FD7
B175_8FD8:
    LDA B175_9479,X             ; 8FD8
    TAX                         ; 8FDB
    PLA                         ; 8FDC
    RTS                         ; 8FDD
B175_8FDE:
    LDA $050B                   ; 8FDE
    BEQ B175_8FD7               ; 8FE1
    SEC                         ; 8FE3
    BNE B175_8FD8               ; 8FE4
B175_8FE6:
    JSR SetNoteLengthA          ; 8FE6
    LDA #$00                    ; 8FE9
    CPX #$02                    ; 8FEB
    BNE B175_8FF5               ; 8FED
    JSR SilenceTriangle         ; 8FEF
    JMP B175_9002               ; 8FF2
B175_8FF5:
    LDA #$30                    ; 8FF5
    JSR GetChannelApuOffset     ; 8FF7
    BCS B175_9002               ; 8FFA
    STA SQ1_VOL,X               ; 8FFC
    JSR ApuWriteDelay           ; 8FFF
B175_9002:
    LDX $0558                   ; 9002
    LDA $0513,X                 ; 9005
    ORA #$40                    ; 9008
    STA $0513,X                 ; 900A
    JMP SaveChannelPointer      ; 900D
B175_9010:
; data region $2EB010-$2EB0A4 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $8B70, reached by BEQ fall-through at $9259
    .byte $9D,$0D,$05,$C8,$B1,$F0,$E0,$02,$F0,$55,$29,$F0,$9D,$67,$05,$B1
    .byte $F0,$29,$0F,$9D,$61,$05,$C8,$B1,$F0,$29,$40,$D0,$05,$B1,$F0,$4C
    .byte $3E,$90,$BD,$72,$05,$09,$80,$9D,$72,$05,$B1,$F0,$29,$BF,$9D,$97
    .byte $05,$10,$04,$A9,$00,$F0,$03,$BD,$61,$05,$9D,$6D,$05,$C8,$B1,$F0
    .byte $29,$0F,$9D,$A3,$05,$B1,$F0,$4A,$4A,$4A,$4A,$9D,$A5,$05,$BD,$A5
    .byte $05,$D0,$05,$A9,$01,$9D,$A5,$05,$9D,$A7,$05,$C8,$4C,$5E,$8B,$8D
    .byte $63,$05,$C8,$4C,$5E,$8B
B175_9076:
    .byte $85,$F2,$BD,$72,$05,$29,$7F,$9D,$72,$05,$A5,$F2,$C9,$06,$B0,$07
    .byte $9D,$8B,$05,$C8,$4C,$5E,$8B,$29,$0F,$38,$E9,$06,$0A,$AA,$BD,$A5
    .byte $90,$85,$F2,$E8,$BD,$A5,$90,$85,$F3,$AE,$58,$05,$6C,$F2,$00
; data region $2EB0A5-$2EB0B8 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $908D)
    .byte $B9,$90,$D0,$90,$E2,$90,$E6,$90,$18,$91,$2B,$91,$7B,$91,$AB,$91
    .byte $B8,$91,$AB,$91
; data region $2EB0B9-$2EB1C6 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $908D, reached by BEQ fall-through at $9259
    .byte $C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD,$0D,$05,$29,$0F
    .byte $9D,$0D,$05,$C8,$4C,$5E,$8B,$C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05
    .byte $29,$7F,$9D,$72,$05,$C8,$4C,$5E,$8B,$C8,$4C,$4E,$90,$C8,$B1,$F0
    .byte $F0,$15,$29,$0F,$F0,$21,$B1,$F0,$9D,$B9,$05,$BD,$72,$05,$09,$20
    .byte $9D,$72,$05,$C8,$4C,$5E,$8B,$BD,$72,$05,$29,$DF,$9D,$72,$05,$A9
    .byte $00,$9D,$B9,$05,$4C,$FC,$90,$B1,$F0,$9D,$67,$05,$4C,$FC,$90,$C8
    .byte $B1,$F0,$30,$08,$0A,$9D,$8E,$05,$C8,$4C,$5E,$8B,$0A,$09,$80,$4C
    .byte $1E,$91,$C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05
    .byte $09,$10,$9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00
    .byte $F0,$16,$85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6
    .byte $F2,$D0,$F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D
    .byte $AF,$05,$C8,$4C,$5E,$8B,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C
    .byte $5E,$8B,$C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04
    .byte $B1,$F0,$F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D
    .byte $BB,$05,$A9,$00,$9D,$BD,$05,$C8,$4C,$5E,$8B,$A9,$80,$9D,$BB,$05
    .byte $D0,$F5,$C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$5E,$8B,$C8
    .byte $B1,$F0,$8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$5E,$8B
B175_91C7:
    LDA $0531,X                 ; 91C7
    STA $0525,X                 ; 91CA
    LDA $0537,X                 ; 91CD
    STA $052B,X                 ; 91D0
    JMP B175_9209               ; 91D3
B175_91D6:
    INY                         ; 91D6
    LDA ($F0),Y                 ; 91D7
    CMP #$FF                    ; 91D9
    BNE B175_91FF               ; 91DB
    INY                         ; 91DD
    LDA ($F0),Y                 ; 91DE
    STA $0525,X                 ; 91E0
    STA $F2                     ; 91E3
    INY                         ; 91E5
    LDA ($F0),Y                 ; 91E6
    STA $052B,X                 ; 91E8
    STA $F1                     ; 91EB
    LDA $F2                     ; 91ED
    STA $F0                     ; 91EF
    LDY #$00                    ; 91F1
B175_91F3:
    LDA $0513,X                 ; 91F3
    LSR A                       ; 91F6
    BCS B175_91FC               ; 91F7
    JMP ParseCommandsFormat0    ; 91F9
B175_91FC:
    JMP ParseCommandsFormat1    ; 91FC
B175_91FF:
    INC $0519,X                 ; 91FF
    CMP $0519,X                 ; 9202
    BEQ B175_9217               ; 9205
    BCS B175_91C7               ; 9207
B175_9209:
    LDY #$00                    ; 9209
    LDA $0525,X                 ; 920B
    STA $F0                     ; 920E
    LDA $052B,X                 ; 9210
    STA $F1                     ; 9213
    BNE B175_91F3               ; 9215
B175_9217:
    LDA #$00                    ; 9217
    STA $0519,X                 ; 9219
    LDA $0513,X                 ; 921C
    AND #$F7                    ; 921F
    STA $0513,X                 ; 9221
    INY                         ; 9224
    TYA                         ; 9225
    CLC                         ; 9226
    ADC $F0                     ; 9227
    STA $F0                     ; 9229
    LDA #$00                    ; 922B
    TAY                         ; 922D
    ADC $F1                     ; 922E
    STA $F1                     ; 9230
    LDA $0513,X                 ; 9232
    LSR A                       ; 9235
    BCS B175_923B               ; 9236
    JMP ParseCommandsFormat0    ; 9238
B175_923B:
    LDA $0513,X                 ; 923B
    AND #$FB                    ; 923E
    STA $0513,X                 ; 9240
    JMP ParseCommandsFormat1    ; 9243
RunChannelFlowCommand:
; commands $FB-$FF: loop start/repeat, call/return, end
    CMP #$0E                    ; 9246
    BEQ B175_91D6               ; 9248
    BCC B175_924F               ; 924A
    JMP EndChannelSound         ; 924C
B175_924F:
    CMP #$0D                    ; 924F
    BEQ B175_928C               ; 9251
    CMP #$0C                    ; 9253
    BEQ B175_9280               ; 9255
    CMP #$0B                    ; 9257
    BEQ B175_9266               ; 9259
    LDA ($F0),Y                 ; 925B
    AND #$0F                    ; 925D
    STA $056D,X                 ; 925F
    INY                         ; 9262
    JMP ParseCommandsFormat0    ; 9263
B175_9266:
    INY                         ; 9266
    TYA                         ; 9267
    CLC                         ; 9268
    ADC $F0                     ; 9269
    STA $0531,X                 ; 926B
    LDA #$00                    ; 926E
    ADC $F1                     ; 9270
    STA $0537,X                 ; 9272
    LDA $0513,X                 ; 9275
    ORA #$08                    ; 9278
    STA $0513,X                 ; 927A
    JMP ReadChannelCommand      ; 927D
B175_9280:
    INY                         ; 9280
    LDA $0513,X                 ; 9281
    AND #$DF                    ; 9284
    STA $0513,X                 ; 9286
    JMP ReadChannelCommand      ; 9289
B175_928C:
    LDA $0513,X                 ; 928C
    AND #$20                    ; 928F
    BEQ B175_9296               ; 9291
    JMP B175_92B4               ; 9293
B175_9296:
    JSR LoadChannelPointer      ; 9296
    INY                         ; 9299
    TYA                         ; 929A
    CLC                         ; 929B
    ADC $F0                     ; 929C
    STA $0549,X                 ; 929E
    LDA #$00                    ; 92A1
    TAY                         ; 92A3
    ADC $F1                     ; 92A4
    STA $054F,X                 ; 92A6
    LDA $0513,X                 ; 92A9
    ORA #$20                    ; 92AC
    STA $0513,X                 ; 92AE
    JMP B175_9209               ; 92B1
B175_92B4:
    LDA $0549,X                 ; 92B4
    STA $F0                     ; 92B7
    LDA $054F,X                 ; 92B9
    STA $F1                     ; 92BC
    LDA $0513,X                 ; 92BE
    AND #$DF                    ; 92C1
    STA $0513,X                 ; 92C3
; data region $2EB2C6-$2EB2C6 (code): code reachable from executed code but not decoded: STA fall-through at $92C3, reached by BEQ at $9251
    .byte $A0,$00
; data region $2EB2C8-$2EB2CA (code): code reachable from executed code but not decoded: LDY fall-through at $92C6, reached by BEQ at $9251
    .byte $4C,$58,$8B
EndChannelSound:
; clears $0507,X and jumps to the channel's stop handler (table)
    LDA $0507,X                 ; 92CB
    STA $F4                     ; 92CE
    LDA #$00                    ; 92D0
    STA $0507,X                 ; 92D2
    TXA                         ; 92D5
    ASL A                       ; 92D6
    TAX                         ; 92D7
    LDA B175_9487,X             ; 92D8
    STA $F2                     ; 92DB
    INX                         ; 92DD
    LDA B175_9487,X             ; 92DE
    STA $F3                     ; 92E1
    LDX $0558                   ; 92E3
    JMP ($00F2)                 ; 92E6
B175_92E9:
    LDA #$30                    ; 92E9
    JSR GetChannelApuOffset     ; 92EB
    BCS B175_92F6               ; 92EE
    STA SQ1_VOL,X               ; 92F0
    JSR ApuWriteDelay           ; 92F3
B175_92F6:
    LDX $0558                   ; 92F6
    RTS                         ; 92F9
SilenceTriangle:
; $4015 = $0B, linear counter 0, $4015 = $0F
    LDA #$0B                    ; 92FA
    STA SND_CHN                 ; 92FC
    LDA #$00                    ; 92FF
    STA TRI_LINEAR              ; 9301
    LDA #$0F                    ; 9304
    STA SND_CHN                 ; 9306
    RTS                         ; 9309
B175_930A:
    LDX $055D                   ; 930A
    LDA #$30                    ; 930D
    STA SQ1_VOL,X               ; 930F
    JSR ApuWriteDelay           ; 9312
    LDA #$7F                    ; 9315
    STA SQ1_SWEEP,X             ; 9317
    JSR ApuWriteDelay           ; 931A
    LDA $0517                   ; 931D
    AND #$F9                    ; 9320
    STA $0517                   ; 9322
    STX $058A                   ; 9325
    LDA $0507,X                 ; 9328
    BEQ B175_9333               ; 932B
    LDY $055D                   ; 932D
    JSR RestoreMusicChannel     ; 9330
B175_9333:
    LDX $0558                   ; 9333
    RTS                         ; 9336
B175_9337:
    .byte $A9
; data region $2EB338-$2EB33F (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $92D5
    .byte $30,$8D,$0C,$40,$20,$5D,$93,$60
SaveChannelPointer:
; ($F0)+Y+1 to the channel data pointer $0525/$052B,X
    INY                         ; 9340
    TYA                         ; 9341
    CLC                         ; 9342
    ADC $F0                     ; 9343
    STA $0525,X                 ; 9345
    LDA #$00                    ; 9348
    ADC $F1                     ; 934A
    STA $052B,X                 ; 934C
    RTS                         ; 934F
LoadChannelPointer:
; the next two data bytes become the channel data pointer $0525/$052B,X
    INY                         ; 9350
    LDA ($F0),Y                 ; 9351
    STA $0525,X                 ; 9353
    INY                         ; 9356
    LDA ($F0),Y                 ; 9357
    STA $052B,X                 ; 9359
    RTS                         ; 935C
ApuWriteDelay:
; ten NOPs, called after each APU register write
    NOP                         ; 935D
    NOP                         ; 935E
    NOP                         ; 935F
    NOP                         ; 9360
    NOP                         ; 9361
    NOP                         ; 9362
    NOP                         ; 9363
    NOP                         ; 9364
    NOP                         ; 9365
    NOP                         ; 9366
    RTS                         ; 9367
RunSoundDriver:
; called by the NMI with the sound bank at $8000: power/idle checks, then sound request $05CD ($FF none, $FE stop all, else start it) and every channel update
    JSR CheckPowerAndIdle       ; 9368
    LDA $05CD                   ; 936B
    CMP #$FF                    ; 936E
    BEQ B175_937E               ; 9370
    CMP #$FE                    ; 9372
    BEQ B175_9382               ; 9374
    JSR PlayQueuedSound         ; 9376
    LDA #$FF                    ; 9379
    STA $05CD                   ; 937B
B175_937E:
    JSR UpdateSoundChannels     ; 937E
    RTS                         ; 9381
B175_9382:
    LDA #$00                    ; 9382
    STA $0507                   ; 9384
    STA $0508                   ; 9387
    STA $0509                   ; 938A
    STA $050A                   ; 938D
    STA $050B                   ; 9390
    STA $050C                   ; 9393
    JSR SilenceApu              ; 9396
    JSR UpdateSoundChannels     ; 9399
    LDA #$FF                    ; 939C
    STA $05CD                   ; 939E
    RTS                         ; 93A1
PlayQueuedSound:
; sound number from table[$05CD] to StartSound
    LDY $05CD                   ; 93A2
    LDA B175_974E,Y             ; 93A5
    JSR StartSound              ; 93A8
    RTS                         ; 93AB
PlayDrumSound:
; drum sound below $37 for the noise-channel note (PlayDrumNote): saved, SelectSoundStubY with $3D (result unused), then the sound is started like any other sound
    STA $05CB                   ; 93AC
    LDA #$3D                    ; 93AF
    JSR SelectSoundStubY        ; 93B1
    LDA $05CB                   ; 93B4
    JSR StartSound              ; 93B7
    TAY                         ; 93BA
    LDA #$07                    ; 93BB
    RTS                         ; 93BD
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 93BE
    CMP #$32                    ; 93C0
    BEQ B175_93CA               ; 93C2
    CMP #$36                    ; 93C4
    BEQ B175_93CA               ; 93C6
    LDY #$3D                    ; 93C8
B175_93CA:
    LDA #$07                    ; 93CA
    RTS                         ; 93CC
CheckPowerAndIdle:
; calls CheckPowerSwitch and UpdateIdleCounter
    JSR CheckPowerSwitch        ; 93CD
    JSR UpdateIdleCounter       ; 93D0
    RTS                         ; 93D3
CheckPowerSwitch:
; compares $412C bit 7 with the last state in $0FF0
    LDA $0FF0                   ; 93D4
    EOR VT_412C                 ; 93D7
    AND #$80                    ; 93DA
    BEQ B175_9412               ; 93DC
    LDA VT_412C                 ; 93DE
    AND #$80                    ; 93E1
    STA $0FF0                   ; 93E3
    LDA $0FF0                   ; 93E6
    AND #$80                    ; 93E9
    BNE B175_940C               ; 93EB
    LDA $0FF1                   ; 93ED
    CMP $0FF4                   ; 93F0
    BCS B175_93F8               ; 93F3
    JMP ReturnToMenu            ; 93F5
B175_93F8:
    LDA #$04                    ; 93F8
    STA VT_411C                 ; 93FA
    LDA #$00                    ; 93FD
    STA $0FFC                   ; 93FF
    STA $0FFD                   ; 9402
    STA $0FFE                   ; 9405
    STA $0FFF                   ; 9408
    RTS                         ; 940B
B175_940C:
    LDA #$00                    ; 940C
    STA $0FF1                   ; 940E
    RTS                         ; 9411
B175_9412:
    LDA $0FF0                   ; 9412
    BEQ B175_9421               ; 9415
    LDA $0FF1                   ; 9417
    CMP #$FF                    ; 941A
    BEQ B175_9421               ; 941C
    INC $0FF1                   ; 941E
B175_9421:
    RTS                         ; 9421
UpdateIdleCounter:
; $0FF2/$0FF3 cleared by any held button (PadHeld), else +1 and compared with $0FF7
    LDA VT_412C                 ; 9422
    AND #$80                    ; 9425
    BNE B175_946C               ; 9427
    LDA PadHeld                 ; 9429
    BEQ B175_9436               ; 942B
    LDA #$00                    ; 942D
    STA $0FF2                   ; 942F
    STA $0FF3                   ; 9432
    RTS                         ; 9435
B175_9436:
    LDA $0FF2                   ; 9436
    CLC                         ; 9439
    ADC #$01                    ; 943A
    STA $0FF2                   ; 943C
    LDA $0FF3                   ; 943F
    ADC #$00                    ; 9442
    STA $0FF3                   ; 9444
    LDA $0FF3                   ; 9447
    CMP $0FF7                   ; 944A
    BCC B175_946C               ; 944D
    BNE B175_9459               ; 944F
    LDA $0FF2                   ; 9451
    CMP $0FF6                   ; 9454
    BCC B175_946C               ; 9457
B175_9459:
    LDA #$04                    ; 9459
    STA VT_411C                 ; 945B
    LDA #$00                    ; 945E
    STA $0FFC                   ; 9460
    STA $0FFD                   ; 9463
    STA $0FFE                   ; 9466
    STA $0FFF                   ; 9469
B175_946C:
    RTS                         ; 946C
B175_946D:
    .byte $01
; data region $2EB46E-$2EB478 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $946D,X at $8BDA)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B175_9479:
; data region $2EB479-$2EB479 (table): channel register offsets, one byte per channel 0-5 (LDA $9479,X at $882C, $8FD8)
    .byte $00,$04,$08,$0C,$00,$0C
B175_947F:
; data region $2EB47F-$2EB486 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $88AD)
    .addr UpdateVolumeEnvelope  ; 947F
    .addr B175_89A7             ; 9481
    .addr B175_89BB             ; 9483
    .addr B175_8A0C             ; 9485
B175_9487:
; data region $2EB487-$2EB48E (table): sound jump table, one word per channel 0-5 (code at $92D5)
    .addr B175_92E9             ; 9487
    .addr B175_92E9             ; 9489
    .addr SilenceTriangle       ; 948B
    .addr B175_9337             ; 948D
    .addr B175_930A             ; 948F
    .addr B175_92E9             ; 9491
B175_9493:
; data region $2EB493-$2EB49A (table): sound command group jump table, 4 words, index (command & $30) / 8 (code at $8B70)
    .addr B175_8FE6             ; 9493
    .addr B175_9010             ; 9495
    .addr B175_9076             ; 9497
    .addr RunChannelFlowCommand ; 9499
B175_949B:
; data region $2EB49B-$2EB4E2 (table): note period table, 36 words: read at $8E35 (base $94B3, note*2 + transpose) and at $8DD0 (negative transpose, base $949B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B175_94B3:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B175_94E3:
; data region $2EB4E3-$2EB4E6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9731             ; 94E5
B175_94E7:
; data region $2EB4E7-$2EB4EA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9731             ; 94E9
B175_94EB:
; data region $2EB4EB-$2EB4EE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9737             ; 94ED
B175_94EF:
; data region $2EB4EF-$2EB4F2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9744             ; 94F1
B175_94F3:
; data region $2EB4F3-$2EB4F6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $00,$05
    .addr B175_9744             ; 94F5
B175_94F7:
; data region $2EB4F7-$2EB6C0 (table): envelope pointer table ($94F7, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $88FB and the pitch envelope code at $8A8F; each record ends with $FF or $FE count
    .addr B175_9559             ; 94F7
    .addr B175_955F             ; 94F9
    .addr B175_9565             ; 94FB
    .addr B175_956B             ; 94FD
    .addr B175_9571             ; 94FF
    .addr B175_9578             ; 9501
    .addr B175_957E             ; 9503
    .addr B175_9584             ; 9505
    .addr B175_958A             ; 9507
    .addr B175_9591             ; 9509
    .addr B175_9595             ; 950B
    .addr B175_959B             ; 950D
    .addr B175_95A1             ; 950F
    .addr B175_95AB             ; 9511
    .addr B175_95B1             ; 9513
    .addr B175_95B7             ; 9515
    .addr B175_95BC             ; 9517
    .addr B175_95C3             ; 9519
    .addr B175_95CA             ; 951B
    .addr B175_95D0             ; 951D
    .addr B175_95D5             ; 951F
    .addr B175_95DB             ; 9521
    .addr B175_95E2             ; 9523
    .addr B175_95E8             ; 9525
    .addr B175_95EF             ; 9527
    .addr B175_95F5             ; 9529
    .addr B175_95FE             ; 952B
    .addr B175_9603             ; 952D
    .addr B175_960A             ; 952F
    .addr B175_9610             ; 9531
    .addr B175_9617             ; 9533
    .addr B175_961D             ; 9535
    .addr B175_9623             ; 9537
    .addr B175_962C             ; 9539
    .addr B175_9634             ; 953B
    .addr B175_963A             ; 953D
    .addr B175_963F             ; 953F
    .addr B175_9645             ; 9541
    .addr B175_964C             ; 9543
    .addr B175_9653             ; 9545
    .addr B175_9659             ; 9547
    .addr B175_9660             ; 9549
    .addr B175_966F             ; 954B
    .addr B175_967E             ; 954D
    .addr B175_968D             ; 954F
    .addr B175_969C             ; 9551
    .addr B175_96A1             ; 9553
    .addr B175_96A2             ; 9555
    .addr B175_96B2             ; 9557
B175_9559:
    .byte $14,$25,$34,$30,$11,$FF
B175_955F:
    .byte $16,$25,$34,$30,$11,$FF
B175_9565:
    .byte $15,$16,$15,$14,$13,$FF
B175_956B:
    .byte $14,$25,$34,$43,$52,$FF
B175_9571:
    .byte $18,$17,$16,$15,$14,$13,$FF
B175_9578:
    .byte $14,$25,$36,$35,$34,$FF
B175_957E:
    .byte $17,$28,$37,$30,$12,$FF
B175_9584:
    .byte $17,$16,$15,$14,$13,$FF
B175_958A:
    .byte $14,$15,$16,$15,$14,$13,$FF
B175_9591:
    .byte $16,$25,$34,$FF
B175_9595:
    .byte $16,$15,$34,$43,$52,$FF
B175_959B:
    .byte $14,$14,$34,$43,$52,$FF
B175_95A1:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B175_95AB:
    .byte $16,$15,$34,$43,$52,$FF
B175_95B1:
    .byte $1A,$24,$23,$12,$11,$FF
B175_95B7:
    .byte $19,$25,$34,$43,$FF
B175_95BC:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B175_95C3:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B175_95CA:
    .byte $16,$15,$24,$33,$43,$FF
B175_95D0:
    .byte $17,$15,$14,$43,$FF
B175_95D5:
    .byte $1B,$16,$25,$34,$43,$FF
B175_95DB:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B175_95E2:
    .byte $19,$16,$25,$34,$43,$FF
B175_95E8:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B175_95EF:
    .byte $16,$16,$15,$14,$13,$FF
B175_95F5:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B175_95FE:
    .byte $18,$35,$24,$13,$FF
B175_9603:
    .byte $17,$16,$35,$34,$33,$12,$FF
B175_960A:
    .byte $15,$16,$15,$14,$13,$FF
B175_9610:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B175_9617:
    .byte $1A,$18,$17,$16,$15,$FF
B175_961D:
    .byte $18,$16,$25,$34,$43,$FF
B175_9623:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B175_962C:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B175_9634:
    .byte $16,$15,$24,$33,$42,$FF
B175_963A:
    .byte $14,$25,$34,$43,$FF
B175_963F:
    .byte $15,$27,$16,$15,$14,$FF
B175_9645:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B175_964C:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B175_9653:
    .byte $14,$16,$15,$14,$13,$FF
B175_9659:
    .byte $14,$14,$35,$44,$53,$42,$FF
B175_9660:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B175_966F:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_967E:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_968D:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B175_969C:
    .byte $FB,$10,$17,$FE,$FF
B175_96A1:
    .byte $FF
B175_96A2:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B175_96B2:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B175_96C1:
; data region $2EB6C1-$2EB730 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8C2A with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B175_96C2:
    .byte $00
B175_96C3:
    .byte $05
B175_96C4:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B175_9731:
    .byte $01,$45,$24,$21,$11,$FF
B175_9737:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B175_9744:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B175_974E:
; data region $2EB74E-$2EB77D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $974E,Y at $93A5; 48 entries up to the sound pointer table
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B175_977E:
; data region $2EB77E-$2EB7D7 (table): sound pointer table, 45 words up to the first sound header (StartSound takes sounds below $37; LDA $977E,Y at $8714)
    .byte $00,$00
    .addr B175_94E3             ; 9780
    .addr B175_94E7             ; 9782
    .addr B175_94EB             ; 9784
    .addr B175_94EF             ; 9786
    .addr B175_94F3             ; 9788
    .addr B175_9F03             ; 978A
    .addr B175_9EF5             ; 978C
    .addr B175_9F30             ; 978E
    .addr B175_9F0D             ; 9790
    .addr B175_9F17             ; 9792
    .addr B175_9F38             ; 9794
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$02,$00
    .addr B175_97D8             ; 97D0
    .byte $01,$4C,$98,$02
    .addr B175_98C0             ; 97D6
B175_97D8:
    .byte $E9,$30,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$21,$21,$21,$21,$21,$21,$21,$21,$41,$41,$41,$41,$41,$41,$41
    .byte $41,$51,$51,$71,$51,$41,$41,$51,$41,$21,$21,$91,$21,$21,$21,$91
    .byte $21,$41,$41,$B1,$41,$41,$41,$B1,$41,$E2,$01,$E3,$B1,$A1,$91,$81
    .byte $71,$61,$51,$E2,$21,$11,$01,$E3,$B1,$A1,$91,$81,$71,$21,$E2,$21
    .byte $21,$01,$E3,$21,$21,$B1,$91,$41,$41,$E2,$01,$E3,$41,$41,$41,$B1
    .byte $41,$21,$51,$91,$C1,$01,$51,$91,$C1,$E4,$B1,$E3,$21,$73,$07,$FE
    .byte $FF,$D8,$97,$FD,$EA,$03,$D5,$B1,$17,$72,$E3,$01,$C1,$41,$C1,$51
    .byte $C1,$91,$C1,$21,$C1,$21,$C1,$E4,$B1,$C1,$E3,$71,$C1,$41,$01,$41
    .byte $01,$E4,$71,$E3,$01,$41,$01,$21,$21,$41,$21,$01,$01,$21,$01,$21
    .byte $91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71,$E4,$B1,$E3
    .byte $71,$41,$71,$01,$C1,$01,$C1,$01,$C1,$01,$C1,$71,$C1,$71,$C1,$71
    .byte $C1,$71,$C1,$21,$C1,$21,$21,$21,$C1,$C1,$41,$01,$C1,$41,$C1,$41
    .byte $C1,$71,$C1,$21,$C1,$C1,$51,$01,$C1,$C1,$51,$21,$C1,$71,$71,$01
    .byte $C1,$41,$71,$FE,$FF,$4C,$98,$FD
B175_98C0:
    .incbin "baserom.bin", $2EB8C0, $0635   ; never accessed in recorded play
B175_9EF5:
    .byte $00,$04
    .addr B175_9EF9             ; 9EF7
B175_9EF9:
    .byte $08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
B175_9F03:
    .byte $00,$04
    .addr B175_9F07             ; 9F05
B175_9F07:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B175_9F0D:
    .byte $00,$04
    .addr B175_9F11             ; 9F0F
B175_9F11:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B175_9F17:
; data region $2EBF17-$2EBF1D (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $977E and read by StartSound $86F7
    .byte $01,$04
    .addr B175_9F1E             ; 9F19
    .byte $05
    .addr B175_9F2A             ; 9F1C
B175_9F1E:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B175_9F2A:
    .byte $01,$AC,$00,$03,$32,$FF
B175_9F30:
    .byte $00,$05
    .addr B175_9F34             ; 9F32
B175_9F34:
    .byte $02,$8E,$7E,$FF
B175_9F38:
    .byte $00,$04
    .addr B175_9F3C             ; 9F3A
B175_9F3C:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00
