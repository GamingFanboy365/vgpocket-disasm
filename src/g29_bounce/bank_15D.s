; Bounce -- bank $15D, file $2BA000-$2BBFFF, CPU $8000-$9FFF
; code 3154 bytes, CPU data 1489, graphics 0, untouched 4661
.segment "BANK_15D"

    .byte $05,$57,$80,$7B,$80,$9F,$80,$C3,$80,$E7,$80,$0B,$81,$2F,$81,$53
    .byte $81,$77,$81,$9B,$81,$BF,$81,$E3,$81,$07,$82,$2B,$82,$4F,$82,$73
    .byte $82
; data region $2BA021-$2BA056 (table): sprite frame pointer table at $8001 of this bank, 43 words up to the first frame record, read by DrawSpriteRecord $FBC3 callers with the frame number
    .byte $97,$82,$DB,$82,$1F,$83,$5B,$83,$97,$83,$CB,$83,$FF,$83,$43,$84
    .byte $87,$84,$C3,$84,$FF,$84,$33,$85,$67,$85,$83,$85,$9F,$85,$BB,$85
    .byte $D7,$85,$F3,$85,$0F,$86,$2B,$86,$47,$86,$63,$86,$7F,$86,$A3,$86
    .byte $C7,$86,$EB,$86,$0F,$87,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8,$00,$00,$F8,$00
    .byte $01,$00,$00,$F8,$02,$00,$00,$00,$03,$00,$00,$00,$33,$87,$00,$00
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8
    .byte $04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00,$00,$00
    .byte $33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $6C,$04,$F8,$F8,$08,$00,$F8,$00,$09,$00,$00,$F8,$0A,$00,$00,$00
    .byte $0B,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$6C,$04,$F8,$F8,$0C,$00,$F8,$00,$0D,$00,$00,$F8
    .byte $0E,$00,$00,$00,$0F,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8,$10,$00,$F8,$00
    .byte $11,$00,$00,$F8,$12,$00,$00,$00,$13,$00,$00,$00,$33,$87,$00,$00
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8
    .byte $14,$00,$F8,$00,$15,$00,$00,$F8,$16,$00,$00,$00,$17,$00,$00,$00
    .byte $33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $6C,$04,$F8,$F8,$18,$00,$F8,$00,$19,$00,$00,$F8,$1A,$00,$00,$00
    .byte $1B,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$6C,$04,$F8,$F8,$1C,$00,$F8,$00,$1D,$00,$00,$F8
    .byte $1E,$00,$00,$00,$1F,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8,$20,$00,$F8,$00
    .byte $21,$00,$00,$F8,$22,$00,$00,$00,$23,$00,$00,$00,$33,$87,$00,$00
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8
    .byte $24,$00,$F8,$00,$25,$00,$00,$F8,$26,$00,$00,$00,$27,$00,$00,$00
    .byte $33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $6C,$04,$F8,$F8,$28,$00,$F8,$00,$29,$00,$00,$F8,$2A,$00,$00,$00
    .byte $2B,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$6C,$04,$F8,$F8,$2C,$00,$F8,$00,$2D,$00,$00,$F8
    .byte $2E,$00,$00,$00,$2F,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8,$30,$00,$F8,$00
    .byte $31,$00,$00,$F8,$32,$00,$00,$00,$33,$00,$00,$00,$33,$87,$00,$00
    .byte $00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8
    .byte $34,$00,$F8,$00,$35,$00,$00,$F8,$36,$00,$00,$00,$37,$00,$00,$00
    .byte $33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08
    .byte $6C,$04,$F8,$F8,$38,$00,$F8,$00,$39,$00,$00,$F8,$3A,$00,$00,$00
    .byte $3B,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08
    .byte $08,$08,$08,$08,$6C,$04,$F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8
    .byte $3E,$00,$00,$00,$3F,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00
    .byte $01,$00,$0F,$30,$01,$00,$0F,$30,$6C
; data region $2BA2AA-$2BA2DA (sprite): frame 16 (pointer $8297): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41,$00,$FF,$18,$41
    .byte $00,$FF,$20,$41,$00,$FF,$28,$40,$40,$07,$00,$42,$00,$07,$08,$43
    .byte $00,$07,$10,$43,$00,$07,$18,$43,$00,$07,$20,$43,$00,$07,$28,$42
    .byte $40,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$0E,$00,$02,$30,$0E
    .byte $00,$02,$30,$6C
; data region $2BA2EE-$2BA31E (sprite): frame 17 (pointer $82DB): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$F2,$00,$42,$80,$F2,$08,$43,$80,$F2,$10,$43,$80,$F2,$18,$43
    .byte $80,$F2,$20,$43,$80,$F2,$28,$42,$C0,$FA,$00,$40,$80,$FA,$08,$41
    .byte $80,$FA,$10,$41,$80,$FA,$18,$41,$80,$FA,$20,$41,$80,$FA,$28,$40
    .byte $C0,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$01,$00,$0F,$28,$01
    .byte $00,$0F,$28,$6C,$0A,$FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41
    .byte $00,$FF,$18,$41,$00,$FF,$20,$40,$40,$07,$00,$42,$00,$07,$08,$43
    .byte $00,$07,$10,$43,$00,$07,$18,$43,$00,$07,$20,$42,$40,$00,$00,$33
    .byte $87,$00,$00,$00,$00,$00,$00,$0F,$00,$01,$28,$0F,$00,$01,$28,$6C
    .byte $0A,$F1,$00,$42,$80,$F1,$08,$43,$80,$F1,$10,$43,$80,$F1,$18,$43
    .byte $80,$F1,$20,$42,$C0,$F9,$00,$40,$80,$F9,$08,$41,$80,$F9,$10,$41
    .byte $80,$F9,$18,$41,$80,$F9,$20,$40,$C0,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$01,$00,$0F,$20,$01,$00,$0F,$20,$6C
; data region $2BA3AA-$2BA3CA (sprite): frame 20 (pointer $8397): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$FF,$00,$40,$00,$FF,$08,$41,$00,$FF,$10,$41,$00,$FF,$18,$40
    .byte $40,$07,$00,$42,$00,$07,$08,$43,$00,$07,$10,$43,$00,$07,$18,$42
    .byte $40,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$0E,$00,$02,$20,$0E
    .byte $00,$02,$20,$6C
; data region $2BA3DE-$2BA3FE (sprite): frame 21 (pointer $83CB): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$F2,$00,$42,$80,$F2,$08,$43,$80,$F2,$10,$43,$80,$F2,$18,$42
    .byte $C0,$FA,$00,$40,$80,$FA,$08,$41,$80,$FA,$10,$41,$80,$FA,$18,$40
    .byte $C0,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$00,$0E,$30,$02,$00
    .byte $0E,$30,$02,$6C
; data region $2BA412-$2BA442 (sprite): frame 22 (pointer $83FF): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46,$00,$08,$FA,$47
    .byte $00,$10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$46,$00,$18,$FA,$47
    .byte $00,$20,$F2,$46,$00,$20,$FA,$47,$00,$28,$F2,$44,$80,$28,$FA,$45
    .byte $80,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$00,$01,$30,$0F,$00
    .byte $01,$30,$0F,$6C
; data region $2BA456-$2BA486 (sprite): frame 23 (pointer $8443): sprite count at +$13 and 12 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $0C,$00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46
    .byte $40,$10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$47,$40,$18,$07,$46
    .byte $40,$20,$FF,$47,$40,$20,$07,$46,$40,$28,$FF,$45,$C0,$28,$07,$44
    .byte $C0,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$00,$0E,$28,$02,$00
    .byte $0E,$28,$02,$6C,$0A,$00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46
    .byte $00,$08,$FA,$47,$00,$10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$46
    .byte $00,$18,$FA,$47,$00,$20,$F2,$44,$80,$20,$FA,$45,$80,$00,$00,$33
    .byte $87,$00,$00,$00,$00,$00,$00,$00,$01,$28,$0F,$00,$01,$28,$0F,$6C
    .byte $0A,$00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46
    .byte $40,$10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$47,$40,$18,$07,$46
    .byte $40,$20,$FF,$45,$C0,$20,$07,$44,$C0,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$00,$0E,$20,$02,$00,$0E,$20,$02,$6C
; data region $2BA512-$2BA532 (sprite): frame 26 (pointer $84FF): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$00,$F2,$44,$00,$00,$FA,$45,$00,$08,$F2,$46,$00,$08,$FA,$47
    .byte $00,$10,$F2,$46,$00,$10,$FA,$47,$00,$18,$F2,$44,$80,$18,$FA,$45
    .byte $80,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$00,$01,$20,$0F,$00
    .byte $01,$20,$0F,$6C
; data region $2BA546-$2BA566 (sprite): frame 27 (pointer $8533): sprite count at +$13 and 8 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $08,$00,$FF,$45,$40,$00,$07,$44,$40,$08,$FF,$47,$40,$08,$07,$46
    .byte $40,$10,$FF,$47,$40,$10,$07,$46,$40,$18,$FF,$45,$C0,$18,$07,$44
    .byte $C0,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08
    .byte $04,$08,$04,$6C,$02,$F8,$FC,$48,$00,$00,$FC,$49,$00,$00,$00,$33
    .byte $87,$00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C
    .byte $02,$F8,$FC,$4A,$00,$00,$FC,$4B,$00,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02,$F8,$FC,$4C
    .byte $00,$00,$FC,$4D,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08
    .byte $04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA5CE-$2BA5D6 (sprite): frame 31 (pointer $85BB): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$4C,$00,$00,$FC,$4E,$00,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02,$F8,$FC,$4F
    .byte $00,$00,$FC,$50,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08
    .byte $04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA606-$2BA60E (sprite): frame 33 (pointer $85F3): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$51,$00,$00,$FC,$52,$00,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02,$F8,$FC,$53
    .byte $00,$00,$FC,$49,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08
    .byte $04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA63E-$2BA646 (sprite): frame 35 (pointer $862B): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$54,$00,$00,$FC,$55,$00,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6C,$02,$F8,$FC,$48
    .byte $00,$00,$FC,$56,$00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08
    .byte $04,$08,$04,$08,$04,$08,$04,$6C
; data region $2BA676-$2BA67E (sprite): frame 37 (pointer $8663): sprite count at +$13 and 2 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $02,$F8,$FC,$48,$00,$00,$FC,$57,$00,$00,$00,$33,$87,$00,$00,$00
    .byte $00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C,$04,$F8,$F8,$58
    .byte $00,$F8,$00,$59,$00,$00,$F8,$5A,$00,$00,$00,$5B,$00,$00,$00,$33
    .byte $87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6C
; data region $2BA6B6-$2BA6C6 (sprite): frame 39 (pointer $86A3): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$5C,$00,$F8,$00,$5D,$00,$00,$F8,$5E,$00,$00,$00,$5F
    .byte $00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6C
; data region $2BA6DA-$2BA6EA (sprite): frame 40 (pointer $86C7): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$60,$00,$F8,$00,$61,$00,$00,$F8,$62,$00,$00,$00,$63
    .byte $00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6C
; data region $2BA6FE-$2BA70E (sprite): frame 41 (pointer $86EB): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$64,$00,$F8,$00,$65,$00,$00,$F8,$66,$00,$00,$00,$67
    .byte $00,$00,$00,$33,$87,$00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08
    .byte $08,$08,$08,$6C
; data region $2BA722-$2BA732 (sprite): frame 42 (pointer $870F): sprite count at +$13 and 4 four-byte sprite entries, read by DrawSpriteRecord $FBC3 (LDY #$13)
    .byte $04,$F8,$F8,$68,$00,$F8,$00,$69,$00,$00,$F8,$6A,$00,$00,$00,$6B
    .byte $00,$14,$06,$17,$27,$20,$2A,$1A,$22,$16,$0E,$24,$01,$0B,$1A,$3B
    .byte $0E,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14,$14
    .byte $14,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E
    .byte $0E
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 8773
    STX $F2                     ; 8775
    TAX                         ; 8777
B15D_8778:
    STA $0507,X                 ; 8778
    INX                         ; 877B
    CPX #$06                    ; 877C
    BCC B15D_8778               ; 877E
    STA $056A                   ; 8780
    LDX $F2                     ; 8783
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 8785
    STA SND_CHN                 ; 8787
    LDA #$00                    ; 878A
    STA TRI_LINEAR              ; 878C
    LDA #$0F                    ; 878F
    STA SND_CHN                 ; 8791
    LDA #$30                    ; 8794
    STA SQ1_VOL                 ; 8796
    JSR ApuWriteDelay           ; 8799
    STA SQ2_VOL                 ; 879C
    JSR ApuWriteDelay           ; 879F
    STA NOISE_VOL               ; 87A2
    JSR ApuWriteDelay           ; 87A5
    LDA #$7F                    ; 87A8
    JSR ApuWriteDelay           ; 87AA
    STA SQ1_SWEEP               ; 87AD
    JSR ApuWriteDelay           ; 87B0
    STA SQ2_SWEEP               ; 87B3
    RTS                         ; 87B6
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA $055E                   ; 87B7
    CMP #$37                    ; 87BA
    BCC B15D_87C1               ; 87BC
    JMP PlayDmcSample           ; 87BE
B15D_87C1:
    CMP #$28                    ; 87C1
    BCC B15D_87C8               ; 87C3
    JSR StopAllSounds           ; 87C5
B15D_87C8:
    JMP StartSoundTracks        ; 87C8
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX $F4                     ; 87CB
    STY $F5                     ; 87CD
    LDA $055E                   ; 87CF
    ASL A                       ; 87D2
    TAY                         ; 87D3
    LDA B15D_983E,Y             ; 87D4
    STA $F8                     ; 87D7
    INY                         ; 87D9
    LDA B15D_983E,Y             ; 87DA
    STA $F9                     ; 87DD
    LDY #$00                    ; 87DF
    LDA ($F8),Y                 ; 87E1
    STA $FA                     ; 87E3
B15D_87E5:
    INY                         ; 87E5
    LDA ($F8),Y                 ; 87E6
    TAX                         ; 87E8
    LDA $055E                   ; 87E9
    CMP $0507,X                 ; 87EC
    BCS B15D_87F6               ; 87EF
    INY                         ; 87F1
    INY                         ; 87F2
    JMP B15D_885C               ; 87F3
B15D_87F6:
    INY                         ; 87F6
    LDA ($F8),Y                 ; 87F7
    STA $0525,X                 ; 87F9
    STA $F6                     ; 87FC
    INY                         ; 87FE
    LDA ($F8),Y                 ; 87FF
    STA $052B,X                 ; 8801
    STA $F7                     ; 8804
    LDA #$00                    ; 8806
    STA $0519,X                 ; 8808
    LDA #$01                    ; 880B
    STA $0501,X                 ; 880D
    CPX #$03                    ; 8810
    BEQ B15D_8840               ; 8812
    LDA #$F8                    ; 8814
    STA $0555,X                 ; 8816
    CPX #$05                    ; 8819
    BEQ B15D_8840               ; 881B
    LDA #$00                    ; 881D
    STA $0572,X                 ; 881F
    STA $056D,X                 ; 8822
    STA $0586,X                 ; 8825
    CPX #$04                    ; 8828
    BEQ B15D_8840               ; 882A
    STA $058E,X                 ; 882C
    CPX #$02                    ; 882F
    BEQ B15D_8840               ; 8831
    STA $05B9,X                 ; 8833
    LDA #$01                    ; 8836
    STA $05AD,X                 ; 8838
    LDA #$80                    ; 883B
    STA $05BB,X                 ; 883D
B15D_8840:
    STY $F2                     ; 8840
    LDY #$00                    ; 8842
    LDA ($F6),Y                 ; 8844
    INY                         ; 8846
    CMP #$10                    ; 8847
    BCC B15D_8850               ; 8849
    CPX #$04                    ; 884B
    BEQ B15D_8850               ; 884D
    DEY                         ; 884F
B15D_8850:
    TYA                         ; 8850
    STA $0513,X                 ; 8851
    LDY $F2                     ; 8854
    LDA $055E                   ; 8856
    STA $0507,X                 ; 8859
B15D_885C:
    DEC $FA                     ; 885C
    BMI B15D_8863               ; 885E
    JMP B15D_87E5               ; 8860
B15D_8863:
    LDX $F4                     ; 8863
    LDY $F5                     ; 8865
    RTS                         ; 8867
    .byte $8D,$5D,$05,$C9,$00,$F0,$03,$4C,$85,$87,$AD,$0B,$05,$D0,$0C,$AD
    .byte $07,$05,$F0,$07,$A2,$00,$A0,$00,$20,$8E,$88,$60
B15D_8884:
    LDA #$30                    ; 8884
    STA SQ1_VOL,X               ; 8886
    JSR ApuWriteDelay           ; 8889
    BNE B15D_88A0               ; 888C
RestoreMusicChannel:
; sound driver: volume $30 if the channel is muted, else RewriteChannelVolume; then the saved period low/high to the square's timer registers again
    LDA $0513,X                 ; 888E
    AND #$41                    ; 8891
    ORA $0569                   ; 8893
    BNE B15D_8884               ; 8896
    LDA $055B,X                 ; 8898
    JSR RewriteChannelVolume    ; 889B
    LDX #$00                    ; 889E
B15D_88A0:
    LDA $05A9,X                 ; 88A0
    STA SQ1_LO,Y                ; 88A3
    JSR ApuWriteDelay           ; 88A6
    LDA $0555,X                 ; 88A9
    ORA #$08                    ; 88AC
    STA SQ1_HI,Y                ; 88AE
    JMP ApuWriteDelay           ; 88B1
    .byte $AD,$6A,$05,$F0,$11,$EE,$70,$05,$AD,$70,$05,$CD,$6A,$05,$D0,$06
    .byte $A9,$00,$8D,$70,$05,$60,$AD,$00,$05,$CD,$69,$05,$F0,$03,$20,$68
    .byte $88
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 88D5
    LDY #$00                    ; 88D7
B15D_88D9:
    STX $0558                   ; 88D9
    STY $055D                   ; 88DC
    LDA $0507,X                 ; 88DF
    BEQ B15D_88E7               ; 88E2
    JSR UpdateSoundChannel      ; 88E4
B15D_88E7:
    INX                         ; 88E7
    CPX #$06                    ; 88E8
    BEQ B15D_88F3               ; 88EA
    LDA B15D_9539,X             ; 88EC
    TAY                         ; 88EF
    JMP B15D_88D9               ; 88F0
B15D_88F3:
    RTS                         ; 88F3
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 88F4
    LDA $0569                   ; 88F7
    BEQ B15D_8903               ; 88FA
    LDA $0507,X                 ; 88FC
    CMP #$27                    ; 88FF
    BNE B15D_88F3               ; 8901
B15D_8903:
    DEC $0501,X                 ; 8903
    BNE B15D_891A               ; 8906
    LDY #$00                    ; 8908
    LDA $0525,X                 ; 890A
    STA $F0                     ; 890D
    LDA $052B,X                 ; 890F
    STA $F1                     ; 8912
    LDA $0513,X                 ; 8914
    JMP RunSoundStream          ; 8917
B15D_891A:
    CPX #$02                    ; 891A
    BEQ B15D_898F               ; 891C
    BCS B15D_88F3               ; 891E
    LDA $0513,X                 ; 8920
    AND #$41                    ; 8923
    BNE B15D_88F3               ; 8925
    LDA $05BB,X                 ; 8927
    BMI B15D_8950               ; 892A
    LDA $050D,X                 ; 892C
; data region $2BA92F-$2BA92F (code): code reachable from executed code but not decoded: BMI fall-through at $892A
    .byte $85,$F2
; data region $2BA931-$2BA94F (code): code reachable from executed code but not decoded: STA fall-through at $892F, reached by BMI fall-through at $892A
    .byte $BD,$BB,$05,$29,$10,$F0,$05,$A5,$F2,$0A,$85,$F2,$BD,$01,$05,$38
    .byte $E5,$F2,$F0,$3A,$B0,$F9,$BD,$13,$05,$29,$06,$C9,$06,$F0,$0F
B15D_8950:
    LDA $0572,X                 ; 8950
    AND #$10                    ; 8953
    BEQ B15D_895F               ; 8955
    DEC $05AD,X                 ; 8957
    BNE B15D_895F               ; 895A
    INC $05AD,X                 ; 895C
B15D_895F:
    DEC $0599,X                 ; 895F
    BNE B15D_897E               ; 8962
    INC $0599,X                 ; 8964
    JSR CheckNoteRelease        ; 8967
    LDA $0513,X                 ; 896A
    AND #$06                    ; 896D
    TAY                         ; 896F
    LDA B15D_953F,Y             ; 8970
    STA $F2                     ; 8973
    INY                         ; 8975
    LDA B15D_953F,Y             ; 8976
    STA $F3                     ; 8979
    JMP ($00F2)                 ; 897B
B15D_897E:
    RTS                         ; 897E
    .byte $BD
; data region $2BA980-$2BA98E (code): code reachable from executed code but not decoded: BEQ at $8943, reached by BMI fall-through at $892A
    .byte $91,$05,$85,$FC,$BD,$94,$05,$85,$FD,$20,$A4,$8F,$4C,$47,$89
B15D_898F:
    INC $0564                   ; 898F
    LDA $0564                   ; 8992
    AND #$40                    ; 8995
    BNE B15D_89BA               ; 8997
    LDA $0564                   ; 8999
    AND #$0F                    ; 899C
    BNE B15D_89BA               ; 899E
    LDA $0561,X                 ; 89A0
    BEQ B15D_89BA               ; 89A3
    CMP #$80                    ; 89A5
    BCS B15D_89BA               ; 89A7
    LDA $0589                   ; 89A9
    SEC                         ; 89AC
    SBC #$40                    ; 89AD
    BCC B15D_89BA               ; 89AF
    STA $0589                   ; 89B1
    STA TRI_LINEAR              ; 89B4
    JSR ApuWriteDelay           ; 89B7
B15D_89BA:
    RTS                         ; 89BA
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA $0597,X                 ; 89BB
    ASL A                       ; 89BE
    TAY                         ; 89BF
    LDA B15D_95B7,Y             ; 89C0
    STA $F2                     ; 89C3
    INY                         ; 89C5
    LDA B15D_95B7,Y             ; 89C6
    STA $F3                     ; 89C9
B15D_89CB:
    LDA $059B,X                 ; 89CB
    TAY                         ; 89CE
    LDA ($F2),Y                 ; 89CF
    CMP #$FB                    ; 89D1
    BCS B15D_8A30               ; 89D3
    CMP #$10                    ; 89D5
    BCC B15D_89E0               ; 89D7
    LSR A                       ; 89D9
    LSR A                       ; 89DA
    LSR A                       ; 89DB
    LSR A                       ; 89DC
    STA $0599,X                 ; 89DD
B15D_89E0:
    INC $059B,X                 ; 89E0
    LDA ($F2),Y                 ; 89E3
    AND #$0F                    ; 89E5
    BEQ SetChannelVolume        ; 89E7
    SEC                         ; 89E9
    SBC $05BF,X                 ; 89EA
    BCC B15D_89F3               ; 89ED
    BEQ B15D_89F3               ; 89EF
    BNE SetChannelVolume        ; 89F1
B15D_89F3:
    LDA #$01                    ; 89F3
SetChannelVolume:
; sound driver: A -> the channel's volume byte, then RewriteChannelVolume
    STA $055B,X                 ; 89F5
RewriteChannelVolume:
; sound driver: volume minus attenuation (at least 1), OR duty, to the channel's APU volume register (GetChannelRegOffset, ApuWriteDelay)
    ORA $055B,X                 ; 89F8
    BEQ B15D_8A05               ; 89FB
    SEC                         ; 89FD
    SBC $056D,X                 ; 89FE
    BCC B15D_8A22               ; 8A01
    BEQ B15D_8A22               ; 8A03
B15D_8A05:
    STA $F2                     ; 8A05
    LDA $0572,X                 ; 8A07
    AND #$20                    ; 8A0A
    BNE B15D_8A26               ; 8A0C
    LDA $F2                     ; 8A0E
    ORA $0567,X                 ; 8A10
B15D_8A13:
    JSR GetChannelRegOffset     ; 8A13
    BCS B15D_8A1E               ; 8A16
    STA SQ1_VOL,X               ; 8A18
    JSR ApuWriteDelay           ; 8A1B
B15D_8A1E:
    LDX $0558                   ; 8A1E
    RTS                         ; 8A21
B15D_8A22:
    LDA #$01                    ; 8A22
    BNE B15D_8A05               ; 8A24
B15D_8A26:
    LDA $05B9,X                 ; 8A26
    AND #$F0                    ; 8A29
    ORA $F2                     ; 8A2B
    JMP B15D_8A13               ; 8A2D
B15D_8A30:
    CMP #$FE                    ; 8A30
    BEQ B15D_8A42               ; 8A32
    BCS B15D_8AB5               ; 8A34
    INC $059B,X                 ; 8A36
    LDA $059B,X                 ; 8A39
    STA $059F,X                 ; 8A3C
    JMP B15D_89CB               ; 8A3F
B15D_8A42:
    INY                         ; 8A42
    INC $059D,X                 ; 8A43
    LDA ($F2),Y                 ; 8A46
    CMP $059D,X                 ; 8A48
    BNE B15D_8A5E               ; 8A4B
    LDA #$00                    ; 8A4D
    STA $059D,X                 ; 8A4F
    STA $059F,X                 ; 8A52
    INC $059B,X                 ; 8A55
    INC $059B,X                 ; 8A58
    JMP B15D_89CB               ; 8A5B
B15D_8A5E:
    LDA $059F,X                 ; 8A5E
    STA $059B,X                 ; 8A61
    JMP B15D_89CB               ; 8A64
; data region $2BAA67-$2BAA7A (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $896D
    .byte $DE,$9B,$05,$30,$49,$DE,$5B,$05,$30,$06,$BD,$5B,$05,$4C,$F5,$89
    .byte $FE,$5B,$05,$60
    LDA $0513,X                 ; 8A7B
    AND #$02                    ; 8A7E
    BNE B15D_8ACC               ; 8A80
CheckNoteRelease:
; sound driver: once the note time left drops below the channel's release point, sets release bits 1-2 of the channel flags
    LDA $0513,X                 ; 8A82
    AND #$06                    ; 8A85
    CMP #$06                    ; 8A87
    BEQ B15D_8ABF               ; 8A89
    LDA $0501,X                 ; 8A8B
    CMP $05A1,X                 ; 8A8E
    BCS B15D_8ABF               ; 8A91
    LDA $0513,X                 ; 8A93
    ORA #$06                    ; 8A96
    STA $0513,X                 ; 8A98
    LDA $05B9,X                 ; 8A9B
    AND #$0C                    ; 8A9E
    BNE B15D_8AC0               ; 8AA0
    JMP SetAltDutyFlagFromBit1  ; 8AA2
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel's mode byte when bit 1 of its release setting is set
    LDA $05B9,X                 ; 8AA5
    AND #$02                    ; 8AA8
    BEQ B15D_8AB4               ; 8AAA
    LDA $0572,X                 ; 8AAC
    ORA #$20                    ; 8AAF
    STA $0572,X                 ; 8AB1
B15D_8AB4:
    RTS                         ; 8AB4
B15D_8AB5:
    LDA $0513,X                 ; 8AB5
    ORA #$04                    ; 8AB8
    AND #$FD                    ; 8ABA
    STA $0513,X                 ; 8ABC
B15D_8ABF:
    RTS                         ; 8ABF
B15D_8AC0:
    LSR A                       ; 8AC0
    LSR A                       ; 8AC1
    STA $F2                     ; 8AC2
    JSR SetAltDutyFlagFromBit1  ; 8AC4
    LDA $F2                     ; 8AC7
    JMP SetChannelVolume        ; 8AC9
B15D_8ACC:
    LDA $05BB,X                 ; 8ACC
    BMI B15D_8AFB               ; 8ACF
    STY $F2                     ; 8AD1
    LDA $05BB,X                 ; 8AD3
    AND #$0F                    ; 8AD6
    STA $F4                     ; 8AD8
    LDA $05BD,X                 ; 8ADA
    SEC                         ; 8ADD
    SBC #$01                    ; 8ADE
    AND #$03                    ; 8AE0
    SEC                         ; 8AE2
    SBC $F4                     ; 8AE3
    AND #$03                    ; 8AE5
    CPX #$01                    ; 8AE7
    BNE B15D_8AED               ; 8AE9
    ORA #$04                    ; 8AEB
B15D_8AED:
    TAY                         ; 8AED
    LDA $05C1,Y                 ; 8AEE
    STA $FC                     ; 8AF1
    LDA $05C9,Y                 ; 8AF3
    STA $FD                     ; 8AF6
    JSR ForceWriteChannelPeriod ; 8AF8
B15D_8AFB:
    LDA $05B9,X                 ; 8AFB
    AND #$0C                    ; 8AFE
    BNE B15D_8ABF               ; 8B00
    LDA $0597,X                 ; 8B02
    BMI B15D_8B2C               ; 8B05
    LDA $059B,X                 ; 8B07
    BMI B15D_8B2C               ; 8B0A
    DEC $05A7,X                 ; 8B0C
    BEQ B15D_8B14               ; 8B0F
    JMP StepVolumeEnvelope      ; 8B11
B15D_8B14:
    INC $05BF,X                 ; 8B14
    LDA $05BF,X                 ; 8B17
    CMP #$10                    ; 8B1A
    BCC B15D_8B23               ; 8B1C
    LDA #$0F                    ; 8B1E
    STA $05BF,X                 ; 8B20
B15D_8B23:
    LDA $05A5,X                 ; 8B23
    STA $05A7,X                 ; 8B26
    JMP StepVolumeEnvelope      ; 8B29
B15D_8B2C:
    DEC $05A7,X                 ; 8B2C
    BNE B15D_8ABF               ; 8B2F
    LDA $05A5,X                 ; 8B31
    STA $05A7,X                 ; 8B34
    DEC $055B,X                 ; 8B37
    BMI B15D_8B45               ; 8B3A
    LDA #$01                    ; 8B3C
    CMP $055B,X                 ; 8B3E
    BEQ B15D_8B45               ; 8B41
    BCS B15D_8B4B               ; 8B43
B15D_8B45:
    LDA $055B,X                 ; 8B45
    JMP RewriteChannelVolume    ; 8B48
B15D_8B4B:
    INC $055B,X                 ; 8B4B
    RTS                         ; 8B4E
StepPitchEnvelope:
; sound driver: next entry of the channel's pitch envelope (same table and loop codes as the volume one); low nibble 0-7 adds, 8-15 subtracts a scaled step from the base period
    LDA $05B1,X                 ; 8B4F
    ASL A                       ; 8B52
    TAY                         ; 8B53
    LDA B15D_95B7,Y             ; 8B54
    STA $F2                     ; 8B57
    INY                         ; 8B59
    LDA B15D_95B7,Y             ; 8B5A
    STA $F3                     ; 8B5D
    LDA $05B3,X                 ; 8B5F
    TAY                         ; 8B62
    LDA ($F2),Y                 ; 8B63
    CMP #$FB                    ; 8B65
    BCS B15D_8BDB               ; 8B67
    CMP #$10                    ; 8B69
    BCC B15D_8B74               ; 8B6B
    LSR A                       ; 8B6D
    LSR A                       ; 8B6E
    LSR A                       ; 8B6F
    LSR A                       ; 8B70
    STA $05AD,X                 ; 8B71
B15D_8B74:
    INC $05B3,X                 ; 8B74
    LDA ($F2),Y                 ; 8B77
    AND #$0F                    ; 8B79
    STA $F2                     ; 8B7B
    CMP #$08                    ; 8B7D
    BCS B15D_8B88               ; 8B7F
    JSR ScalePitchStep          ; 8B81
    JSR AddPitchStep            ; 8B84
    RTS                         ; 8B87
B15D_8B88:
    LDA #$10                    ; 8B88
    SEC                         ; 8B8A
    SBC $F2                     ; 8B8B
    STA $F2                     ; 8B8D
    JSR ScalePitchStep          ; 8B8F
    JSR SubtractPitchStep       ; 8B92
    RTS                         ; 8B95
ScalePitchStep:
; sound driver: the step in the temp byte times the channel's pitch multiplier (repeated addition)
    LDA $05AF,X                 ; 8B96
    TAX                         ; 8B99
    LDA $F2                     ; 8B9A
B15D_8B9C:
    DEX                         ; 8B9C
    BEQ B15D_8BA5               ; 8B9D
    CLC                         ; 8B9F
    ADC $F2                     ; 8BA0
    JMP B15D_8B9C               ; 8BA2
B15D_8BA5:
    LDX $0558                   ; 8BA5
    STA $F2                     ; 8BA8
    RTS                         ; 8BAA
AddPitchStep:
; sound driver: period temp = channel base period + A (16-bit)
    CLC                         ; 8BAB
    ADC $0591,X                 ; 8BAC
    STA $FC                     ; 8BAF
    BCC B15D_8BBB               ; 8BB1
    LDA $0594,X                 ; 8BB3
    STA $FD                     ; 8BB6
    INC $FD                     ; 8BB8
    RTS                         ; 8BBA
B15D_8BBB:
    LDA $0594,X                 ; 8BBB
    STA $FD                     ; 8BBE
    RTS                         ; 8BC0
SubtractPitchStep:
; sound driver: period temp = channel base period - step (16-bit)
    LDA $0591,X                 ; 8BC1
    SEC                         ; 8BC4
    SBC $F2                     ; 8BC5
    BCS B15D_8BD3               ; 8BC7
    STA $FC                     ; 8BC9
    LDA $0594,X                 ; 8BCB
    STA $FD                     ; 8BCE
    DEC $FD                     ; 8BD0
    RTS                         ; 8BD2
B15D_8BD3:
    STA $FC                     ; 8BD3
    LDA $0594,X                 ; 8BD5
    STA $FD                     ; 8BD8
    RTS                         ; 8BDA
B15D_8BDB:
    CMP #$FE                    ; 8BDB
    BEQ B15D_8BED               ; 8BDD
    BCS B15D_8C12               ; 8BDF
    INC $05B3,X                 ; 8BE1
    LDA $05B3,X                 ; 8BE4
    STA $05B5,X                 ; 8BE7
    JMP StepPitchEnvelope       ; 8BEA
B15D_8BED:
    INY                         ; 8BED
    INC $05B7,X                 ; 8BEE
    LDA ($F2),Y                 ; 8BF1
    CMP $05B7,X                 ; 8BF3
    BNE B15D_8C09               ; 8BF6
    LDA #$00                    ; 8BF8
    STA $05B7,X                 ; 8BFA
    STA $05B5,X                 ; 8BFD
    INC $05B3,X                 ; 8C00
    INC $05B3,X                 ; 8C03
    JMP StepPitchEnvelope       ; 8C06
B15D_8C09:
    LDA $05B5,X                 ; 8C09
    STA $05B3,X                 ; 8C0C
    JMP StepPitchEnvelope       ; 8C0F
B15D_8C12:
    LDA #$FF                    ; 8C12
    STA $05AD,X                 ; 8C14
    RTS                         ; 8C17
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8C18
    BCC ParseCommandsFormat0    ; 8C19
    JMP ParseCommandsFormat1    ; 8C1B
ParseCommandsFormat0:
; sound driver: channel data with flag bit 0 clear: $C0-$FF commands through a jump table, other bytes are notes (StartNote); channel 3 has its own $Dx/$Ex/$Fx set
    LDA $0558                   ; 8C1E
    CMP #$03                    ; 8C21
    BEQ B15D_8C4B               ; 8C23
    LDA ($F0),Y                 ; 8C25
    AND #$F0                    ; 8C27
    CMP #$C0                    ; 8C29
    BCS B15D_8C30               ; 8C2B
    JMP StartNote               ; 8C2D
B15D_8C30:
    AND #$30                    ; 8C30
    LSR A                       ; 8C32
    LSR A                       ; 8C33
    LSR A                       ; 8C34
    TAX                         ; 8C35
    LDA B15D_9553,X             ; 8C36
    STA $F2                     ; 8C39
    INX                         ; 8C3B
    LDA B15D_9553,X             ; 8C3C
    STA $F3                     ; 8C3F
    LDX $0558                   ; 8C41
    LDA ($F0),Y                 ; 8C44
    AND #$0F                    ; 8C46
    JMP ($00F2)                 ; 8C48
B15D_8C4B:
    LDA ($F0),Y                 ; 8C4B
    AND #$F0                    ; 8C4D
    CMP #$F0                    ; 8C4F
    BNE B15D_8C61               ; 8C51
    LDA ($F0),Y                 ; 8C53
    AND #$0F                    ; 8C55
    CMP #$0B                    ; 8C57
    BCS B15D_8C5E               ; 8C59
    JMP SetNoteLengthFromCommand; 8C5B
B15D_8C5E:
    JMP RunStreamControl        ; 8C5E
B15D_8C61:
    CMP #$E0                    ; 8C61
    BEQ B15D_8CA7               ; 8C63
    CMP #$D0                    ; 8C65
    BEQ B15D_8C6C               ; 8C67
    JMP SetNoteLengthFromCommand; 8C69
B15D_8C6C:
    LDA ($F0),Y                 ; 8C6C
    AND #$0F                    ; 8C6E
    STA $050D,X                 ; 8C70
    LDA $0513,X                 ; 8C73
    AND #$7F                    ; 8C76
    STA $0513,X                 ; 8C78
    INY                         ; 8C7B
    JMP B15D_8C4B               ; 8C7C
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA ($F0),Y                 ; 8C7F
    LSR A                       ; 8C81
    LSR A                       ; 8C82
    LSR A                       ; 8C83
    LSR A                       ; 8C84
    CMP #$0F                    ; 8C85
    BNE B15D_8C8F               ; 8C87
    LDA #$0F                    ; 8C89
    STA SND_CHN                 ; 8C8B
    RTS                         ; 8C8E
B15D_8C8F:
    CMP #$0C                    ; 8C8F
    BNE B15D_8C94               ; 8C91
    RTS                         ; 8C93
B15D_8C94:
    TAX                         ; 8C94
    LDA $0516                   ; 8C95
    BMI B15D_8CD2               ; 8C98
    LDA B15D_952D,X             ; 8C9A
    LDX $0558                   ; 8C9D
    CMP #$37                    ; 8CA0
    BCS PlayDmcSample           ; 8CA2
    JMP PlayDrumSound           ; 8CA4
B15D_8CA7:
    LDA $0513,X                 ; 8CA7
    ORA #$80                    ; 8CAA
    STA $0513,X                 ; 8CAC
    LDA ($F0),Y                 ; 8CAF
    AND #$0F                    ; 8CB1
    CMP #$04                    ; 8CB3
    BNE B15D_8CC0               ; 8CB5
    LDA #$03                    ; 8CB7
    STA $0584                   ; 8CB9
B15D_8CBC:
    INY                         ; 8CBC
    JMP B15D_8C4B               ; 8CBD
B15D_8CC0:
    CMP #$03                    ; 8CC0
    BNE B15D_8CC9               ; 8CC2
    LDA #$0F                    ; 8CC4
    STA $0584                   ; 8CC6
B15D_8CC9:
    BNE B15D_8CBC               ; 8CC9
    LDA #$1B                    ; 8CCB
    STA $0584                   ; 8CCD
    BNE B15D_8CBC               ; 8CD0
B15D_8CD2:
    TXA                         ; 8CD2
    CLC                         ; 8CD3
    ADC $0584                   ; 8CD4
    BNE B15D_8CE2               ; 8CD7
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8CD9
    SBC #$35                    ; 8CDA
    STA $055E                   ; 8CDC
    LDA $055E                   ; 8CDF
B15D_8CE2:
    ASL A                       ; 8CE2
    ASL A                       ; 8CE3
    TAX                         ; 8CE4
    LDA #$0F                    ; 8CE5
    STA SND_CHN                 ; 8CE7
    LDA B15D_9781,X             ; 8CEA
    STA DMC_FREQ                ; 8CED
    LDA B15D_9782,X             ; 8CF0
    STA DMC_RAW                 ; 8CF3
    LDA B15D_9783,X             ; 8CF6
    STA DMC_START               ; 8CF9
    LDA B15D_9784,X             ; 8CFC
    STA DMC_LEN                 ; 8CFF
    LDA #$1F                    ; 8D02
    STA SND_CHN                 ; 8D04
    LDX #$03                    ; 8D07
    RTS                         ; 8D09
ParseCommandsFormat1:
; sound driver: channel data with flag bit 0 set: $F0-$FA note lengths, $FB-$FF RunStreamControl, high nibble 0 sets length/duty/sweep, other bytes notes
    LDA ($F0),Y                 ; 8D0A
    CMP #$E6                    ; 8D0C
    BCS B15D_8D13               ; 8D0E
    JMP B15D_8D28               ; 8D10
B15D_8D13:
    CMP #$F0                    ; 8D13
    BCC B15D_8D24               ; 8D15
    AND #$0F                    ; 8D17
    CMP #$0B                    ; 8D19
    BCC B15D_8D20               ; 8D1B
    JMP RunStreamControl        ; 8D1D
B15D_8D20:
    LDA ($F0),Y                 ; 8D20
    BNE B15D_8D28               ; 8D22
B15D_8D24:
    CPX #$05                    ; 8D24
    BEQ B15D_8D28               ; 8D26
B15D_8D28:
    AND #$F0                    ; 8D28
    CMP #$00                    ; 8D2A
    BNE B15D_8DA1               ; 8D2C
    LDA ($F0),Y                 ; 8D2E
    AND #$0F                    ; 8D30
    BNE B15D_8D37               ; 8D32
    JMP B15D_8DA1               ; 8D34
B15D_8D37:
    STA $050D,X                 ; 8D37
    LDA $0513,X                 ; 8D3A
    AND #$F9                    ; 8D3D
    STA $0513,X                 ; 8D3F
    INY                         ; 8D42
    LDA ($F0),Y                 ; 8D43
    CPX #$02                    ; 8D45
    BEQ B15D_8D8F               ; 8D47
    CPX #$05                    ; 8D49
    BNE B15D_8D55               ; 8D4B
    LDA #$30                    ; 8D4D
    STA $0567,X                 ; 8D4F
    JMP B15D_8D99               ; 8D52
B15D_8D55:
    STA $0567,X                 ; 8D55
    INY                         ; 8D58
    LDA ($F0),Y                 ; 8D59
    CMP #$88                    ; 8D5B
    BEQ B15D_8D82               ; 8D5D
    LDA $0513,X                 ; 8D5F
    ORA #$80                    ; 8D62
    STA $0513,X                 ; 8D64
    LDA ($F0),Y                 ; 8D67
B15D_8D69:
    CPX #$04                    ; 8D69
    BNE B15D_8D70               ; 8D6B
    STA $057A                   ; 8D6D
B15D_8D70:
    JSR GetChannelRegOffset     ; 8D70
    BCS B15D_8D7B               ; 8D73
    STA SQ1_SWEEP,X             ; 8D75
    JSR ApuWriteDelay           ; 8D78
B15D_8D7B:
    LDX $0558                   ; 8D7B
    INY                         ; 8D7E
B15D_8D7F:
    JMP ParseCommandsFormat1    ; 8D7F
B15D_8D82:
    LDA $0513,X                 ; 8D82
    AND #$7F                    ; 8D85
    STA $0513,X                 ; 8D87
    LDA #$7F                    ; 8D8A
    JMP B15D_8D69               ; 8D8C
B15D_8D8F:
    STA TRI_LINEAR              ; 8D8F
    JSR ApuWriteDelay           ; 8D92
    INY                         ; 8D95
    JMP ParseCommandsFormat1    ; 8D96
B15D_8D99:
    CMP #$00                    ; 8D99
    BNE B15D_8D7F               ; 8D9B
    INY                         ; 8D9D
    JMP ParseCommandsFormat1    ; 8D9E
B15D_8DA1:
    CPX #$05                    ; 8DA1
    BNE B15D_8DAC               ; 8DA3
    LDA ($F0),Y                 ; 8DA5
    CMP #$10                    ; 8DA7
    BNE B15D_8DAC               ; 8DA9
    INY                         ; 8DAB
B15D_8DAC:
    LDA $050D,X                 ; 8DAC
    STA $0501,X                 ; 8DAF
    LDA ($F0),Y                 ; 8DB2
    CPX #$02                    ; 8DB4
    BEQ B15D_8DDB               ; 8DB6
    LSR A                       ; 8DB8
    LSR A                       ; 8DB9
    LSR A                       ; 8DBA
    LSR A                       ; 8DBB
    STA $0561,X                 ; 8DBC
    CPX #$05                    ; 8DBF
    BEQ B15D_8DCD               ; 8DC1
    LDA $0567,X                 ; 8DC3
    AND #$10                    ; 8DC6
    BEQ B15D_8DF7               ; 8DC8
    LDA $0561,X                 ; 8DCA
B15D_8DCD:
    ORA $0567,X                 ; 8DCD
B15D_8DD0:
    JSR GetChannelRegOffset     ; 8DD0
    BCS B15D_8DDB               ; 8DD3
    STA SQ1_VOL,X               ; 8DD5
    JSR ApuWriteDelay           ; 8DD8
B15D_8DDB:
    LDX $0558                   ; 8DDB
    LDA ($F0),Y                 ; 8DDE
    AND #$0F                    ; 8DE0
    CPX #$05                    ; 8DE2
    BEQ B15D_8DEF               ; 8DE4
    STA $FD                     ; 8DE6
    LDA ($F0),Y                 ; 8DE8
    BEQ B15D_8DEF               ; 8DEA
    INY                         ; 8DEC
    LDA ($F0),Y                 ; 8DED
B15D_8DEF:
    STA $FC                     ; 8DEF
    JSR WriteChannelPeriod      ; 8DF1
    JMP SetTrackPointerAfterY   ; 8DF4
B15D_8DF7:
    LDA $0567,X                 ; 8DF7
    JMP B15D_8DD0               ; 8DFA
StartTriangleNote:
; sound driver: triangle linear counter from the command's low nibble times the channel setting (capped) to $4008, then SetNotePeriod
    LDA ($F0),Y                 ; 8DFD
    AND #$0F                    ; 8DFF
    TAX                         ; 8E01
    INX                         ; 8E02
    LDA #$00                    ; 8E03
    STA $0564                   ; 8E05
    LDA $0563                   ; 8E08
    STA $F2                     ; 8E0B
    BEQ B15D_8E26               ; 8E0D
    CMP #$80                    ; 8E0F
    BCS B15D_8E3D               ; 8E11
    INC $F2                     ; 8E13
    LDA $F2                     ; 8E15
B15D_8E17:
    DEX                         ; 8E17
    BEQ B15D_8E22               ; 8E18
    CLC                         ; 8E1A
    ADC $F2                     ; 8E1B
    BCS B15D_8E26               ; 8E1D
    JMP B15D_8E17               ; 8E1F
B15D_8E22:
    CMP #$80                    ; 8E22
    BCC B15D_8E28               ; 8E24
B15D_8E26:
    LDA #$90                    ; 8E26
B15D_8E28:
    STA TRI_LINEAR              ; 8E28
    JSR ApuWriteDelay           ; 8E2B
    STA $0589                   ; 8E2E
    LDX $0558                   ; 8E31
    LDA $0572,X                 ; 8E34
    BPL B15D_8E3A               ; 8E37
    RTS                         ; 8E39
B15D_8E3A:
    JMP SetNotePeriod           ; 8E3A
B15D_8E3D:
    SEC                         ; 8E3D
    SBC #$80                    ; 8E3E
    JMP B15D_8E28               ; 8E40
B15D_8E43:
    LDA #$01                    ; 8E43
    STA $0599,X                 ; 8E45
    LDA $0561,X                 ; 8E48
    JSR SetChannelVolume        ; 8E4B
    LDA $0597,X                 ; 8E4E
    AND #$0F                    ; 8E51
    STA $059B,X                 ; 8E53
    LDA $0513,X                 ; 8E56
    AND #$BB                    ; 8E59
    ORA #$02                    ; 8E5B
    STA $0513,X                 ; 8E5D
    LDA $0572,X                 ; 8E60
    AND #$DF                    ; 8E63
    STA $0572,X                 ; 8E65
    JMP SetNotePeriod           ; 8E68
SetAltDutyFlagFromBit0:
; sound driver: clears bit 5 of the channel's mode byte and sets it again when bit 0 of its release setting is set
    LDA $0572,X                 ; 8E6B
    AND #$DF                    ; 8E6E
    STA $0572,X                 ; 8E70
    LDA $05B9,X                 ; 8E73
    LSR A                       ; 8E76
    BCC B15D_8E81               ; 8E77
    LDA $0572,X                 ; 8E79
    ORA #$20                    ; 8E7C
    STA $0572,X                 ; 8E7E
B15D_8E81:
    RTS                         ; 8E81
B15D_8E82:
    AND #$7F                    ; 8E82
    STA $F4                     ; 8E84
    TXA                         ; 8E86
    SEC                         ; 8E87
    SBC $F4                     ; 8E88
    BCS B15D_8EF4               ; 8E8A
    SEC                         ; 8E8C
    SBC #$E8                    ; 8E8D
    TAX                         ; 8E8F
    LDA B15D_955B,X             ; 8E90
    STA $FC                     ; 8E93
    INX                         ; 8E95
    LDA B15D_955B,X             ; 8E96
    STA $FD                     ; 8E99
    JMP B15D_8F00               ; 8E9B
StartNote:
; sound driver: note byte: SetNoteLengthFromCommand; StartTriangleNote for channel 2, else restart the volume envelope; then SetNotePeriod
    JSR SetNoteLengthFromCommand; 8E9E
    CPX #$02                    ; 8EA1
    BNE B15D_8EA8               ; 8EA3
    JMP StartTriangleNote       ; 8EA5
B15D_8EA8:
    JSR SetAltDutyFlagFromBit0  ; 8EA8
    LDA $0597,X                 ; 8EAB
    BMI B15D_8E43               ; 8EAE
    LDA #$00                    ; 8EB0
    STA $05BF,X                 ; 8EB2
    STA $059B,X                 ; 8EB5
    STA $059F,X                 ; 8EB8
    STA $059D,X                 ; 8EBB
    STA $0599,X                 ; 8EBE
    INC $0599,X                 ; 8EC1
    STY $F4                     ; 8EC4
    JSR StepVolumeEnvelope      ; 8EC6
    LDY $F4                     ; 8EC9
    LDA $0513,X                 ; 8ECB
    AND #$B9                    ; 8ECE
    STA $0513,X                 ; 8ED0
    LDA $0572,X                 ; 8ED3
    AND #$DF                    ; 8ED6
    STA $0572,X                 ; 8ED8
SetNotePeriod:
; sound driver: high nibble of the note byte (+ transpose) indexes the period table, shifted right for the octave; kept as base period, pitch envelope, WriteChannelPeriod, SetTrackPointerAfterY
    LDA ($F0),Y                 ; 8EDB
    AND #$F0                    ; 8EDD
    LSR A                       ; 8EDF
    LSR A                       ; 8EE0
    LSR A                       ; 8EE1
    TAX                         ; 8EE2
    TYA                         ; 8EE3
    PHA                         ; 8EE4
    LDY $0558                   ; 8EE5
    LDA $058E,Y                 ; 8EE8
    BEQ B15D_8EF5               ; 8EEB
    BMI B15D_8E82               ; 8EED
    TXA                         ; 8EEF
    CLC                         ; 8EF0
    ADC $058E,Y                 ; 8EF1
B15D_8EF4:
    TAX                         ; 8EF4
B15D_8EF5:
    LDA B15D_9573,X             ; 8EF5
    STA $FC                     ; 8EF8
    INX                         ; 8EFA
    LDA B15D_9573,X             ; 8EFB
    STA $FD                     ; 8EFE
B15D_8F00:
    PLA                         ; 8F00
    TAY                         ; 8F01
    LDX $0558                   ; 8F02
    LDA $058B,X                 ; 8F05
    TAX                         ; 8F08
B15D_8F09:
    CPX #$05                    ; 8F09
    BEQ B15D_8F14               ; 8F0B
    LSR $FD                     ; 8F0D
    ROR $FC                     ; 8F0F
    INX                         ; 8F11
    BNE B15D_8F09               ; 8F12
B15D_8F14:
    LDX $0558                   ; 8F14
    LDA $FC                     ; 8F17
    STA $0591,X                 ; 8F19
    LDA $FD                     ; 8F1C
    STA $0594,X                 ; 8F1E
    CPX #$02                    ; 8F21
    BEQ B15D_8F40               ; 8F23
    LDA $05BB,X                 ; 8F25
    BMI B15D_8F2D               ; 8F28
    JSR StorePeriodHistory      ; 8F2A
B15D_8F2D:
    LDA $0572,X                 ; 8F2D
    AND #$10                    ; 8F30
    BEQ B15D_8F40               ; 8F32
    LDA $05AB,X                 ; 8F34
    BNE B15D_8F40               ; 8F37
    TYA                         ; 8F39
    PHA                         ; 8F3A
    JSR StepPitchEnvelope       ; 8F3B
    PLA                         ; 8F3E
    TAY                         ; 8F3F
B15D_8F40:
    JSR WriteChannelPeriod      ; 8F40
    JMP SetTrackPointerAfterY   ; 8F43
WriteChannelPeriod:
; sound driver: ApplyPeriodOffset, then the period to the channel's APU timer registers (the high byte only when it changed)
    CPX #$05                    ; 8F46
    BEQ ForceWriteChannelPeriod ; 8F48
    JSR ApplyPeriodOffset       ; 8F4A
    CPX #$02                    ; 8F4D
    BEQ ForceWriteChannelPeriod ; 8F4F
    LDA $0572,X                 ; 8F51
    AND #$10                    ; 8F54
    BEQ B15D_8F60               ; 8F56
    LDA $05AD,X                 ; 8F58
    CMP #$FF                    ; 8F5B
    BNE B15D_8F60               ; 8F5D
    RTS                         ; 8F5F
B15D_8F60:
    LDA $FD                     ; 8F60
    CMP $0555,X                 ; 8F62
    BNE B15D_8F79               ; 8F65
    LDA $0513,X                 ; 8F67
    AND #$81                    ; 8F6A
    CMP #$81                    ; 8F6C
    BEQ ForceWriteChannelPeriod ; 8F6E
    LDA $0567,X                 ; 8F70
    AND #$10                    ; 8F73
    BNE B15D_8F89               ; 8F75
ForceWriteChannelPeriod:
; sound driver: second half of WriteChannelPeriod without the unchanged-high-byte test; called with a period taken from the period history
    LDA $FD                     ; 8F77
B15D_8F79:
    STA $0555,X                 ; 8F79
    ORA #$08                    ; 8F7C
    JSR GetChannelRegOffset     ; 8F7E
    BCS B15D_8F89               ; 8F81
    STA SQ1_HI,X                ; 8F83
    JSR ApuWriteDelay           ; 8F86
B15D_8F89:
    LDA $FC                     ; 8F89
    LDX $0558                   ; 8F8B
    CPX #$02                    ; 8F8E
    BCS B15D_8F95               ; 8F90
    STA $05A9,X                 ; 8F92
B15D_8F95:
    JSR GetChannelRegOffset     ; 8F95
    BCS B15D_8FA0               ; 8F98
    STA SQ1_LO,X                ; 8F9A
    JSR ApuWriteDelay           ; 8F9D
B15D_8FA0:
    LDX $0558                   ; 8FA0
    RTS                         ; 8FA3
StorePeriodHistory:
; sound driver: period into the channel's four-entry ring at the current index (all four when flagged), index + 1 mod 4
    STY $F2                     ; 8FA4
    LDA $05BD,X                 ; 8FA6
    CPX #$01                    ; 8FA9
    BNE B15D_8FAF               ; 8FAB
    ORA #$04                    ; 8FAD
B15D_8FAF:
    TAY                         ; 8FAF
    LDA $FD                     ; 8FB0
    STA $05C9,Y                 ; 8FB2
    LDA $FC                     ; 8FB5
    STA $05C1,Y                 ; 8FB7
    LDA $05BB,X                 ; 8FBA
    AND #$40                    ; 8FBD
    BEQ B15D_8FDC               ; 8FBF
    LDA $05BB,X                 ; 8FC1
    AND #$BF                    ; 8FC4
    STA $05BB,X                 ; 8FC6
    LDA #$03                    ; 8FC9
    STA $F4                     ; 8FCB
B15D_8FCD:
    INY                         ; 8FCD
    LDA $FD                     ; 8FCE
    STA $05C9,Y                 ; 8FD0
    LDA $FC                     ; 8FD3
    STA $05C1,Y                 ; 8FD5
    DEC $F4                     ; 8FD8
    BNE B15D_8FCD               ; 8FDA
B15D_8FDC:
    LDY $F2                     ; 8FDC
    INC $05BD,X                 ; 8FDE
    LDA $05BD,X                 ; 8FE1
    AND #$03                    ; 8FE4
    STA $05BD,X                 ; 8FE6
    RTS                         ; 8FE9
ApplyPeriodOffset:
; sound driver: adds (offset bit 7 set) or subtracts the channel's fine-tune offset to/from the period temp
    LDA $0586,X                 ; 8FEA
    STA $F2                     ; 8FED
    BEQ B15D_9002               ; 8FEF
    BPL B15D_9003               ; 8FF1
    AND #$7F                    ; 8FF3
    STA $F2                     ; 8FF5
    LDA $FC                     ; 8FF7
    CLC                         ; 8FF9
    ADC $F2                     ; 8FFA
    STA $FC                     ; 8FFC
    BCC B15D_9002               ; 8FFE
    INC $FD                     ; 9000
B15D_9002:
    RTS                         ; 9002
B15D_9003:
    LDA $FC                     ; 9003
    SEC                         ; 9005
    SBC $F2                     ; 9006
    STA $FC                     ; 9008
    BCS B15D_900E               ; 900A
    DEC $FD                     ; 900C
B15D_900E:
    RTS                         ; 900E
B15D_900F:
    JSR SetTrackPointerAfterY   ; 900F
    DEY                         ; 9012
    JMP PlayDrumNote            ; 9013
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA ($F0),Y                 ; 9016
    AND #$0F                    ; 9018
SetNoteLength:
; sound driver: note timer = base length times A (A = 0: once); resets the pitch envelope; squares also get the release point (ScaleNoteLength)
    STA $F2                     ; 901A
    BEQ B15D_902B               ; 901C
    LDA $050D,X                 ; 901E
B15D_9021:
    CLC                         ; 9021
    ADC $050D,X                 ; 9022
    DEC $F2                     ; 9025
    BNE B15D_9021               ; 9027
    BEQ B15D_902E               ; 9029
B15D_902B:
    LDA $050D,X                 ; 902B
B15D_902E:
    STA $0501,X                 ; 902E
    CPX #$02                    ; 9031
    BCS B15D_9050               ; 9033
    LDA $0572,X                 ; 9035
    AND #$10                    ; 9038
    BEQ B15D_9050               ; 903A
    LDA $05AB,X                 ; 903C
    STA $05AD,X                 ; 903F
    INC $05AD,X                 ; 9042
    LDA #$00                    ; 9045
    STA $05B3,X                 ; 9047
    STA $05B7,X                 ; 904A
    STA $05B5,X                 ; 904D
B15D_9050:
    CPX #$02                    ; 9050
    BEQ B15D_9066               ; 9052
    CPX #$03                    ; 9054
    BEQ B15D_900F               ; 9056
    LDA $05A3,X                 ; 9058
    JSR ScaleNoteLength         ; 905B
    STA $05A1,X                 ; 905E
    LDA #$01                    ; 9061
    STA $05A7,X                 ; 9063
B15D_9066:
    RTS                         ; 9066
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 9067
    STA $F2                     ; 9069
    LDA #$00                    ; 906B
    STA $F4                     ; 906D
    STA $F5                     ; 906F
B15D_9071:
    DEC $F2                     ; 9071
    BMI B15D_9083               ; 9073
    CLC                         ; 9075
    LDA $0501,X                 ; 9076
    ADC $F4                     ; 9079
    STA $F4                     ; 907B
    BCC B15D_9071               ; 907D
    INC $F5                     ; 907F
    BNE B15D_9071               ; 9081
B15D_9083:
    ASL A                       ; 9083
    ROL $F5                     ; 9084
    ASL A                       ; 9086
    ROL $F5                     ; 9087
    ASL A                       ; 9089
    ROL $F5                     ; 908A
    ASL A                       ; 908C
    ROL $F5                     ; 908D
    LDA $F5                     ; 908F
    RTS                         ; 9091
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 9092
    CPX #$00                    ; 9093
    BEQ B15D_909E               ; 9095
B15D_9097:
    CLC                         ; 9097
B15D_9098:
    LDA B15D_9539,X             ; 9098
    TAX                         ; 909B
    PLA                         ; 909C
    RTS                         ; 909D
B15D_909E:
    LDA $050B                   ; 909E
    BEQ B15D_9097               ; 90A1
    SEC                         ; 90A3
    BNE B15D_9098               ; 90A4
    JSR SetNoteLength           ; 90A6
    LDA #$00                    ; 90A9
    CPX #$02                    ; 90AB
    BNE B15D_90B5               ; 90AD
    JSR SilenceTriangle         ; 90AF
    JMP B15D_90C2               ; 90B2
B15D_90B5:
    LDA #$30                    ; 90B5
    JSR GetChannelRegOffset     ; 90B7
    BCS B15D_90C2               ; 90BA
    STA SQ1_VOL,X               ; 90BC
    JSR ApuWriteDelay           ; 90BF
B15D_90C2:
    LDX $0558                   ; 90C2
    LDA $0513,X                 ; 90C5
    ORA #$40                    ; 90C8
    STA $0513,X                 ; 90CA
    JMP SetTrackPointerAfterY   ; 90CD
    STA $050D,X                 ; 90D0
    INY                         ; 90D3
    LDA ($F0),Y                 ; 90D4
    CPX #$02                    ; 90D6
    BEQ B15D_912F               ; 90D8
    AND #$F0                    ; 90DA
    STA $0567,X                 ; 90DC
    LDA ($F0),Y                 ; 90DF
    AND #$0F                    ; 90E1
    STA $0561,X                 ; 90E3
    INY                         ; 90E6
    LDA ($F0),Y                 ; 90E7
    AND #$40                    ; 90E9
    BNE B15D_90F2               ; 90EB
    LDA ($F0),Y                 ; 90ED
    JMP B15D_90FE               ; 90EF
B15D_90F2:
    LDA $0572,X                 ; 90F2
    ORA #$80                    ; 90F5
    STA $0572,X                 ; 90F7
    LDA ($F0),Y                 ; 90FA
    AND #$BF                    ; 90FC
B15D_90FE:
    STA $0597,X                 ; 90FE
    BPL B15D_9107               ; 9101
    LDA #$00                    ; 9103
    BEQ B15D_910A               ; 9105
B15D_9107:
    LDA $0561,X                 ; 9107
B15D_910A:
    STA $056D,X                 ; 910A
    INY                         ; 910D
    LDA ($F0),Y                 ; 910E
    AND #$0F                    ; 9110
    STA $05A3,X                 ; 9112
    LDA ($F0),Y                 ; 9115
    LSR A                       ; 9117
    LSR A                       ; 9118
    LSR A                       ; 9119
    LSR A                       ; 911A
    STA $05A5,X                 ; 911B
    LDA $05A5,X                 ; 911E
    BNE B15D_9128               ; 9121
    LDA #$01                    ; 9123
    STA $05A5,X                 ; 9125
B15D_9128:
    STA $05A7,X                 ; 9128
    INY                         ; 912B
    JMP ParseCommandsFormat0    ; 912C
B15D_912F:
    STA $0563                   ; 912F
    INY                         ; 9132
    JMP ParseCommandsFormat0    ; 9133
    STA $F2                     ; 9136
    LDA $0572,X                 ; 9138
    AND #$7F                    ; 913B
    STA $0572,X                 ; 913D
    LDA $F2                     ; 9140
    CMP #$06                    ; 9142
    BCS B15D_914D               ; 9144
    STA $058B,X                 ; 9146
    INY                         ; 9149
    JMP ParseCommandsFormat0    ; 914A
B15D_914D:
    AND #$0F                    ; 914D
    SEC                         ; 914F
    SBC #$06                    ; 9150
    ASL A                       ; 9152
    TAX                         ; 9153
    LDA B15D_9165,X             ; 9154
    STA $F2                     ; 9157
    INX                         ; 9159
    LDA B15D_9165,X             ; 915A
    STA $F3                     ; 915D
    LDX $0558                   ; 915F
    JMP ($00F2)                 ; 9162
B15D_9165:
; data region $2BB165-$2BB178 (table): sound command jump table: 10 words, index (command & $0F) - 6 for $E6-$EF (code at $914D)
    .byte $79,$91,$90,$91,$A2,$91,$A6,$91,$D8,$91,$EB,$91,$3B,$92,$6B,$92
    .byte $78,$92,$6B,$92
; data region $2BB179-$2BB1A5 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $914D
    .byte $C8,$B1,$F0,$9D,$0D,$05,$BD,$72,$05,$10,$08,$BD,$0D,$05,$29,$0F
    .byte $9D,$0D,$05,$C8,$4C,$1E,$8C,$C8,$B1,$F0,$9D,$97,$05,$BD,$72,$05
    .byte $29,$7F,$9D,$72,$05,$C8,$4C,$1E,$8C,$C8,$4C,$0E,$91
    INY                         ; 91A6
    LDA ($F0),Y                 ; 91A7
    BEQ B15D_91C0               ; 91A9
    AND #$0F                    ; 91AB
    BEQ B15D_91D0               ; 91AD
    LDA ($F0),Y                 ; 91AF
    STA $05B9,X                 ; 91B1
    LDA $0572,X                 ; 91B4
    ORA #$20                    ; 91B7
    STA $0572,X                 ; 91B9
B15D_91BC:
    INY                         ; 91BC
    JMP ParseCommandsFormat0    ; 91BD
B15D_91C0:
    LDA $0572,X                 ; 91C0
    AND #$DF                    ; 91C3
    STA $0572,X                 ; 91C5
    LDA #$00                    ; 91C8
    STA $05B9,X                 ; 91CA
    JMP B15D_91BC               ; 91CD
B15D_91D0:
    LDA ($F0),Y                 ; 91D0
    STA $0567,X                 ; 91D2
    JMP B15D_91BC               ; 91D5
    INY                         ; 91D8
    LDA ($F0),Y                 ; 91D9
    BMI B15D_91E5               ; 91DB
    ASL A                       ; 91DD
B15D_91DE:
    STA $058E,X                 ; 91DE
    INY                         ; 91E1
    JMP ParseCommandsFormat0    ; 91E2
B15D_91E5:
    ASL A                       ; 91E5
    ORA #$80                    ; 91E6
    JMP B15D_91DE               ; 91E8
; data region $2BB1EB-$2BB286 (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $914D
    .byte $C8,$B1,$F0,$F0,$3F,$38,$E9,$50,$9D,$B1,$05,$BD,$72,$05,$09,$10
    .byte $9D,$72,$05,$C8,$B1,$F0,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$F2,$C6,$F2,$F0,$0D,$BD,$0D,$05,$18,$7D,$0D,$05,$C6,$F2,$D0
    .byte $F9,$F0,$03,$BD,$0D,$05,$9D,$AB,$05,$B1,$F0,$29,$0F,$9D,$AF,$05
    .byte $C8,$4C,$1E,$8C,$BD,$72,$05,$29,$EF,$9D,$72,$05,$C8,$4C,$1E,$8C
    .byte $C8,$BD,$72,$05,$10,$08,$B1,$F0,$29,$0F,$F0,$1D,$D0,$04,$B1,$F0
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$BB,$05
    .byte $A9,$00,$9D,$BD,$05,$C8,$4C,$1E,$8C,$A9,$80,$9D,$BB,$05,$D0,$F5
    .byte $C8,$B1,$F0,$9D,$86,$05,$BD,$13,$05,$C8,$4C,$1E,$8C,$C8,$B1,$F0
    .byte $8D,$6A,$05,$A9,$00,$8D,$70,$05,$C8,$4C,$1E,$8C
B15D_9287:
    LDA $0531,X                 ; 9287
    STA $0525,X                 ; 928A
    LDA $0537,X                 ; 928D
    STA $052B,X                 ; 9290
    JMP B15D_92C9               ; 9293
B15D_9296:
    INY                         ; 9296
    LDA ($F0),Y                 ; 9297
    CMP #$FF                    ; 9299
    BNE B15D_92BF               ; 929B
    INY                         ; 929D
    LDA ($F0),Y                 ; 929E
    STA $0525,X                 ; 92A0
    STA $F2                     ; 92A3
    INY                         ; 92A5
    LDA ($F0),Y                 ; 92A6
    STA $052B,X                 ; 92A8
    STA $F1                     ; 92AB
    LDA $F2                     ; 92AD
    STA $F0                     ; 92AF
    LDY #$00                    ; 92B1
B15D_92B3:
    LDA $0513,X                 ; 92B3
    LSR A                       ; 92B6
    BCS B15D_92BC               ; 92B7
    JMP ParseCommandsFormat0    ; 92B9
B15D_92BC:
    JMP ParseCommandsFormat1    ; 92BC
B15D_92BF:
    INC $0519,X                 ; 92BF
    CMP $0519,X                 ; 92C2
    BEQ B15D_92D7               ; 92C5
    BCS B15D_9287               ; 92C7
B15D_92C9:
    LDY #$00                    ; 92C9
    LDA $0525,X                 ; 92CB
    STA $F0                     ; 92CE
    LDA $052B,X                 ; 92D0
    STA $F1                     ; 92D3
    BNE B15D_92B3               ; 92D5
B15D_92D7:
    LDA #$00                    ; 92D7
    STA $0519,X                 ; 92D9
    LDA $0513,X                 ; 92DC
    AND #$F7                    ; 92DF
    STA $0513,X                 ; 92E1
    INY                         ; 92E4
    TYA                         ; 92E5
    CLC                         ; 92E6
    ADC $F0                     ; 92E7
    STA $F0                     ; 92E9
    LDA #$00                    ; 92EB
    TAY                         ; 92ED
    ADC $F1                     ; 92EE
    STA $F1                     ; 92F0
    LDA $0513,X                 ; 92F2
    LSR A                       ; 92F5
    BCS B15D_92FB               ; 92F6
    JMP ParseCommandsFormat0    ; 92F8
B15D_92FB:
    LDA $0513,X                 ; 92FB
    AND #$FB                    ; 92FE
    STA $0513,X                 ; 9300
    JMP ParseCommandsFormat1    ; 9303
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump ($FF + address), $xF end (EndChannelTrack); lower ones set the attenuation
    CMP #$0E                    ; 9306
    BEQ B15D_9296               ; 9308
    BCC B15D_930F               ; 930A
    JMP EndChannelTrack         ; 930C
B15D_930F:
    CMP #$0D                    ; 930F
    BEQ B15D_934C               ; 9311
    CMP #$0C                    ; 9313
    BEQ B15D_9340               ; 9315
    CMP #$0B                    ; 9317
    BEQ B15D_9326               ; 9319
    LDA ($F0),Y                 ; 931B
    AND #$0F                    ; 931D
    STA $056D,X                 ; 931F
    INY                         ; 9322
    JMP ParseCommandsFormat0    ; 9323
B15D_9326:
    INY                         ; 9326
    TYA                         ; 9327
    CLC                         ; 9328
    ADC $F0                     ; 9329
    STA $0531,X                 ; 932B
    LDA #$00                    ; 932E
    ADC $F1                     ; 9330
    STA $0537,X                 ; 9332
    LDA $0513,X                 ; 9335
    ORA #$08                    ; 9338
    STA $0513,X                 ; 933A
    JMP RunSoundStream          ; 933D
B15D_9340:
    INY                         ; 9340
    LDA $0513,X                 ; 9341
    AND #$DF                    ; 9344
    STA $0513,X                 ; 9346
    JMP RunSoundStream          ; 9349
B15D_934C:
    LDA $0513,X                 ; 934C
    AND #$20                    ; 934F
    BEQ B15D_9356               ; 9351
    JMP B15D_9374               ; 9353
B15D_9356:
    JSR ReadTrackJumpPointer    ; 9356
    INY                         ; 9359
    TYA                         ; 935A
    CLC                         ; 935B
    ADC $F0                     ; 935C
    STA $0549,X                 ; 935E
    LDA #$00                    ; 9361
    TAY                         ; 9363
    ADC $F1                     ; 9364
    STA $054F,X                 ; 9366
    LDA $0513,X                 ; 9369
    ORA #$20                    ; 936C
    STA $0513,X                 ; 936E
    JMP B15D_92C9               ; 9371
B15D_9374:
    LDA $0549,X                 ; 9374
    STA $F0                     ; 9377
    LDA $054F,X                 ; 9379
    STA $F1                     ; 937C
    LDA $0513,X                 ; 937E
    AND #$DF                    ; 9381
    STA $0513,X                 ; 9383
    LDY #$00                    ; 9386
    JMP RunSoundStream          ; 9388
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA $0507,X                 ; 938B
    STA $F4                     ; 938E
    LDA #$00                    ; 9390
    STA $0507,X                 ; 9392
    TXA                         ; 9395
    ASL A                       ; 9396
    TAX                         ; 9397
    LDA B15D_9547,X             ; 9398
    STA $F2                     ; 939B
    INX                         ; 939D
    LDA B15D_9547,X             ; 939E
    STA $F3                     ; 93A1
    LDX $0558                   ; 93A3
    JMP ($00F2)                 ; 93A6
    LDA #$30                    ; 93A9
    JSR GetChannelRegOffset     ; 93AB
    BCS B15D_93B6               ; 93AE
    STA SQ1_VOL,X               ; 93B0
    JSR ApuWriteDelay           ; 93B3
B15D_93B6:
    LDX $0558                   ; 93B6
    RTS                         ; 93B9
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 93BA
    STA SND_CHN                 ; 93BC
    LDA #$00                    ; 93BF
    STA TRI_LINEAR              ; 93C1
    LDA #$0F                    ; 93C4
    STA SND_CHN                 ; 93C6
    RTS                         ; 93C9
    LDX $055D                   ; 93CA
    LDA #$30                    ; 93CD
    STA SQ1_VOL,X               ; 93CF
    JSR ApuWriteDelay           ; 93D2
    LDA #$7F                    ; 93D5
    STA SQ1_SWEEP,X             ; 93D7
    JSR ApuWriteDelay           ; 93DA
    LDA $0517                   ; 93DD
    AND #$F9                    ; 93E0
    STA $0517                   ; 93E2
    STX $058A                   ; 93E5
    LDA $0507,X                 ; 93E8
    BEQ B15D_93F3               ; 93EB
    LDY $055D                   ; 93ED
    JSR RestoreMusicChannel     ; 93F0
B15D_93F3:
    LDX $0558                   ; 93F3
    RTS                         ; 93F6
    .byte $A9
; data region $2BB3F8-$2BB3FF (code): code reachable from executed code but not decoded: entry of the sound driver jump table read by the code at $9395
    .byte $30,$8D,$0C,$40,$20,$1D,$94,$60
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 9400
    TYA                         ; 9401
    CLC                         ; 9402
    ADC $F0                     ; 9403
    STA $0525,X                 ; 9405
    LDA #$00                    ; 9408
    ADC $F1                     ; 940A
    STA $052B,X                 ; 940C
    RTS                         ; 940F
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 9410
    LDA ($F0),Y                 ; 9411
    STA $0525,X                 ; 9413
    INY                         ; 9416
    LDA ($F0),Y                 ; 9417
    STA $052B,X                 ; 9419
    RTS                         ; 941C
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 941D
    NOP                         ; 941E
    NOP                         ; 941F
    NOP                         ; 9420
    NOP                         ; 9421
    NOP                         ; 9422
    NOP                         ; 9423
    NOP                         ; 9424
    NOP                         ; 9425
    NOP                         ; 9426
    RTS                         ; 9427
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 9428
    LDA $05CD                   ; 942B
    CMP #$FF                    ; 942E
    BEQ B15D_943E               ; 9430
    CMP #$FE                    ; 9432
    BEQ B15D_9442               ; 9434
    JSR PlayRequestedSound      ; 9436
    LDA #$FF                    ; 9439
    STA $05CD                   ; 943B
B15D_943E:
    JSR UpdateSoundChannels     ; 943E
    RTS                         ; 9441
B15D_9442:
    LDA #$00                    ; 9442
    STA $0507                   ; 9444
    STA $0508                   ; 9447
    STA $0509                   ; 944A
    STA $050A                   ; 944D
    STA $050B                   ; 9450
    STA $050C                   ; 9453
    JSR SilenceApu              ; 9456
    JSR UpdateSoundChannels     ; 9459
    LDA #$FF                    ; 945C
    STA $05CD                   ; 945E
    RTS                         ; 9461
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY $05CD                   ; 9462
    LDA B15D_980E,Y             ; 9465
    JSR PlaySound               ; 9468
    RTS                         ; 946B
PlayDrumSound:
; sound driver: drum played as a sound effect: number kept in a work byte, SelectSoundStubY with $3D, then StartSound with the number; Y = result, A = 7; Smart Monkey bank 0EC $8CFA
    STA $05CB                   ; 946C
    LDA #$3D                    ; 946F
    JSR SelectSoundStubY        ; 9471
    LDA $05CB                   ; 9474
    JSR PlaySound               ; 9477
    TAY                         ; 947A
    LDA #$07                    ; 947B
    RTS                         ; 947D
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7; called first by UpdateSoundChannel
    LDY #$31                    ; 947E
    CMP #$32                    ; 9480
    BEQ B15D_948A               ; 9482
    CMP #$36                    ; 9484
    BEQ B15D_948A               ; 9486
    LDY #$3D                    ; 9488
B15D_948A:
    LDA #$07                    ; 948A
    RTS                         ; 948C
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 948D
    JSR UpdateAutoPowerOff      ; 9490
    RTS                         ; 9493
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA $0FF0                   ; 9494
    EOR VT_412C                 ; 9497
    AND #$80                    ; 949A
    BEQ B15D_94D2               ; 949C
    LDA VT_412C                 ; 949E
    AND #$80                    ; 94A1
    STA $0FF0                   ; 94A3
    LDA $0FF0                   ; 94A6
    AND #$80                    ; 94A9
    BNE B15D_94CC               ; 94AB
    LDA $0FF1                   ; 94AD
    CMP $0FF4                   ; 94B0
    BCS B15D_94B8               ; 94B3
    JMP ReturnToMenu            ; 94B5
B15D_94B8:
    LDA #$04                    ; 94B8
    STA VT_411C                 ; 94BA
    LDA #$00                    ; 94BD
    STA $0FFC                   ; 94BF
    STA $0FFD                   ; 94C2
    STA $0FFE                   ; 94C5
    STA $0FFF                   ; 94C8
    RTS                         ; 94CB
B15D_94CC:
    LDA #$00                    ; 94CC
    STA $0FF1                   ; 94CE
    RTS                         ; 94D1
B15D_94D2:
    LDA $0FF0                   ; 94D2
    BEQ B15D_94E1               ; 94D5
    LDA $0FF1                   ; 94D7
    CMP #$FF                    ; 94DA
    BEQ B15D_94E1               ; 94DC
    INC $0FF1                   ; 94DE
B15D_94E1:
    RTS                         ; 94E1
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 94E2
    AND #$80                    ; 94E5
    BNE B15D_952C               ; 94E7
    LDA PadHeld                 ; 94E9
    BEQ B15D_94F6               ; 94EB
    LDA #$00                    ; 94ED
    STA $0FF2                   ; 94EF
    STA $0FF3                   ; 94F2
    RTS                         ; 94F5
B15D_94F6:
    LDA $0FF2                   ; 94F6
    CLC                         ; 94F9
    ADC #$01                    ; 94FA
    STA $0FF2                   ; 94FC
    LDA $0FF3                   ; 94FF
    ADC #$00                    ; 9502
    STA $0FF3                   ; 9504
    LDA $0FF3                   ; 9507
    CMP $0FF7                   ; 950A
    BCC B15D_952C               ; 950D
    BNE B15D_9519               ; 950F
    LDA $0FF2                   ; 9511
    CMP $0FF6                   ; 9514
    BCC B15D_952C               ; 9517
B15D_9519:
    LDA #$04                    ; 9519
    STA VT_411C                 ; 951B
    LDA #$00                    ; 951E
    STA $0FFC                   ; 9520
    STA $0FFD                   ; 9523
    STA $0FFE                   ; 9526
    STA $0FFF                   ; 9529
B15D_952C:
    RTS                         ; 952C
B15D_952D:
    .byte $01
; data region $2BB52E-$2BB538 (table): noise-note to sound number table, 12 entries indexed by the note nibble (LDA $952D,X at $8C9A)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B15D_9539:
    .byte $00,$04,$08,$0C,$00,$0C
B15D_953F:
    .byte $BB,$89
; data region $2BB541-$2BB542 (table): sound jump table, 4 words indexed by channel flags & $06 (code at $896D)
    .byte $67,$8A,$7B,$8A,$CC,$8A
B15D_9547:
; data region $2BB547-$2BB54E (table): sound jump table, one word per channel 0-5 (code at $9395)
    .byte $A9,$93,$A9,$93,$BA,$93,$F7,$93,$CA,$93,$A9,$93
B15D_9553:
    .byte $A6,$90,$D0,$90,$36,$91,$06,$93
B15D_955B:
; data region $2BB55B-$2BB5A2 (table): note period table, 36 words: read at $8EF5 (base $9573, note*2 + transpose) and at $8E90 (negative transpose, base $955B)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B15D_9573:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
; data region $2BB5A3-$2BB5A6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05,$F1,$97
; data region $2BB5A7-$2BB5AA (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05,$F1,$97
; data region $2BB5AB-$2BB5AE (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05,$F7,$97
; data region $2BB5AF-$2BB5B2 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05,$04,$98
; data region $2BB5B3-$2BB5B6 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$05,$04,$98
B15D_95B7:
; data region $2BB5B7-$2BB780 (table): envelope pointer table ($95B7, 49 words, up to the first record) and the envelope records they point at, read through ($F2),Y by the volume envelope code at $89BB and the pitch envelope code at $8B4F; each record ends with $FF or $FE count
    .byte $19,$96,$1F,$96,$25,$96,$2B,$96,$31,$96,$38,$96,$3E,$96,$44,$96
    .byte $4A,$96,$51,$96,$55,$96,$5B,$96,$61,$96,$6B,$96,$71,$96,$77,$96
    .byte $7C,$96,$83,$96,$8A,$96,$90,$96,$95,$96,$9B,$96,$A2,$96,$A8,$96
    .byte $AF,$96,$B5,$96,$BE,$96,$C3,$96,$CA,$96,$D0,$96,$D7,$96,$DD,$96
    .byte $E3,$96,$EC,$96,$F4,$96,$FA,$96,$FF,$96,$05,$97,$0C,$97,$13,$97
    .byte $19,$97,$20,$97,$2F,$97,$3E,$97,$4D,$97,$5C,$97,$61,$97,$62,$97
    .byte $72,$97,$14,$25,$34,$30,$11,$FF,$16,$25,$34,$30,$11,$FF,$15,$16
    .byte $15,$14,$13,$FF,$14,$25,$34,$43,$52,$FF,$18,$17,$16,$15,$14,$13
    .byte $FF,$14,$25,$36,$35,$34,$FF,$17,$28,$37,$30,$12,$FF,$17,$16,$15
    .byte $14,$13,$FF,$14,$15,$16,$15,$14,$13,$FF,$16,$25,$34,$FF,$16,$15
    .byte $34,$43,$52,$FF,$14,$14,$34,$43,$52,$FF,$17,$16,$25,$44,$63,$FB
    .byte $53,$52,$FE,$FF,$16,$15,$34,$43,$52,$FF,$1A,$24,$23,$12,$11,$FF
    .byte $19,$25,$34,$43,$FF,$1A,$16,$15,$44,$30,$11,$FF,$1F,$17,$26,$35
    .byte $44,$53,$FF,$16,$15,$24,$33,$43,$FF,$17,$15,$14,$43,$FF,$1B,$16
    .byte $25,$34,$43,$FF,$1F,$18,$27,$36,$45,$54,$FF,$19,$16,$25,$34,$43
    .byte $FF,$1B,$17,$26,$35,$44,$53,$FF,$16,$16,$15,$14,$13,$FF,$1F,$19
    .byte $28,$37,$46,$55,$64,$73,$FF,$18,$35,$24,$13,$FF,$17,$16,$35,$34
    .byte $33,$12,$FF,$15,$16,$15,$14,$13,$FF,$1B,$17,$26,$35,$44,$53,$FF
    .byte $1A,$18,$17,$16,$15,$FF,$18,$16,$25,$34,$43,$FF,$1F,$17,$26,$35
    .byte $44,$33,$20,$12,$FF,$1B,$18,$26,$35,$44,$53,$62,$FF,$16,$15,$24
    .byte $33,$42,$FF,$14,$25,$34,$43,$FF,$15,$27,$16,$15,$14,$FF,$1D,$29
    .byte $28,$37,$46,$55,$FF,$1C,$18,$17,$16,$15,$14,$FF,$14,$16,$15,$14
    .byte $13,$FF,$14,$14,$35,$44,$53,$42,$FF,$FB,$11,$12,$13,$12,$11,$10
    .byte $1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$23,$12,$11,$20,$1F
    .byte $1E,$2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E
    .byte $2D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D
    .byte $1E,$1F,$20,$FE,$FF,$FB,$10,$17,$FE,$FF,$FF,$50,$FB,$11,$12,$13
    .byte $12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF,$FB,$11,$12,$14,$12
    .byte $11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B15D_9781:
; data region $2BB781-$2BB7F0 (table): DMC sample table, 4 bytes ($4010-$4013) per entry, read at $8CEA with index sound - $35 (sounds $37 and up) or note + $0584; 28 entries up to the stream data that follows
    .byte $0F
B15D_9782:
    .byte $00
B15D_9783:
    .byte $05
B15D_9784:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C,$01,$45,$24
    .byte $21,$11,$FF,$01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B15D_980E:
; data region $2BB80E-$2BB83D (table): sound request table: request $05CD (or the game's own request byte) -> sound number, read by LDA $980E,Y at $9465; 48 entries up to the sound pointer table
    .byte $28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15
    .byte $16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B15D_983E:
; data region $2BB83E-$2BB88F (table): sound pointer table, 42 words up to the first sound header (StartSound takes sounds below $37; LDA $983E,Y at $87D4)
    .byte $00,$00,$A3,$95,$A7,$95,$AB,$95,$AF,$95,$B3,$95,$5C,$9B,$66,$9B
    .byte $74,$9B,$8C,$9B,$B5,$9B,$CD,$9B,$D7,$9B,$45,$9C,$BB,$9C,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $92,$98,$46,$9A
; data region $2BB892-$2BB89B (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $02,$00,$9C,$98,$01,$22,$99,$02,$BC,$99,$E9,$30,$EA,$03,$D5,$70
    .byte $02,$12,$E3,$41,$41,$91,$C1,$41,$41,$91,$C1,$41,$31,$21,$01,$E4
    .byte $91,$C1,$C3,$B1,$B1,$E3,$71,$C1,$E4,$B1,$B1,$E3,$71,$C1,$43,$01
    .byte $E4,$97,$C1,$E3,$21,$41,$51,$91,$73,$51,$41,$E4,$B1,$E3,$01,$21
    .byte $31,$43,$E4,$43,$E3,$41,$51,$61,$71,$81,$91,$A1,$B1,$03,$E4,$B1
    .byte $97,$C1,$E3,$91,$B1,$E2,$01,$C1,$E3,$B1,$91,$81,$C1,$B3,$81,$47
    .byte $41,$91,$B1,$E2,$01,$C1,$E3,$B1,$91,$81,$C1,$93,$81,$97,$C1,$51
    .byte $21,$91,$C1,$81,$41,$B1,$C1,$E2,$01,$E3,$B1,$91,$C1,$B1,$91,$81
    .byte $C1,$91,$41,$51,$21,$41,$01,$21,$E4,$B1,$9F,$FE,$FF,$9C,$98,$FD
    .byte $EA,$03,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$E4,$41,$C1,$21,$41,$91,$41,$01,$41,$41,$B1,$71,$B1,$41
    .byte $B1,$71,$B1,$41,$91,$E3,$01,$E4,$91,$41,$91,$E3,$01,$E4,$91,$21
    .byte $91,$51,$91,$41,$71,$21,$01,$71,$71,$71,$71,$01,$71,$41,$71,$01
    .byte $01,$21,$01,$01,$01,$01,$41,$41,$71,$B1,$91,$01,$91,$41,$91,$41
    .byte $71,$E3,$01,$E4,$91,$B1,$E3,$01,$41,$C1,$E4,$41,$B1,$81,$B1,$41
    .byte $B1,$81,$B1,$41,$71,$E3,$01,$E4,$41,$81,$51,$41,$21,$91,$41,$91
    .byte $41,$91,$41,$01,$41,$21,$51,$91,$51,$41,$81,$B1,$81,$51,$81,$91
    .byte $B1,$21,$41,$51,$81,$91,$51,$41,$21,$41,$C1,$71,$71,$01,$91,$41
    .byte $91,$01,$91,$41,$91,$FE,$FF,$22,$99,$FD,$EA,$03,$D5,$02,$E3,$01
    .byte $01,$41,$C1,$01,$01,$41,$C1,$41,$C1,$21,$C1,$41,$C1,$91,$C1,$41
    .byte $41,$71,$C1,$71,$71,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$41,$21
    .byte $C1,$51,$C1,$71,$C1,$21,$01,$41,$C1,$C1,$71,$41,$C1,$41,$41,$41
    .byte $C1,$21,$C1,$41,$C1,$51,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41
    .byte $C1,$41,$C1,$41,$C1,$41,$41,$41,$C1,$81,$C1,$41,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$41,$41,$41,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$21
    .byte $21,$21,$C1,$41,$41,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41
    .byte $C1,$21,$C1,$41,$C1,$21,$C1,$91,$C1,$C1,$91,$91,$C1,$91,$91,$FE
    .byte $FF,$BC,$99,$FD,$02,$00,$50,$9A,$01,$A6,$9A,$02,$12,$9B,$E9,$30
    .byte $EA,$03,$D6,$70,$02,$12,$E3,$40,$72,$90,$E2,$02,$E3,$40,$72,$90
    .byte $E2,$02,$E3,$91,$51,$41,$21,$55,$21,$E4,$B0,$E3,$42,$40,$72,$E4
    .byte $B0,$E3,$42,$40,$72,$41,$21,$01,$E4,$B1,$E3,$07,$00,$92,$90,$52
    .byte $51,$C1,$01,$C1,$E4,$70,$E3,$42,$40,$02,$21,$C1,$E4,$71,$C1,$E3
    .byte $00,$92,$90,$52,$50,$22,$73,$E4,$70,$E3,$42,$40,$02,$23,$03,$FE
    .byte $FF,$50,$9A,$FD,$EA,$03,$D6,$B1,$17,$72,$E4,$00,$70,$40,$70,$00
    .byte $90,$50,$90,$00,$70,$40,$70,$00,$90,$50,$90,$21,$91,$71,$51,$51
    .byte $21,$71,$21,$70,$E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40
    .byte $E4,$70,$E3,$40,$E4,$B0,$E3,$40,$70,$40,$E4,$B0,$E3,$40,$E4,$70
    .byte $70,$70,$70,$20,$20,$70,$70,$01,$41,$71,$41,$01,$91,$51,$91,$01
    .byte $91,$51,$91,$01,$71,$41,$71,$71,$41,$01,$71,$01,$91,$51,$91,$21
    .byte $51,$21,$71,$01,$71,$41,$71,$71,$41,$01,$41,$FE,$FF,$A6,$9A,$FD
    .byte $EA,$03,$D6,$02,$E3,$01,$C1,$91,$C1,$01,$C1,$51,$C1,$91,$51,$41
    .byte $21,$21,$91,$51,$91,$41,$C1,$41,$C1,$71,$C1,$41,$C1,$01,$C1,$41
    .byte $C1,$01,$C1,$01,$01,$01,$C1,$91,$C1,$51,$C1,$91,$C1,$41,$C1,$01
    .byte $C1,$71,$C1,$01,$C1,$01,$91,$51,$91,$51,$C1,$21,$C1,$01,$C1,$71
    .byte $C1,$01,$C1,$01,$01,$FE,$FF,$12,$9B,$FD
; data region $2BBB5C-$2BBB5F (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04,$60,$9B,$0F,$A0,$C0,$F0,$EF,$FF
; data region $2BBB66-$2BBB69 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04,$6A,$9B,$08,$50,$8B,$00,$00,$51,$05,$60,$52,$FF
; data region $2BBB74-$2BBB77 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04,$78,$9B,$03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40
    .byte $5F,$30,$5F,$20,$5F,$10,$5F,$FF,$01,$04,$93,$9B,$05,$9E,$9B,$02
    .byte $B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF,$01,$EC,$02,$CF,$B9,$AF
    .byte $01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39,$2F,$03,$29,$1F,$19,$1F
    .byte $FF
; data region $2BBBB5-$2BBBB8 (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $00,$04,$B9,$9B,$08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40
    .byte $5F,$30,$5F,$20,$5F,$10,$5F,$FF,$00,$04,$D1,$9B,$0F,$10,$AA,$F0
    .byte $EF,$FF,$01,$04,$DE,$9B,$05,$2F,$9C,$03,$F0,$81,$F0,$FE,$70,$FE
    .byte $30,$02,$30,$00,$02,$30,$83,$F0,$8E,$F0,$97,$F0,$9B,$F0,$AD,$F0
    .byte $AD,$F0,$B7,$F0,$CD,$F0,$D9,$F0,$F4,$E1,$02,$E1,$21,$E1,$32,$E1
    .byte $57,$D1,$68,$D1,$97,$D1,$AF,$D1,$E4,$C2,$01,$C2,$3F,$C2,$61,$C2
    .byte $AB,$B2,$D3,$B3,$2B,$B3,$5B,$B3,$C4,$B3,$FA,$B4,$76,$B4,$BA,$B5
    .byte $4E,$B5,$9E,$B6,$4E,$B6,$AE,$B6,$AE,$FF,$03,$5C,$46,$33,$02,$00
    .byte $04,$52,$53,$54,$55,$56,$57,$68,$69,$6A,$6B,$7C,$7D,$7E,$7F,$FF
; data region $2BBC45-$2BBC4B (sound): sound header (channel count - 1, then channel and stream pointer per channel), pointed at by the sound pointer table $983E and read by StartSound $87B7
    .byte $01,$04,$4C,$9C,$05,$7C,$9C,$01,$70,$A2,$FB,$F3,$BA,$83,$97,$53
    .byte $37,$23,$17,$FE,$18,$FB,$B3,$8A,$33,$37,$23,$27,$13,$27,$FE,$03
    .byte $FB,$73,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$43,$8A,$33,$37
    .byte $23,$27,$13,$27,$FE,$03,$FF,$02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA
    .byte $EF,$FE,$02,$0A,$EE,$01,$EF,$02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01
    .byte $EF,$0A,$ED,$ED,$03,$FB,$E9,$EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA
    .byte $EF,$0A,$ED,$01,$EF,$07,$EC,$EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B
    .byte $5C,$4B,$3B,$2C,$1C,$FF,$00,$04,$BF,$9C,$01,$70,$88,$B0,$64,$B0
    .byte $15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$64,$FE,$04,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
