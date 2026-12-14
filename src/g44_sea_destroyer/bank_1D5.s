; Sea Destroyer -- bank $1D5, file $3AA000-$3ABFFF, CPU $8000-$9FFF
; code 2990 bytes, CPU data 1242, graphics 0, untouched 5297
.segment "BANK_1D5"

    .byte $0A
; data region $3AA001-$3AA04C (table): frame pointer table at $8001 (bank 1D5, 38 entries up to the first record), read by DrawObject/DrawSpriteByIndex
    .addr B1D5_804D             ; 8001
    .addr B1D5_8075             ; 8003
    .addr B1D5_808D             ; 8005
    .addr B1D5_80A5             ; 8007
    .addr B1D5_80BD             ; 8009
    .addr B1D5_80D5             ; 800B
    .addr B1D5_80ED             ; 800D
    .addr B1D5_8105             ; 800F
    .addr B1D5_811D             ; 8011
    .addr B1D5_8135             ; 8013
    .addr B1D5_814D             ; 8015
    .addr B1D5_8165             ; 8017
    .addr B1D5_817D             ; 8019
    .addr B1D5_81D5             ; 801B
    .addr B1D5_81F9             ; 801D
    .addr B1D5_821D             ; 801F
    .addr B1D5_8241             ; 8021
    .addr B1D5_8265             ; 8023
    .addr B1D5_8289             ; 8025
    .addr B1D5_82ED             ; 8027
    .addr B1D5_8319             ; 8029
    .addr B1D5_8345             ; 802B
    .addr B1D5_8361             ; 802D
    .addr B1D5_837D             ; 802F
    .addr B1D5_83A1             ; 8031
    .addr B1D5_83C5             ; 8033
    .addr B1D5_8439             ; 8035
    .addr B1D5_8455             ; 8037
    .addr B1D5_8471             ; 8039
    .addr B1D5_848D             ; 803B
    .addr B1D5_84A9             ; 803D
    .addr B1D5_84C5             ; 803F
    .addr B1D5_84E1             ; 8041
    .addr B1D5_84FD             ; 8043
    .addr B1D5_8571             ; 8045
    .addr B1D5_8595             ; 8047
    .addr B1D5_85B9             ; 8049
    .addr B1D5_85F5             ; 804B
B1D5_804D:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_81C5             ; 8055
    .byte $03,$0F,$08,$0E,$08,$13,$08,$15,$0F,$05,$F8,$ED,$01,$03,$F8,$F5
    .byte $03,$03,$F8,$FD,$05,$03,$F8,$05,$07,$03,$F8,$0D,$09,$03
B1D5_8075:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_81C5             ; 807D
    .byte $03,$01,$03,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD,$0B,$03
B1D5_808D:
    .byte $00,$00,$00,$00
    .addr B1D5_81A5             ; 8091
    .byte $00,$00,$00,$00,$05,$01,$04,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD
    .byte $0D,$01
B1D5_80A5:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_81C5             ; 80AD
    .byte $05,$01,$04,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD,$0F,$03
B1D5_80BD:
    .byte $00,$00,$00,$00,$00,$00
    .addr B1D5_81B5             ; 80C3
    .byte $00,$00,$05,$01,$04,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD,$0D,$02
B1D5_80D5:
    .byte $00,$00,$00,$00
    .addr B1D5_81A5             ; 80D9
    .byte $00,$00,$00,$00,$03,$01,$03,$03,$04,$03,$0C,$05,$0F,$01,$FC,$FD
    .byte $11,$01
B1D5_80ED:
    .byte $00,$00,$00,$00
    .addr B1D5_81A5             ; 80F1
    .byte $00,$00,$00,$00,$02,$01,$03,$03,$04,$03,$0C,$05,$0F,$01,$FC,$FD
    .byte $13,$01
B1D5_8105:
    .byte $00,$00,$00,$00,$00,$00
    .addr B1D5_81B5             ; 810B
    .byte $00,$00,$02,$01,$02,$03,$03,$03,$0D,$05,$0F,$01,$FD,$FD,$15,$02
B1D5_811D:
; data region $3AA11D-$3AA12E (sprite): frame record $811D (entry 8) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_81C5             ; 8125
    .byte $03,$01,$03,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD,$17,$03
B1D5_8135:
; data region $3AA135-$3AA146 (sprite): frame record $8135 (entry 9) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_81C5             ; 813D
    .byte $03,$01,$03,$03,$08,$03,$08,$05,$0F,$01,$F8,$FD,$19,$03
B1D5_814D:
; data region $3AA14D-$3AA15E (sprite): frame record $814D (entry 10) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B1D5_81B5             ; 8153
    .byte $00,$00,$02,$01,$02,$03,$03,$03,$0D,$05,$0F,$01,$FD,$FD,$1B,$02
B1D5_8165:
; data region $3AA165-$3AA176 (sprite): frame record $8165 (entry 11) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B1D5_81B5             ; 816B
    .byte $00,$00,$02,$01,$02,$03,$03,$03,$0D,$05,$0F,$01,$FD,$FD,$1D,$02
B1D5_817D:
; data region $3AA17D-$3AA18E (sprite): frame record $817D (entry 12) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $00,$00,$00,$00,$00,$00
    .addr B1D5_81B5             ; 8183
    .byte $00,$00,$02,$01,$02,$03,$03,$03,$0D,$05,$0F,$01,$FD,$FD,$1B,$42
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
B1D5_81A5:
    .byte $3B,$20,$16,$06,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_81B5:
    .byte $3B,$10,$00,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_81C5:
    .byte $3B,$1C,$0C,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_81D5:
    .byte $40,$00
    .addr B1D5_82AD             ; 81D7
    .byte $00,$00,$00,$00,$00,$00,$01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04
    .byte $F8,$EC,$01,$00,$F8,$F4,$03,$00,$F8,$FC,$05,$00,$F8,$04,$07,$00
B1D5_81F9:
    .byte $40,$00
    .addr B1D5_82AD             ; 81FB
    .byte $00,$00,$00,$00,$00,$00,$01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04
    .byte $F8,$EC,$07,$40,$F8,$F4,$05,$40,$F8,$FC,$03,$40,$F8,$04,$01,$40
B1D5_821D:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_82DD             ; 8225
    .byte $01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04,$F8,$EC,$01,$03,$F8,$F4
    .byte $03,$03,$F8,$FC,$05,$03,$F8,$04,$07,$03
B1D5_8241:
    .byte $40,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_82DD             ; 8249
    .byte $01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04,$F8,$EC,$07,$43,$F8,$F4
    .byte $05,$43,$F8,$FC,$03,$43,$F8,$04,$01,$43
B1D5_8265:
    .byte $40,$00,$00,$00,$00,$00
    .addr B1D5_82CD             ; 826B
    .byte $00,$00,$01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04,$F8,$EC,$01,$02
    .byte $F8,$F4,$03,$02,$F8,$FC,$05,$02,$F8,$04,$07,$02
B1D5_8289:
    .byte $40,$00,$00,$00,$00,$00
    .addr B1D5_82CD             ; 828F
    .byte $00,$00,$01,$0E,$07,$09,$08,$14,$08,$0C,$04,$04,$F8,$EC,$07,$42
    .byte $F8,$F4,$05,$42,$F8,$FC,$03,$42,$F8,$04,$01,$42
B1D5_82AD:
    .byte $3B,$1A,$0A,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
B1D5_82CD:
    .byte $3B,$10,$00,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_82DD:
    .byte $3B,$1C,$0C,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_82ED:
    .byte $80,$00
    .addr B1D5_83F9             ; 82EF
    .byte $00,$00,$00,$00,$00,$00,$03,$08,$08,$09,$08,$0C,$18,$0C,$13,$06
    .byte $F8,$F4,$01,$00,$F8,$FC,$03,$00,$F8,$04,$05,$00,$08,$F4,$07,$00
    .byte $08,$FC,$09,$00,$08,$04,$0B,$00
B1D5_8319:
    .byte $80,$00
    .addr B1D5_83F9             ; 831B
    .byte $00,$00,$00,$00,$00,$00,$03,$08,$08,$09,$08,$0C,$18,$0C,$13,$06
    .byte $F8,$F4,$05,$40,$F8,$FC,$03,$40,$F8,$04,$01,$40,$08,$F4,$0B,$40
    .byte $08,$FC,$09,$40,$08,$04,$07,$40
B1D5_8345:
    .byte $80,$00,$00,$00,$00,$00
    .addr B1D5_8419             ; 834B
    .byte $00,$00,$05,$05,$03,$07,$08,$07,$08,$09,$13,$02,$F8,$F9,$0D,$02
    .byte $F8,$01,$0F,$02
B1D5_8361:
    .byte $80,$00,$00,$00,$00,$00
    .addr B1D5_8419             ; 8367
    .byte $00,$00,$05,$05,$03,$07,$08,$07,$08,$09,$13,$02,$F8,$F9,$0F,$42
    .byte $F8,$01,$0D,$42
B1D5_837D:
    .byte $80,$00
    .addr B1D5_83F9             ; 837F
    .byte $00,$00,$00,$00,$00,$00,$05,$07,$03,$10,$08,$0C,$08,$14,$13,$04
    .byte $F8,$F4,$11,$00,$F8,$FC,$13,$00,$F8,$04,$15,$00,$F8,$0C,$17,$00
B1D5_83A1:
    .byte $80,$00
    .addr B1D5_83F9             ; 83A3
    .byte $00,$00,$00,$00,$00,$00,$05,$0F,$03,$08,$08,$14,$08,$0C,$13,$04
    .byte $F8,$EC,$17,$40,$F8,$F4,$15,$40,$F8,$FC,$13,$40,$F8,$04,$11,$40
B1D5_83C5:
    .byte $80,$00
    .addr B1D5_83F9             ; 83C7
    .addr B1D5_8409             ; 83C9
    .byte $00,$00,$00,$00,$08,$27,$08,$21,$08,$27,$08,$21,$13,$08,$F8,$D9
    .byte $19,$01,$F8,$E1,$1B,$01,$F8,$E9,$1D,$01,$F8,$F1,$1F,$01,$F8,$01
    .byte $21,$01,$F8,$09,$23,$01,$F8,$11,$1F,$01,$F8,$19,$25,$01
B1D5_83F9:
    .byte $3B,$1A,$0A,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_8409:
    .byte $3B,$20,$16,$06,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_8419:
    .byte $3B,$10,$00,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
B1D5_8439:
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 843D
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $01,$01,$F8,$01,$01,$41
B1D5_8455:
; data region $3AA455-$3AA466 (sprite): frame record $8455 (entry 27) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 8459
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $03,$01,$F8,$01,$05,$01
B1D5_8471:
; data region $3AA471-$3AA482 (sprite): frame record $8471 (entry 28) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 8475
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $07,$01,$F8,$01,$09,$01
B1D5_848D:
; data region $3AA48D-$3AA49E (sprite): frame record $848D (entry 29) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 8491
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $0B,$01,$F8,$01,$0D,$01
B1D5_84A9:
; data region $3AA4A9-$3AA4BA (sprite): frame record $84A9 (entry 30) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 84AD
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $0F,$01,$F8,$01,$11,$01
B1D5_84C5:
; data region $3AA4C5-$3AA4D6 (sprite): frame record $84C5 (entry 31) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 84C9
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $13,$01,$F8,$01,$15,$01
B1D5_84E1:
; data region $3AA4E1-$3AA4F2 (sprite): frame record $84E1 (entry 32) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $C0,$00,$00,$00
    .addr B1D5_8541             ; 84E5
    .byte $00,$00,$00,$00,$08,$07,$08,$09,$08,$07,$08,$09,$15,$02,$F8,$F9
    .byte $17,$01,$F8,$01,$19,$01
B1D5_84FD:
    .byte $C0,$00,$00,$00,$00,$00
    .addr B1D5_8551             ; 8503
    .byte $00,$00,$08,$1F,$08,$21,$08,$1F,$08,$21,$15,$08,$F8,$E1,$1B,$02
    .byte $F8,$E9,$1D,$02,$F8,$F1,$1F,$02,$F8,$F9,$21,$02,$F8,$01,$23,$02
    .byte $F8,$09,$25,$02,$F8,$11,$27,$02,$F8,$19,$29,$02,$04,$04,$04,$04
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
B1D5_8541:
    .byte $3B,$20,$16,$06,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
B1D5_8551:
    .byte $3B,$10,$00,$0E,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B,$3B
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
B1D5_8571:
; data region $3AA571-$3AA582 (sprite): frame record $8571 (entry 34) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $50,$00
    .addr B1D5_85ED             ; 8573
    .byte $00,$00,$00,$00,$00,$00,$05,$07,$03,$10,$08,$0C,$08,$14,$0B
; data region $3AA584-$3AA594 (sprite): frame record $8571 (entry 34) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$F4,$00,$00,$F8,$FC,$02,$00,$F8,$04,$04,$00,$F8,$0C,$06
    .byte $00
B1D5_8595:
; data region $3AA595-$3AA5A6 (sprite): frame record $8595 (entry 35) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $50,$00
    .addr B1D5_85ED             ; 8597
    .byte $00,$00,$00,$00,$00,$00,$05,$0F,$03,$08,$08,$14,$08,$0C,$0B
; data region $3AA5A8-$3AA5B8 (sprite): frame record $8595 (entry 35) +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord
    .byte $04,$F8,$EC,$06,$40,$F8,$F4,$04,$40,$F8,$FC,$02,$40,$F8,$04,$00
    .byte $40
B1D5_85B9:
; data region $3AA5B9-$3AA5CA (sprite): frame record $85B9 (entry 36) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $50,$00
    .addr B1D5_85ED             ; 85BB
    .addr B1D5_85F1             ; 85BD
    .byte $00,$00,$00,$00,$08,$27,$08,$21,$08,$27,$08,$21,$0B
; data region $3AA5CC-$3AA5EC (sprite): frame record $85B9 (entry 36) +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord
    .byte $08,$F8,$D9,$08,$01,$F8,$E1,$0A,$01,$F8,$E9,$0C,$01,$F8,$F1,$0E
    .byte $01,$F8,$01,$10,$01,$F8,$09,$12,$01,$F8,$11,$0E,$01,$F8,$19,$14
    .byte $01
B1D5_85ED:
    .byte $3B
; data region $3AA5EE-$3AA5FA (palette): sprite palette at $85ED (bytes +1..+$0D) from frame record $8571, read by SetObjectPalettes
    .byte $1B,$0B,$0E
B1D5_85F1:
    .byte $3B
; data region $3AA5F2-$3AA5FE (palette): sprite palette at $85F1 (bytes +1..+$0D) from frame record $85B9, read by SetObjectPalettes
    .byte $20,$16,$06
B1D5_85F5:
; data region $3AA5F5-$3AA606 (sprite): frame record $85F5 (entry 37) header +0..+$11: CHR address, 4 palette pointers, hitbox; read by SetObjectChrBanks/SetObjectPalettes/SetObjectHitbox from DrawObject
    .byte $66,$00,$00,$00,$00,$00
    .addr B1D5_8629             ; 85FB
    .byte $00,$00,$08,$1F,$08,$21,$08,$1F,$08,$21,$08
; data region $3AA608-$3AA628 (sprite): frame record $85F5 (entry 37) +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord
    .byte $08,$F8,$E1,$00,$02,$F8,$E9,$02,$02,$F8,$F1,$04,$02,$F8,$F9,$06
    .byte $02,$F8,$01,$08,$02,$F8,$09,$0A,$02,$F8,$11,$0C,$02,$F8,$19,$0E
    .byte $02
B1D5_8629:
    .byte $3B
; data region $3AA62A-$3AA62C (palette): sprite palette at $8629 (bytes +1..+$0D) from frame record $85F5, read by SetObjectPalettes; bytes from $862D on are the code of StopAllSounds, which the palette read runs into
    .byte $10,$00,$0E
StopAllSounds:
; clear the sound number of all six channels, then SilenceApu
    LDA #$00                    ; 862D
    STX $94                     ; 862F
    TAX                         ; 8631
B1D5_8632:
    STA $0E19,X                 ; 8632
    INX                         ; 8635
    CPX #$06                    ; 8636
    BCC B1D5_8632               ; 8638
    STA $0E7C                   ; 863A
    LDX $94                     ; 863D
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 863F
    STA SND_CHN                 ; 8641
    LDA #$00                    ; 8644
    STA TRI_LINEAR              ; 8646
    LDA #$0F                    ; 8649
    STA SND_CHN                 ; 864B
    LDA #$30                    ; 864E
    STA SQ1_VOL                 ; 8650
    JSR ApuWriteDelay           ; 8653
    STA SQ2_VOL                 ; 8656
    JSR ApuWriteDelay           ; 8659
    STA NOISE_VOL               ; 865C
    JSR ApuWriteDelay           ; 865F
    LDA #$7F                    ; 8662
    JSR ApuWriteDelay           ; 8664
    STA SQ1_SWEEP               ; 8667
    JSR ApuWriteDelay           ; 866A
    STA SQ2_SWEEP               ; 866D
    RTS                         ; 8670
PlaySound:
; A = sound number: kept in RAM; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA $0E70                   ; 8671
    CMP #$37                    ; 8674
    BCC B1D5_867B               ; 8676
    JMP PlayDmcSample           ; 8678
B1D5_867B:
    CMP #$28                    ; 867B
    BCC B1D5_8682               ; 867D
    JSR StopAllSounds           ; 867F
B1D5_8682:
    JMP StartSoundTracks        ; 8682
StartSoundTracks:
; the sound's track list from a pointer table: for each track, if the sound outranks the channel's current one, set the channel's data pointer and reset its state
    STX $96                     ; 8685
    STY $97                     ; 8687
    LDA $0E70                   ; 8689
    ASL A                       ; 868C
    TAY                         ; 868D
    LDA B1D5_96F8,Y             ; 868E
    STA $9A                     ; 8691
    INY                         ; 8693
    LDA B1D5_96F8,Y             ; 8694
    STA $9B                     ; 8697
    LDY #$00                    ; 8699
    LDA ($9A),Y                 ; 869B
    STA $9C                     ; 869D
B1D5_869F:
    INY                         ; 869F
    LDA ($9A),Y                 ; 86A0
    TAX                         ; 86A2
    LDA $0E70                   ; 86A3
    CMP $0E19,X                 ; 86A6
    BCS B1D5_86B0               ; 86A9
    INY                         ; 86AB
    INY                         ; 86AC
    JMP B1D5_8716               ; 86AD
B1D5_86B0:
    INY                         ; 86B0
    LDA ($9A),Y                 ; 86B1
    STA $0E37,X                 ; 86B3
    STA $98                     ; 86B6
    INY                         ; 86B8
    LDA ($9A),Y                 ; 86B9
    STA $0E3D,X                 ; 86BB
    STA $99                     ; 86BE
    LDA #$00                    ; 86C0
    STA $0E2B,X                 ; 86C2
    LDA #$01                    ; 86C5
    STA $0E13,X                 ; 86C7
    CPX #$03                    ; 86CA
    BEQ B1D5_86FA               ; 86CC
    LDA #$F8                    ; 86CE
    STA $0E67,X                 ; 86D0
    CPX #$05                    ; 86D3
    BEQ B1D5_86FA               ; 86D5
    LDA #$00                    ; 86D7
    STA $0E84,X                 ; 86D9
    STA $0E7F,X                 ; 86DC
    STA $0E98,X                 ; 86DF
    CPX #$04                    ; 86E2
    BEQ B1D5_86FA               ; 86E4
    STA $0EA0,X                 ; 86E6
    CPX #$02                    ; 86E9
    BEQ B1D5_86FA               ; 86EB
    STA $0ECB,X                 ; 86ED
    LDA #$01                    ; 86F0
    STA $0EBF,X                 ; 86F2
    LDA #$80                    ; 86F5
    STA $0ECD,X                 ; 86F7
B1D5_86FA:
    STY $94                     ; 86FA
    LDY #$00                    ; 86FC
    LDA ($98),Y                 ; 86FE
    INY                         ; 8700
    CMP #$10                    ; 8701
    BCC B1D5_870A               ; 8703
    CPX #$04                    ; 8705
    BEQ B1D5_870A               ; 8707
    DEY                         ; 8709
B1D5_870A:
    TYA                         ; 870A
    STA $0E25,X                 ; 870B
    LDY $94                     ; 870E
    LDA $0E70                   ; 8710
    STA $0E19,X                 ; 8713
B1D5_8716:
    DEC $9C                     ; 8716
    BMI B1D5_871D               ; 8718
    JMP B1D5_869F               ; 871A
B1D5_871D:
    LDX $96                     ; 871D
    LDY $97                     ; 871F
    RTS                         ; 8721
    .byte $8D,$6F,$0E,$C9,$00,$F0,$03,$4C,$3F,$86,$AD,$1D,$0E,$D0,$0C,$AD
    .byte $19,$0E,$F0,$07,$A2,$00,$A0,$00,$20,$48,$87,$60
B1D5_873E:
    LDA #$30                    ; 873E
    STA SQ1_VOL,X               ; 8740
    JSR ApuWriteDelay           ; 8743
    BNE B1D5_875A               ; 8746
RestoreMusicChannel:
; sound driver: when an effect channel ends, rewrites the music channel's volume and period registers unless it is resting (same code as RestoreMusicChannel in other games)
    LDA $0E25,X                 ; 8748
    AND #$41                    ; 874B
    ORA $0E7B                   ; 874D
    BNE B1D5_873E               ; 8750
    LDA $0E6D,X                 ; 8752
    JSR RefreshChannelVolume    ; 8755
    LDX #$00                    ; 8758
B1D5_875A:
    LDA $0EBB,X                 ; 875A
    STA SQ1_LO,Y                ; 875D
    JSR ApuWriteDelay           ; 8760
    LDA $0E67,X                 ; 8763
    ORA #$08                    ; 8766
    STA SQ1_HI,Y                ; 8768
    JMP ApuWriteDelay           ; 876B
    .byte $AD,$7C,$0E,$F0,$11,$EE,$82,$0E,$AD,$82,$0E,$CD,$7C,$0E,$D0,$06
    .byte $A9,$00,$8D,$82,$0E,$60,$AD,$12,$0E,$CD,$7B,$0E,$F0,$03,$20,$22
    .byte $87
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel that has a sound
    LDX #$00                    ; 878F
    LDY #$00                    ; 8791
B1D5_8793:
    STX $0E6A                   ; 8793
    STY $0E6F                   ; 8796
    LDA $0E19,X                 ; 8799
    BEQ B1D5_87A1               ; 879C
    JSR UpdateSoundChannel      ; 879E
B1D5_87A1:
    INX                         ; 87A1
    CPX #$06                    ; 87A2
    BEQ B1D5_87AD               ; 87A4
    LDA B1D5_93F3,X             ; 87A6
    TAY                         ; 87A9
    JMP B1D5_8793               ; 87AA
B1D5_87AD:
    RTS                         ; 87AD
UpdateSoundChannel:
; count down the channel's note timer and read its next commands, or run its envelope
    JSR SelectSoundStubY        ; 87AE
    LDA $0E7B                   ; 87B1
    BEQ B1D5_87BD               ; 87B4
    LDA $0E19,X                 ; 87B6
    CMP #$27                    ; 87B9
    BNE B1D5_87AD               ; 87BB
B1D5_87BD:
    DEC $0E13,X                 ; 87BD
    BNE B1D5_87D4               ; 87C0
    LDY #$00                    ; 87C2
    LDA $0E37,X                 ; 87C4
    STA $92                     ; 87C7
    LDA $0E3D,X                 ; 87C9
    STA $93                     ; 87CC
    LDA $0E25,X                 ; 87CE
    JMP RunSoundStream          ; 87D1
B1D5_87D4:
    CPX #$02                    ; 87D4
    BEQ B1D5_8849               ; 87D6
    BCS B1D5_87AD               ; 87D8
    LDA $0E25,X                 ; 87DA
    AND #$41                    ; 87DD
    BNE B1D5_87AD               ; 87DF
    LDA $0ECD,X                 ; 87E1
    BMI B1D5_880A               ; 87E4
    LDA $0E1F,X                 ; 87E6
    STA $94                     ; 87E9
    LDA $0ECD,X                 ; 87EB
    AND #$10                    ; 87EE
    BEQ B1D5_87F7               ; 87F0
    LDA $94                     ; 87F2
    ASL A                       ; 87F4
    STA $94                     ; 87F5
B1D5_87F7:
    LDA $0E13,X                 ; 87F7
B1D5_87FA:
    SEC                         ; 87FA
    SBC $94                     ; 87FB
    BEQ B1D5_8839               ; 87FD
    BCS B1D5_87FA               ; 87FF
B1D5_8801:
    LDA $0E25,X                 ; 8801
    AND #$06                    ; 8804
    CMP #$06                    ; 8806
    BEQ B1D5_8819               ; 8808
B1D5_880A:
    LDA $0E84,X                 ; 880A
    AND #$10                    ; 880D
    BEQ B1D5_8819               ; 880F
    DEC $0EBF,X                 ; 8811
    BNE B1D5_8819               ; 8814
    INC $0EBF,X                 ; 8816
B1D5_8819:
    DEC $0EAB,X                 ; 8819
    BNE B1D5_8838               ; 881C
    INC $0EAB,X                 ; 881E
    JSR CheckNoteRelease        ; 8821
    LDA $0E25,X                 ; 8824
    AND #$06                    ; 8827
    TAY                         ; 8829
    LDA B1D5_93F9,Y             ; 882A
    STA $94                     ; 882D
    INY                         ; 882F
    LDA B1D5_93F9,Y             ; 8830
    STA $95                     ; 8833
    JMP ($0094)                 ; 8835
B1D5_8838:
    RTS                         ; 8838
B1D5_8839:
    LDA $0EA3,X                 ; 8839
    STA $9E                     ; 883C
    LDA $0EA6,X                 ; 883E
    STA $9F                     ; 8841
    JSR StorePeriodHistory      ; 8843
    JMP B1D5_8801               ; 8846
B1D5_8849:
    INC $0E76                   ; 8849
    LDA $0E76                   ; 884C
    AND #$40                    ; 884F
    BNE B1D5_8874               ; 8851
    LDA $0E76                   ; 8853
    AND #$0F                    ; 8856
    BNE B1D5_8874               ; 8858
    LDA $0E73,X                 ; 885A
    BEQ B1D5_8874               ; 885D
    CMP #$80                    ; 885F
    BCS B1D5_8874               ; 8861
    LDA $0E9B                   ; 8863
    SEC                         ; 8866
    SBC #$40                    ; 8867
    BCC B1D5_8874               ; 8869
    STA $0E9B                   ; 886B
    STA TRI_LINEAR              ; 886E
    JSR ApuWriteDelay           ; 8871
B1D5_8874:
    RTS                         ; 8874
StepVolumeEnvelope:
; envelope table entry for the channel: duration in the high nibble, volume in the low, $FE loops; volume | duty to the channel's volume register
    LDA $0EA9,X                 ; 8875
    ASL A                       ; 8878
    TAY                         ; 8879
    LDA B1D5_9471,Y             ; 887A
    STA $94                     ; 887D
    INY                         ; 887F
    LDA B1D5_9471,Y             ; 8880
    STA $95                     ; 8883
B1D5_8885:
    LDA $0EAD,X                 ; 8885
    TAY                         ; 8888
    LDA ($94),Y                 ; 8889
    CMP #$FB                    ; 888B
    BCS B1D5_88EA               ; 888D
    CMP #$10                    ; 888F
    BCC B1D5_889A               ; 8891
    LSR A                       ; 8893
    LSR A                       ; 8894
    LSR A                       ; 8895
    LSR A                       ; 8896
    STA $0EAB,X                 ; 8897
B1D5_889A:
    INC $0EAD,X                 ; 889A
    LDA ($94),Y                 ; 889D
    AND #$0F                    ; 889F
    BEQ SetChannelVolume        ; 88A1
    SEC                         ; 88A3
    SBC $0ED1,X                 ; 88A4
    BCC B1D5_88AD               ; 88A7
    BEQ B1D5_88AD               ; 88A9
    BNE SetChannelVolume        ; 88AB
B1D5_88AD:
    LDA #$01                    ; 88AD
SetChannelVolume:
; sound driver: A stored as the channel volume, then falls into RefreshChannelVolume (same code as SetChannelVolume in other games)
    STA $0E6D,X                 ; 88AF
RefreshChannelVolume:
; sound driver: channel volume less its fade, ORed with the duty, to the channel's volume register unless the channel is taken over (same code as RefreshChannelVolume in other games)
    ORA $0E6D,X                 ; 88B2
    BEQ B1D5_88BF               ; 88B5
    SEC                         ; 88B7
    SBC $0E7F,X                 ; 88B8
    BCC B1D5_88DC               ; 88BB
    BEQ B1D5_88DC               ; 88BD
B1D5_88BF:
    STA $94                     ; 88BF
    LDA $0E84,X                 ; 88C1
    AND #$20                    ; 88C4
    BNE B1D5_88E0               ; 88C6
    LDA $94                     ; 88C8
    ORA $0E79,X                 ; 88CA
B1D5_88CD:
    JSR GetChannelRegOffset     ; 88CD
    BCS B1D5_88D8               ; 88D0
    STA SQ1_VOL,X               ; 88D2
    JSR ApuWriteDelay           ; 88D5
B1D5_88D8:
    LDX $0E6A                   ; 88D8
    RTS                         ; 88DB
B1D5_88DC:
    LDA #$01                    ; 88DC
    BNE B1D5_88BF               ; 88DE
B1D5_88E0:
    LDA $0ECB,X                 ; 88E0
    AND #$F0                    ; 88E3
    ORA $94                     ; 88E5
    JMP B1D5_88CD               ; 88E7
B1D5_88EA:
    CMP #$FE                    ; 88EA
    BEQ B1D5_88FC               ; 88EC
    BCS B1D5_896F               ; 88EE
    INC $0EAD,X                 ; 88F0
    LDA $0EAD,X                 ; 88F3
    STA $0EB1,X                 ; 88F6
    JMP B1D5_8885               ; 88F9
B1D5_88FC:
    INY                         ; 88FC
    INC $0EAF,X                 ; 88FD
    LDA ($94),Y                 ; 8900
    CMP $0EAF,X                 ; 8902
    BNE B1D5_8918               ; 8905
    LDA #$00                    ; 8907
    STA $0EAF,X                 ; 8909
    STA $0EB1,X                 ; 890C
    INC $0EAD,X                 ; 890F
    INC $0EAD,X                 ; 8912
    JMP B1D5_8885               ; 8915
B1D5_8918:
    LDA $0EB1,X                 ; 8918
    STA $0EAD,X                 ; 891B
    JMP B1D5_8885               ; 891E
B1D5_8921:
; data region $3AA921-$3AA934 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $DE,$AD,$0E,$30,$49,$DE,$6D,$0E,$30,$06,$BD,$6D,$0E,$4C,$AF,$88
    .byte $FE,$6D,$0E,$60
B1D5_8935:
    .byte $BD,$25,$0E,$29,$02,$D0,$4A
CheckNoteRelease:
; sound driver: when the note time left drops below the release point, sets the release bits of the channel flags (same code as CheckNoteRelease in other games)
    LDA $0E25,X                 ; 893C
    AND #$06                    ; 893F
    CMP #$06                    ; 8941
    BEQ B1D5_8979               ; 8943
    LDA $0E13,X                 ; 8945
    CMP $0EB3,X                 ; 8948
    BCS B1D5_8979               ; 894B
    LDA $0E25,X                 ; 894D
    ORA #$06                    ; 8950
    STA $0E25,X                 ; 8952
    LDA $0ECB,X                 ; 8955
    AND #$0C                    ; 8958
    BNE B1D5_897A               ; 895A
    JMP SetAltDutyFlagFromBit1  ; 895C
SetAltDutyFlagFromBit1:
; sound driver: sets bit 5 of the channel flags when bit 1 of the channel's envelope byte is set (same code as SetAltDutyFlagFromBit1 in other games)
    LDA $0ECB,X                 ; 895F
    AND #$02                    ; 8962
    BEQ B1D5_896E               ; 8964
    LDA $0E84,X                 ; 8966
    ORA #$20                    ; 8969
    STA $0E84,X                 ; 896B
B1D5_896E:
    RTS                         ; 896E
B1D5_896F:
    LDA $0E25,X                 ; 896F
    ORA #$04                    ; 8972
    AND #$FD                    ; 8974
    STA $0E25,X                 ; 8976
B1D5_8979:
    RTS                         ; 8979
B1D5_897A:
    LSR A                       ; 897A
    LSR A                       ; 897B
    STA $94                     ; 897C
    JSR SetAltDutyFlagFromBit1  ; 897E
    LDA $94                     ; 8981
    JMP SetChannelVolume        ; 8983
B1D5_8986:
    .byte $BD,$CD,$0E,$30,$2A,$84,$94,$BD,$CD,$0E,$29,$0F,$85,$96,$BD,$CF
    .byte $0E,$38,$E9,$01,$29,$03,$38,$E5,$96,$29,$03,$E0,$01,$D0,$02,$09
    .byte $04,$A8,$B9,$D3,$0E,$85,$9E,$B9,$DB,$0E,$85,$9F,$20
; data region $3AA9B3-$3AA9E5 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $31,$8E,$BD,$CB,$0E,$29,$0C,$D0,$BD,$BD,$A9,$0E,$30,$25,$BD,$AD
    .byte $0E,$30,$20,$DE,$B9,$0E,$F0,$03,$4C,$75,$88,$FE,$D1,$0E,$BD,$D1
    .byte $0E,$C9,$10,$90,$05,$A9,$0F,$9D,$D1,$0E,$BD,$B7,$0E,$9D,$B9,$0E
    .byte $4C,$75,$88,$DE,$B9,$0E,$D0,$8E,$BD,$B7,$0E,$9D,$B9,$0E,$DE,$6D
    .byte $0E,$30,$09,$A9,$01,$DD,$6D,$0E,$F0,$02,$B0,$06,$BD,$6D,$0E,$4C
; data region $3AAA03-$3AAA08 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $B2,$88,$FE,$6D,$0E,$60
UpdatePitchEnvelope:
; sound driver: next step of the channel's pitch envelope, scaled (ScalePitchStep), added to or subtracted from the period (same code as UpdatePitchEnvelope in other games)
    LDA $0EC3,X                 ; 8A09
    ASL A                       ; 8A0C
    TAY                         ; 8A0D
    LDA B1D5_9471,Y             ; 8A0E
    STA $94                     ; 8A11
    INY                         ; 8A13
    LDA B1D5_9471,Y             ; 8A14
    STA $95                     ; 8A17
    LDA $0EC5,X                 ; 8A19
    TAY                         ; 8A1C
    LDA ($94),Y                 ; 8A1D
    CMP #$FB                    ; 8A1F
    BCS B1D5_8A95               ; 8A21
    CMP #$10                    ; 8A23
    BCC B1D5_8A2E               ; 8A25
    LSR A                       ; 8A27
    LSR A                       ; 8A28
    LSR A                       ; 8A29
    LSR A                       ; 8A2A
    STA $0EBF,X                 ; 8A2B
B1D5_8A2E:
    INC $0EC5,X                 ; 8A2E
    LDA ($94),Y                 ; 8A31
    AND #$0F                    ; 8A33
    STA $94                     ; 8A35
    CMP #$08                    ; 8A37
    BCS B1D5_8A42               ; 8A39
    JSR ScalePitchStep          ; 8A3B
    JSR AddPitchStep            ; 8A3E
    RTS                         ; 8A41
B1D5_8A42:
    LDA #$10                    ; 8A42
    SEC                         ; 8A44
    SBC $94                     ; 8A45
    STA $94                     ; 8A47
    JSR ScalePitchStep          ; 8A49
    JSR SubtractPitchStep       ; 8A4C
    RTS                         ; 8A4F
ScalePitchStep:
; sound driver: the step value times the channel's pitch-step scale, by repeated addition (same code as ScalePitchStep in other games)
    LDA $0EC1,X                 ; 8A50
    TAX                         ; 8A53
    LDA $94                     ; 8A54
B1D5_8A56:
    DEX                         ; 8A56
    BEQ B1D5_8A5F               ; 8A57
    CLC                         ; 8A59
    ADC $94                     ; 8A5A
    JMP B1D5_8A56               ; 8A5C
B1D5_8A5F:
    LDX $0E6A                   ; 8A5F
    STA $94                     ; 8A62
    RTS                         ; 8A64
AddPitchStep:
; sound driver: period work bytes = the channel's base period + A (same code as AddPitchStep in other games)
    CLC                         ; 8A65
    ADC $0EA3,X                 ; 8A66
    STA $9E                     ; 8A69
    BCC B1D5_8A75               ; 8A6B
    LDA $0EA6,X                 ; 8A6D
    STA $9F                     ; 8A70
    INC $9F                     ; 8A72
    RTS                         ; 8A74
B1D5_8A75:
    LDA $0EA6,X                 ; 8A75
    STA $9F                     ; 8A78
    RTS                         ; 8A7A
SubtractPitchStep:
; sound driver: period work bytes = the channel's base period minus the step value (same code as SubtractPitchStep in other games)
    LDA $0EA3,X                 ; 8A7B
    SEC                         ; 8A7E
    SBC $94                     ; 8A7F
    BCS B1D5_8A8D               ; 8A81
    STA $9E                     ; 8A83
    LDA $0EA6,X                 ; 8A85
    STA $9F                     ; 8A88
    DEC $9F                     ; 8A8A
    RTS                         ; 8A8C
B1D5_8A8D:
    STA $9E                     ; 8A8D
    LDA $0EA6,X                 ; 8A8F
    STA $9F                     ; 8A92
    RTS                         ; 8A94
B1D5_8A95:
    CMP #$FE                    ; 8A95
    BEQ B1D5_8AA7               ; 8A97
    BCS B1D5_8ACC               ; 8A99
    INC $0EC5,X                 ; 8A9B
    LDA $0EC5,X                 ; 8A9E
    STA $0EC7,X                 ; 8AA1
    JMP UpdatePitchEnvelope     ; 8AA4
B1D5_8AA7:
    INY                         ; 8AA7
    INC $0EC9,X                 ; 8AA8
    LDA ($94),Y                 ; 8AAB
    CMP $0EC9,X                 ; 8AAD
    BNE B1D5_8AC3               ; 8AB0
    LDA #$00                    ; 8AB2
    STA $0EC9,X                 ; 8AB4
    STA $0EC7,X                 ; 8AB7
    INC $0EC5,X                 ; 8ABA
    INC $0EC5,X                 ; 8ABD
    JMP UpdatePitchEnvelope     ; 8AC0
B1D5_8AC3:
    LDA $0EC7,X                 ; 8AC3
    STA $0EC5,X                 ; 8AC6
    JMP UpdatePitchEnvelope     ; 8AC9
B1D5_8ACC:
    LDA #$FF                    ; 8ACC
    STA $0EBF,X                 ; 8ACE
    RTS                         ; 8AD1
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0 for the data at ($F0),Y (same code as RunSoundStream in the menu and other games); Smart Monkey bank 0EC $84A6
    LSR A                       ; 8AD2
    BCC ParseCommandsFormat0    ; 8AD3
    JMP ParseCommandsFormat1    ; 8AD5
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a table, other bytes are notes (same code as ParseCommandsFormat0 in other games)
    LDA $0E6A                   ; 8AD8
    CMP #$03                    ; 8ADB
    BEQ B1D5_8B05               ; 8ADD
    LDA ($92),Y                 ; 8ADF
    AND #$F0                    ; 8AE1
    CMP #$C0                    ; 8AE3
    BCS B1D5_8AEA               ; 8AE5
    JMP StartNote               ; 8AE7
B1D5_8AEA:
    AND #$30                    ; 8AEA
    LSR A                       ; 8AEC
    LSR A                       ; 8AED
    LSR A                       ; 8AEE
    TAX                         ; 8AEF
    LDA B1D5_940D,X             ; 8AF0
    STA $94                     ; 8AF3
    INX                         ; 8AF5
    LDA B1D5_940D,X             ; 8AF6
    STA $95                     ; 8AF9
    LDX $0E6A                   ; 8AFB
    LDA ($92),Y                 ; 8AFE
    AND #$0F                    ; 8B00
    JMP ($0094)                 ; 8B02
B1D5_8B05:
    LDA ($92),Y                 ; 8B05
    AND #$F0                    ; 8B07
    CMP #$F0                    ; 8B09
    BNE B1D5_8B1B               ; 8B0B
    LDA ($92),Y                 ; 8B0D
    AND #$0F                    ; 8B0F
    CMP #$0B                    ; 8B11
    BCS B1D5_8B18               ; 8B13
    JMP SetNoteLengthFromCommand; 8B15
B1D5_8B18:
    JMP RunStreamControl        ; 8B18
B1D5_8B1B:
    CMP #$E0                    ; 8B1B
    BEQ B1D5_8B61               ; 8B1D
    CMP #$D0                    ; 8B1F
    BEQ B1D5_8B26               ; 8B21
    JMP SetNoteLengthFromCommand; 8B23
B1D5_8B26:
    LDA ($92),Y                 ; 8B26
    AND #$0F                    ; 8B28
    STA $0E1F,X                 ; 8B2A
    LDA $0E25,X                 ; 8B2D
    AND #$7F                    ; 8B30
    STA $0E25,X                 ; 8B32
    INY                         ; 8B35
    JMP B1D5_8B05               ; 8B36
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA ($92),Y                 ; 8B39
    LSR A                       ; 8B3B
    LSR A                       ; 8B3C
    LSR A                       ; 8B3D
    LSR A                       ; 8B3E
    CMP #$0F                    ; 8B3F
    BNE B1D5_8B49               ; 8B41
    LDA #$0F                    ; 8B43
    STA SND_CHN                 ; 8B45
    RTS                         ; 8B48
B1D5_8B49:
    CMP #$0C                    ; 8B49
    BNE B1D5_8B4E               ; 8B4B
    RTS                         ; 8B4D
B1D5_8B4E:
    TAX                         ; 8B4E
    LDA $0E28                   ; 8B4F
    BMI B1D5_8B8C               ; 8B52
    LDA B1D5_93E7,X             ; 8B54
    LDX $0E6A                   ; 8B57
; data region $3AAB5A-$3AAB60 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $C9,$37,$B0,$35,$4C,$26,$93
B1D5_8B61:
    LDA $0E25,X                 ; 8B61
    ORA #$80                    ; 8B64
    STA $0E25,X                 ; 8B66
    LDA ($92),Y                 ; 8B69
    AND #$0F                    ; 8B6B
    CMP #$04                    ; 8B6D
    BNE B1D5_8B7A               ; 8B6F
    LDA #$03                    ; 8B71
    STA $0E96                   ; 8B73
B1D5_8B76:
    INY                         ; 8B76
    JMP B1D5_8B05               ; 8B77
B1D5_8B7A:
    CMP #$03                    ; 8B7A
    BNE B1D5_8B83               ; 8B7C
    LDA #$0F                    ; 8B7E
    STA $0E96                   ; 8B80
B1D5_8B83:
    BNE B1D5_8B76               ; 8B83
    LDA #$1B                    ; 8B85
    STA $0E96                   ; 8B87
    BNE B1D5_8B76               ; 8B8A
B1D5_8B8C:
    TXA                         ; 8B8C
    CLC                         ; 8B8D
    ADC $0E96                   ; 8B8E
    BNE B1D5_8B9C               ; 8B91
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8B93
    SBC #$35                    ; 8B94
    STA $0E70                   ; 8B96
    LDA $0E70                   ; 8B99
B1D5_8B9C:
    ASL A                       ; 8B9C
    ASL A                       ; 8B9D
    TAX                         ; 8B9E
    LDA #$0F                    ; 8B9F
    STA SND_CHN                 ; 8BA1
    LDA B1D5_963B,X             ; 8BA4
    STA DMC_FREQ                ; 8BA7
    LDA B1D5_963C,X             ; 8BAA
    STA DMC_RAW                 ; 8BAD
    LDA B1D5_963D,X             ; 8BB0
    STA DMC_START               ; 8BB3
    LDA B1D5_963E,X             ; 8BB6
    STA DMC_LEN                 ; 8BB9
    LDA #$1F                    ; 8BBC
    STA SND_CHN                 ; 8BBE
    LDX #$03                    ; 8BC1
    RTS                         ; 8BC3
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA notes, $FB-$FF flow commands, high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games)
    LDA ($92),Y                 ; 8BC4
    CMP #$E6                    ; 8BC6
    BCS B1D5_8BCD               ; 8BC8
    JMP B1D5_8BE2               ; 8BCA
B1D5_8BCD:
    CMP #$F0                    ; 8BCD
    BCC B1D5_8BDE               ; 8BCF
    AND #$0F                    ; 8BD1
    CMP #$0B                    ; 8BD3
    BCC B1D5_8BDA               ; 8BD5
    JMP RunStreamControl        ; 8BD7
B1D5_8BDA:
    LDA ($92),Y                 ; 8BDA
    BNE B1D5_8BE2               ; 8BDC
B1D5_8BDE:
    CPX #$05                    ; 8BDE
    BEQ B1D5_8BE2               ; 8BE0
B1D5_8BE2:
    AND #$F0                    ; 8BE2
    CMP #$00                    ; 8BE4
    BNE B1D5_8C5B               ; 8BE6
    LDA ($92),Y                 ; 8BE8
    AND #$0F                    ; 8BEA
    BNE B1D5_8BF1               ; 8BEC
    JMP B1D5_8C5B               ; 8BEE
B1D5_8BF1:
    STA $0E1F,X                 ; 8BF1
    LDA $0E25,X                 ; 8BF4
    AND #$F9                    ; 8BF7
    STA $0E25,X                 ; 8BF9
    INY                         ; 8BFC
    LDA ($92),Y                 ; 8BFD
    CPX #$02                    ; 8BFF
    BEQ B1D5_8C49               ; 8C01
    CPX #$05                    ; 8C03
    BNE B1D5_8C0F               ; 8C05
    LDA #$30                    ; 8C07
    STA $0E79,X                 ; 8C09
    JMP B1D5_8C53               ; 8C0C
B1D5_8C0F:
    STA $0E79,X                 ; 8C0F
    INY                         ; 8C12
    LDA ($92),Y                 ; 8C13
    CMP #$88                    ; 8C15
    BEQ B1D5_8C3C               ; 8C17
    LDA $0E25,X                 ; 8C19
    ORA #$80                    ; 8C1C
    STA $0E25,X                 ; 8C1E
    LDA ($92),Y                 ; 8C21
B1D5_8C23:
    CPX #$04                    ; 8C23
    BNE B1D5_8C2A               ; 8C25
    STA $0E8C                   ; 8C27
B1D5_8C2A:
    JSR GetChannelRegOffset     ; 8C2A
    BCS B1D5_8C35               ; 8C2D
    STA SQ1_SWEEP,X             ; 8C2F
    JSR ApuWriteDelay           ; 8C32
B1D5_8C35:
    LDX $0E6A                   ; 8C35
    INY                         ; 8C38
B1D5_8C39:
    JMP ParseCommandsFormat1    ; 8C39
B1D5_8C3C:
    LDA $0E25,X                 ; 8C3C
    AND #$7F                    ; 8C3F
    STA $0E25,X                 ; 8C41
    LDA #$7F                    ; 8C44
    JMP B1D5_8C23               ; 8C46
B1D5_8C49:
    STA TRI_LINEAR              ; 8C49
    JSR ApuWriteDelay           ; 8C4C
    INY                         ; 8C4F
    JMP ParseCommandsFormat1    ; 8C50
B1D5_8C53:
    CMP #$00                    ; 8C53
    BNE B1D5_8C39               ; 8C55
    INY                         ; 8C57
    JMP ParseCommandsFormat1    ; 8C58
B1D5_8C5B:
    CPX #$05                    ; 8C5B
    BNE B1D5_8C66               ; 8C5D
    LDA ($92),Y                 ; 8C5F
    CMP #$10                    ; 8C61
    BNE B1D5_8C66               ; 8C63
    INY                         ; 8C65
B1D5_8C66:
    LDA $0E1F,X                 ; 8C66
    STA $0E13,X                 ; 8C69
    LDA ($92),Y                 ; 8C6C
    CPX #$02                    ; 8C6E
    BEQ B1D5_8C95               ; 8C70
    LSR A                       ; 8C72
    LSR A                       ; 8C73
    LSR A                       ; 8C74
    LSR A                       ; 8C75
    STA $0E73,X                 ; 8C76
    CPX #$05                    ; 8C79
    BEQ B1D5_8C87               ; 8C7B
    LDA $0E79,X                 ; 8C7D
    AND #$10                    ; 8C80
    BEQ B1D5_8CB1               ; 8C82
    LDA $0E73,X                 ; 8C84
B1D5_8C87:
    ORA $0E79,X                 ; 8C87
B1D5_8C8A:
    JSR GetChannelRegOffset     ; 8C8A
    BCS B1D5_8C95               ; 8C8D
    STA SQ1_VOL,X               ; 8C8F
    JSR ApuWriteDelay           ; 8C92
B1D5_8C95:
    LDX $0E6A                   ; 8C95
    LDA ($92),Y                 ; 8C98
    AND #$0F                    ; 8C9A
    CPX #$05                    ; 8C9C
    BEQ B1D5_8CA9               ; 8C9E
    STA $9F                     ; 8CA0
    LDA ($92),Y                 ; 8CA2
    BEQ B1D5_8CA9               ; 8CA4
    INY                         ; 8CA6
    LDA ($92),Y                 ; 8CA7
B1D5_8CA9:
    STA $9E                     ; 8CA9
    JSR WriteChannelPeriod      ; 8CAB
    JMP SetTrackPointerAfterY   ; 8CAE
B1D5_8CB1:
    LDA $0E79,X                 ; 8CB1
    JMP B1D5_8C8A               ; 8CB4
StartTriangleNote:
; sound driver: triangle linear counter from the channel setting and the command's low nibble (same code as StartTriangleNote in other games)
    LDA ($92),Y                 ; 8CB7
    AND #$0F                    ; 8CB9
    TAX                         ; 8CBB
    INX                         ; 8CBC
    LDA #$00                    ; 8CBD
    STA $0E76                   ; 8CBF
    LDA $0E75                   ; 8CC2
    STA $94                     ; 8CC5
    BEQ B1D5_8CE0               ; 8CC7
    CMP #$80                    ; 8CC9
    BCS B1D5_8CF7               ; 8CCB
    INC $94                     ; 8CCD
    LDA $94                     ; 8CCF
B1D5_8CD1:
    DEX                         ; 8CD1
    BEQ B1D5_8CDC               ; 8CD2
    CLC                         ; 8CD4
    ADC $94                     ; 8CD5
    BCS B1D5_8CE0               ; 8CD7
    JMP B1D5_8CD1               ; 8CD9
B1D5_8CDC:
    CMP #$80                    ; 8CDC
    BCC B1D5_8CE2               ; 8CDE
B1D5_8CE0:
    LDA #$90                    ; 8CE0
B1D5_8CE2:
    STA TRI_LINEAR              ; 8CE2
    JSR ApuWriteDelay           ; 8CE5
    STA $0E9B                   ; 8CE8
    LDX $0E6A                   ; 8CEB
    LDA $0E84,X                 ; 8CEE
    BPL B1D5_8CF4               ; 8CF1
    RTS                         ; 8CF3
B1D5_8CF4:
    JMP SetNotePeriod           ; 8CF4
B1D5_8CF7:
    SEC                         ; 8CF7
    SBC #$80                    ; 8CF8
    JMP B1D5_8CE2               ; 8CFA
B1D5_8CFD:
    LDA #$01                    ; 8CFD
    STA $0EAB,X                 ; 8CFF
    LDA $0E73,X                 ; 8D02
    JSR SetChannelVolume        ; 8D05
    LDA $0EA9,X                 ; 8D08
    AND #$0F                    ; 8D0B
    STA $0EAD,X                 ; 8D0D
    LDA $0E25,X                 ; 8D10
    AND #$BB                    ; 8D13
    ORA #$02                    ; 8D15
    STA $0E25,X                 ; 8D17
    LDA $0E84,X                 ; 8D1A
    AND #$DF                    ; 8D1D
    STA $0E84,X                 ; 8D1F
    JMP SetNotePeriod           ; 8D22
SetAltDutyFlagFromBit0:
; sound driver: bit 5 of the channel flags = bit 0 of the channel's envelope byte (same code as SetAltDutyFlagFromBit0 in other games)
    LDA $0E84,X                 ; 8D25
    AND #$DF                    ; 8D28
    STA $0E84,X                 ; 8D2A
    LDA $0ECB,X                 ; 8D2D
    LSR A                       ; 8D30
    BCC B1D5_8D3B               ; 8D31
    LDA $0E84,X                 ; 8D33
    ORA #$20                    ; 8D36
    STA $0E84,X                 ; 8D38
B1D5_8D3B:
    RTS                         ; 8D3B
B1D5_8D3C:
    AND #$7F                    ; 8D3C
    STA $96                     ; 8D3E
    TXA                         ; 8D40
    SEC                         ; 8D41
    SBC $96                     ; 8D42
    BCS B1D5_8DAE               ; 8D44
    SEC                         ; 8D46
    SBC #$E8                    ; 8D47
    TAX                         ; 8D49
    LDA B1D5_9415,X             ; 8D4A
    STA $9E                     ; 8D4D
    INX                         ; 8D4F
    LDA B1D5_9415,X             ; 8D50
    STA $9F                     ; 8D53
    JMP B1D5_8DBA               ; 8D55
StartNote:
; sound driver: note command: length, envelope restart, period from the note table, WriteChannelPeriod (same code as StartNote in other games)
    JSR SetNoteLengthFromCommand; 8D58
    CPX #$02                    ; 8D5B
    BNE B1D5_8D62               ; 8D5D
    JMP StartTriangleNote       ; 8D5F
B1D5_8D62:
    JSR SetAltDutyFlagFromBit0  ; 8D62
    LDA $0EA9,X                 ; 8D65
    BMI B1D5_8CFD               ; 8D68
    LDA #$00                    ; 8D6A
    STA $0ED1,X                 ; 8D6C
    STA $0EAD,X                 ; 8D6F
    STA $0EB1,X                 ; 8D72
    STA $0EAF,X                 ; 8D75
    STA $0EAB,X                 ; 8D78
    INC $0EAB,X                 ; 8D7B
    STY $96                     ; 8D7E
    JSR StepVolumeEnvelope      ; 8D80
    LDY $96                     ; 8D83
    LDA $0E25,X                 ; 8D85
    AND #$B9                    ; 8D88
    STA $0E25,X                 ; 8D8A
    LDA $0E84,X                 ; 8D8D
    AND #$DF                    ; 8D90
    STA $0E84,X                 ; 8D92
SetNotePeriod:
; sound driver: period from the note table (high nibble of the command, transposed, octave shift) to the channel and the APU (same code as SetNotePeriod in other games)
    LDA ($92),Y                 ; 8D95
    AND #$F0                    ; 8D97
    LSR A                       ; 8D99
    LSR A                       ; 8D9A
    LSR A                       ; 8D9B
    TAX                         ; 8D9C
    TYA                         ; 8D9D
    PHA                         ; 8D9E
    LDY $0E6A                   ; 8D9F
    LDA $0EA0,Y                 ; 8DA2
    BEQ B1D5_8DAF               ; 8DA5
    BMI B1D5_8D3C               ; 8DA7
    TXA                         ; 8DA9
    CLC                         ; 8DAA
    ADC $0EA0,Y                 ; 8DAB
B1D5_8DAE:
    TAX                         ; 8DAE
B1D5_8DAF:
    LDA B1D5_942D,X             ; 8DAF
    STA $9E                     ; 8DB2
    INX                         ; 8DB4
    LDA B1D5_942D,X             ; 8DB5
    STA $9F                     ; 8DB8
B1D5_8DBA:
    PLA                         ; 8DBA
    TAY                         ; 8DBB
    LDX $0E6A                   ; 8DBC
    LDA $0E9D,X                 ; 8DBF
    TAX                         ; 8DC2
B1D5_8DC3:
    CPX #$05                    ; 8DC3
    BEQ B1D5_8DCE               ; 8DC5
    LSR $9F                     ; 8DC7
    ROR $9E                     ; 8DC9
    INX                         ; 8DCB
    BNE B1D5_8DC3               ; 8DCC
B1D5_8DCE:
    LDX $0E6A                   ; 8DCE
    LDA $9E                     ; 8DD1
    STA $0EA3,X                 ; 8DD3
    LDA $9F                     ; 8DD6
    STA $0EA6,X                 ; 8DD8
    CPX #$02                    ; 8DDB
    BEQ B1D5_8DFA               ; 8DDD
    LDA $0ECD,X                 ; 8DDF
    BMI B1D5_8DE7               ; 8DE2
    JSR StorePeriodHistory      ; 8DE4
B1D5_8DE7:
    LDA $0E84,X                 ; 8DE7
    AND #$10                    ; 8DEA
    BEQ B1D5_8DFA               ; 8DEC
    LDA $0EBD,X                 ; 8DEE
    BNE B1D5_8DFA               ; 8DF1
    TYA                         ; 8DF3
    PHA                         ; 8DF4
    JSR UpdatePitchEnvelope     ; 8DF5
    PLA                         ; 8DF8
    TAY                         ; 8DF9
B1D5_8DFA:
    JSR WriteChannelPeriod      ; 8DFA
    JMP SetTrackPointerAfterY   ; 8DFD
WriteChannelPeriod:
; sound driver: the channel's period to its APU timer registers, the high byte only when it changed (same code as WriteChannelPeriod in other games)
    CPX #$05                    ; 8E00
    BEQ B1D5_8E31               ; 8E02
    JSR ApplyPeriodOffset       ; 8E04
    CPX #$02                    ; 8E07
    BEQ B1D5_8E31               ; 8E09
    LDA $0E84,X                 ; 8E0B
    AND #$10                    ; 8E0E
    BEQ B1D5_8E1A               ; 8E10
    LDA $0EBF,X                 ; 8E12
    CMP #$FF                    ; 8E15
    BNE B1D5_8E1A               ; 8E17
    RTS                         ; 8E19
B1D5_8E1A:
    LDA $9F                     ; 8E1A
    CMP $0E67,X                 ; 8E1C
    BNE B1D5_8E33               ; 8E1F
    LDA $0E25,X                 ; 8E21
    AND #$81                    ; 8E24
    CMP #$81                    ; 8E26
    BEQ B1D5_8E31               ; 8E28
    LDA $0E79,X                 ; 8E2A
    AND #$10                    ; 8E2D
    BNE B1D5_8E43               ; 8E2F
B1D5_8E31:
    LDA $9F                     ; 8E31
B1D5_8E33:
    STA $0E67,X                 ; 8E33
    ORA #$08                    ; 8E36
    JSR GetChannelRegOffset     ; 8E38
    BCS B1D5_8E43               ; 8E3B
    STA SQ1_HI,X                ; 8E3D
    JSR ApuWriteDelay           ; 8E40
B1D5_8E43:
    LDA $9E                     ; 8E43
    LDX $0E6A                   ; 8E45
    CPX #$02                    ; 8E48
    BCS B1D5_8E4F               ; 8E4A
    STA $0EBB,X                 ; 8E4C
B1D5_8E4F:
    JSR GetChannelRegOffset     ; 8E4F
    BCS B1D5_8E5A               ; 8E52
    STA SQ1_LO,X                ; 8E54
    JSR ApuWriteDelay           ; 8E57
B1D5_8E5A:
    LDX $0E6A                   ; 8E5A
    RTS                         ; 8E5D
StorePeriodHistory:
; sound driver: the period into the channel's 4-entry history ring (same code as StorePeriodHistory in other games)
    STY $94                     ; 8E5E
    LDA $0ECF,X                 ; 8E60
    CPX #$01                    ; 8E63
    BNE B1D5_8E69               ; 8E65
    ORA #$04                    ; 8E67
B1D5_8E69:
    TAY                         ; 8E69
    LDA $9F                     ; 8E6A
    STA $0EDB,Y                 ; 8E6C
    LDA $9E                     ; 8E6F
    STA $0ED3,Y                 ; 8E71
    LDA $0ECD,X                 ; 8E74
    AND #$40                    ; 8E77
    BEQ B1D5_8E96               ; 8E79
    LDA $0ECD,X                 ; 8E7B
    AND #$BF                    ; 8E7E
    STA $0ECD,X                 ; 8E80
    LDA #$03                    ; 8E83
    STA $96                     ; 8E85
B1D5_8E87:
    INY                         ; 8E87
    LDA $9F                     ; 8E88
    STA $0EDB,Y                 ; 8E8A
    LDA $9E                     ; 8E8D
    STA $0ED3,Y                 ; 8E8F
    DEC $96                     ; 8E92
    BNE B1D5_8E87               ; 8E94
B1D5_8E96:
    LDY $94                     ; 8E96
    INC $0ECF,X                 ; 8E98
    LDA $0ECF,X                 ; 8E9B
    AND #$03                    ; 8E9E
    STA $0ECF,X                 ; 8EA0
    RTS                         ; 8EA3
ApplyPeriodOffset:
; sound driver: adds the channel's signed pitch offset to the period (same code as ApplyPeriodOffset in other games)
    LDA $0E98,X                 ; 8EA4
    STA $94                     ; 8EA7
    BEQ B1D5_8EBC               ; 8EA9
    BPL B1D5_8EBD               ; 8EAB
    AND #$7F                    ; 8EAD
    STA $94                     ; 8EAF
    LDA $9E                     ; 8EB1
    CLC                         ; 8EB3
    ADC $94                     ; 8EB4
    STA $9E                     ; 8EB6
    BCC B1D5_8EBC               ; 8EB8
    INC $9F                     ; 8EBA
B1D5_8EBC:
    RTS                         ; 8EBC
B1D5_8EBD:
    LDA $9E                     ; 8EBD
    SEC                         ; 8EBF
    SBC $94                     ; 8EC0
    STA $9E                     ; 8EC2
    BCS B1D5_8EC8               ; 8EC4
    DEC $9F                     ; 8EC6
B1D5_8EC8:
    RTS                         ; 8EC8
B1D5_8EC9:
    JSR SetTrackPointerAfterY   ; 8EC9
    DEY                         ; 8ECC
    JMP PlayDrumNote            ; 8ECD
SetNoteLengthFromCommand:
; low nibble of the current command byte times the channel's base length -> note timer
    LDA ($92),Y                 ; 8ED0
    AND #$0F                    ; 8ED2
SetNoteLength:
; sound driver: note length = the channel's base length times A, plus the release point for the squares (same code as SetNoteLength in other games)
    STA $94                     ; 8ED4
    BEQ B1D5_8EE5               ; 8ED6
    LDA $0E1F,X                 ; 8ED8
B1D5_8EDB:
    CLC                         ; 8EDB
    ADC $0E1F,X                 ; 8EDC
    DEC $94                     ; 8EDF
    BNE B1D5_8EDB               ; 8EE1
    BEQ B1D5_8EE8               ; 8EE3
B1D5_8EE5:
    LDA $0E1F,X                 ; 8EE5
B1D5_8EE8:
    STA $0E13,X                 ; 8EE8
    CPX #$02                    ; 8EEB
    BCS B1D5_8F0A               ; 8EED
    LDA $0E84,X                 ; 8EEF
    AND #$10                    ; 8EF2
    BEQ B1D5_8F0A               ; 8EF4
    LDA $0EBD,X                 ; 8EF6
    STA $0EBF,X                 ; 8EF9
    INC $0EBF,X                 ; 8EFC
    LDA #$00                    ; 8EFF
    STA $0EC5,X                 ; 8F01
    STA $0EC9,X                 ; 8F04
    STA $0EC7,X                 ; 8F07
B1D5_8F0A:
    CPX #$02                    ; 8F0A
    BEQ B1D5_8F20               ; 8F0C
    CPX #$03                    ; 8F0E
    BEQ B1D5_8EC9               ; 8F10
    LDA $0EB5,X                 ; 8F12
    JSR ScaleNoteLength         ; 8F15
    STA $0EB3,X                 ; 8F18
    LDA #$01                    ; 8F1B
    STA $0EB9,X                 ; 8F1D
B1D5_8F20:
    RTS                         ; 8F20
ScaleNoteLength:
; A & $0F times the note timer, divided by 16
    AND #$0F                    ; 8F21
    STA $94                     ; 8F23
    LDA #$00                    ; 8F25
    STA $96                     ; 8F27
    STA $97                     ; 8F29
B1D5_8F2B:
    DEC $94                     ; 8F2B
    BMI B1D5_8F3D               ; 8F2D
    CLC                         ; 8F2F
    LDA $0E13,X                 ; 8F30
    ADC $96                     ; 8F33
    STA $96                     ; 8F35
    BCC B1D5_8F2B               ; 8F37
    INC $97                     ; 8F39
    BNE B1D5_8F2B               ; 8F3B
B1D5_8F3D:
    ASL A                       ; 8F3D
    ROL $97                     ; 8F3E
    ASL A                       ; 8F40
    ROL $97                     ; 8F41
    ASL A                       ; 8F43
    ROL $97                     ; 8F44
    ASL A                       ; 8F46
    ROL $97                     ; 8F47
    LDA $97                     ; 8F49
    RTS                         ; 8F4B
GetChannelRegOffset:
; X = channel -> APU register offset from a table (0,4,8,C,0,C); always returns with carry clear
    PHA                         ; 8F4C
    CPX #$00                    ; 8F4D
    BEQ B1D5_8F58               ; 8F4F
B1D5_8F51:
    CLC                         ; 8F51
B1D5_8F52:
    LDA B1D5_93F3,X             ; 8F52
    TAX                         ; 8F55
    PLA                         ; 8F56
    RTS                         ; 8F57
B1D5_8F58:
    LDA $0E1D                   ; 8F58
    BEQ B1D5_8F51               ; 8F5B
    SEC                         ; 8F5D
    BNE B1D5_8F52               ; 8F5E
B1D5_8F60:
    JSR SetNoteLength           ; 8F60
    LDA #$00                    ; 8F63
    CPX #$02                    ; 8F65
    BNE B1D5_8F6F               ; 8F67
    JSR SilenceTriangle         ; 8F69
    JMP B1D5_8F7C               ; 8F6C
B1D5_8F6F:
    LDA #$30                    ; 8F6F
    JSR GetChannelRegOffset     ; 8F71
    BCS B1D5_8F7C               ; 8F74
    STA SQ1_VOL,X               ; 8F76
    JSR ApuWriteDelay           ; 8F79
B1D5_8F7C:
    LDX $0E6A                   ; 8F7C
    LDA $0E25,X                 ; 8F7F
    ORA #$40                    ; 8F82
    STA $0E25,X                 ; 8F84
    JMP SetTrackPointerAfterY   ; 8F87
B1D5_8F8A:
    STA $0E1F,X                 ; 8F8A
    INY                         ; 8F8D
    LDA ($92),Y                 ; 8F8E
    CPX #$02                    ; 8F90
    BEQ B1D5_8FE9               ; 8F92
    AND #$F0                    ; 8F94
    STA $0E79,X                 ; 8F96
    LDA ($92),Y                 ; 8F99
    AND #$0F                    ; 8F9B
    STA $0E73,X                 ; 8F9D
    INY                         ; 8FA0
    LDA ($92),Y                 ; 8FA1
    AND #$40                    ; 8FA3
    BNE B1D5_8FAC               ; 8FA5
    LDA ($92),Y                 ; 8FA7
    JMP B1D5_8FB8               ; 8FA9
B1D5_8FAC:
    LDA $0E84,X                 ; 8FAC
    ORA #$80                    ; 8FAF
    STA $0E84,X                 ; 8FB1
    LDA ($92),Y                 ; 8FB4
    AND #$BF                    ; 8FB6
B1D5_8FB8:
    STA $0EA9,X                 ; 8FB8
    BPL B1D5_8FC1               ; 8FBB
    LDA #$00                    ; 8FBD
    BEQ B1D5_8FC4               ; 8FBF
B1D5_8FC1:
    LDA $0E73,X                 ; 8FC1
B1D5_8FC4:
    STA $0E7F,X                 ; 8FC4
    INY                         ; 8FC7
    LDA ($92),Y                 ; 8FC8
    AND #$0F                    ; 8FCA
    STA $0EB5,X                 ; 8FCC
    LDA ($92),Y                 ; 8FCF
    LSR A                       ; 8FD1
    LSR A                       ; 8FD2
    LSR A                       ; 8FD3
    LSR A                       ; 8FD4
    STA $0EB7,X                 ; 8FD5
    LDA $0EB7,X                 ; 8FD8
    BNE B1D5_8FE2               ; 8FDB
    LDA #$01                    ; 8FDD
    STA $0EB7,X                 ; 8FDF
B1D5_8FE2:
    STA $0EB9,X                 ; 8FE2
    INY                         ; 8FE5
    JMP ParseCommandsFormat0    ; 8FE6
B1D5_8FE9:
    STA $0E75                   ; 8FE9
    INY                         ; 8FEC
    JMP ParseCommandsFormat0    ; 8FED
B1D5_8FF0:
    STA $94                     ; 8FF0
    LDA $0E84,X                 ; 8FF2
    AND #$7F                    ; 8FF5
    STA $0E84,X                 ; 8FF7
    LDA $94                     ; 8FFA
    CMP #$06                    ; 8FFC
    BCS B1D5_9007               ; 8FFE
    STA $0E9D,X                 ; 9000
    INY                         ; 9003
    JMP ParseCommandsFormat0    ; 9004
B1D5_9007:
    AND #$0F                    ; 9007
    SEC                         ; 9009
    SBC #$06                    ; 900A
    ASL A                       ; 900C
    TAX                         ; 900D
    LDA B1D5_901F,X             ; 900E
    STA $94                     ; 9011
    INX                         ; 9013
    LDA B1D5_901F,X             ; 9014
    STA $95                     ; 9017
    LDX $0E6A                   ; 9019
    JMP ($0094)                 ; 901C
B1D5_901F:
; data region $3AB01F-$3AB032 (table): jump table of commands $E6-$EF, 10 words, read at $900E with (low nibble - 6) * 2
    .addr B1D5_9033             ; 901F
    .addr B1D5_904A             ; 9021
    .addr B1D5_905C             ; 9023
    .addr B1D5_9060             ; 9025
    .addr B1D5_9092             ; 9027
    .addr B1D5_90A5             ; 9029
    .addr B1D5_90F5             ; 902B
    .addr B1D5_9125             ; 902D
    .addr B1D5_9132             ; 902F
    .addr B1D5_9125             ; 9031
B1D5_9033:
; data region $3AB033-$3AB05F (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $C8,$B1,$92,$9D,$1F,$0E,$BD,$84,$0E,$10,$08,$BD,$1F,$0E,$29,$0F
    .byte $9D,$1F,$0E,$C8,$4C,$D8,$8A
B1D5_904A:
    .byte $C8,$B1,$92,$9D,$A9,$0E,$BD,$84,$0E,$29,$7F,$9D,$84,$0E,$C8,$4C
    .byte $D8,$8A
B1D5_905C:
    .byte $C8,$4C,$C8,$8F
B1D5_9060:
    .byte $C8,$B1,$92,$F0,$15,$29,$0F,$F0,$21,$B1,$92,$9D,$CB,$0E,$BD,$84
    .byte $0E,$09,$20,$9D,$84,$0E,$C8,$4C
; data region $3AB078-$3AB091 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $D8,$8A,$BD,$84,$0E,$29,$DF,$9D,$84,$0E,$A9,$00,$9D,$CB,$0E,$4C
    .byte $76,$90,$B1,$92,$9D,$79,$0E,$4C,$76,$90
B1D5_9092:
    INY                         ; 9092
    LDA ($92),Y                 ; 9093
    BMI B1D5_909F               ; 9095
    ASL A                       ; 9097
B1D5_9098:
    STA $0EA0,X                 ; 9098
    INY                         ; 909B
    JMP ParseCommandsFormat0    ; 909C
B1D5_909F:
    ASL A                       ; 909F
    ORA #$80                    ; 90A0
    JMP B1D5_9098               ; 90A2
B1D5_90A5:
; data region $3AB0A5-$3AB140 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0E,$BD,$84,$0E,$09,$10
    .byte $9D,$84,$0E,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0E,$18,$7D,$1F,$0E,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0E,$9D,$BD,$0E,$B1,$92,$29,$0F,$9D,$C1,$0E
    .byte $C8,$4C,$D8,$8A,$BD,$84,$0E,$29,$EF,$9D,$84,$0E,$C8,$4C,$D8,$8A
B1D5_90F5:
    .byte $C8,$BD,$84,$0E,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0E
    .byte $A9,$00,$9D,$CF,$0E,$C8,$4C,$D8,$8A,$A9,$80,$9D,$CD,$0E,$D0,$F5
B1D5_9125:
    .byte $C8,$B1,$92,$9D,$98,$0E,$BD,$25,$0E,$C8,$4C,$D8,$8A
B1D5_9132:
    .byte $C8,$B1,$92,$8D,$7C,$0E,$A9,$00,$8D,$82,$0E,$C8,$4C,$D8,$8A
B1D5_9141:
    LDA $0E43,X                 ; 9141
    STA $0E37,X                 ; 9144
    LDA $0E49,X                 ; 9147
    STA $0E3D,X                 ; 914A
    JMP B1D5_9183               ; 914D
B1D5_9150:
    INY                         ; 9150
    LDA ($92),Y                 ; 9151
    CMP #$FF                    ; 9153
    BNE B1D5_9179               ; 9155
    INY                         ; 9157
    LDA ($92),Y                 ; 9158
    STA $0E37,X                 ; 915A
    STA $94                     ; 915D
    INY                         ; 915F
    LDA ($92),Y                 ; 9160
    STA $0E3D,X                 ; 9162
    STA $93                     ; 9165
    LDA $94                     ; 9167
    STA $92                     ; 9169
    LDY #$00                    ; 916B
B1D5_916D:
    LDA $0E25,X                 ; 916D
    LSR A                       ; 9170
    BCS B1D5_9176               ; 9171
    JMP ParseCommandsFormat0    ; 9173
B1D5_9176:
    JMP ParseCommandsFormat1    ; 9176
B1D5_9179:
    INC $0E2B,X                 ; 9179
    CMP $0E2B,X                 ; 917C
    BEQ B1D5_9191               ; 917F
    BCS B1D5_9141               ; 9181
B1D5_9183:
    LDY #$00                    ; 9183
    LDA $0E37,X                 ; 9185
    STA $92                     ; 9188
    LDA $0E3D,X                 ; 918A
    STA $93                     ; 918D
    BNE B1D5_916D               ; 918F
B1D5_9191:
    LDA #$00                    ; 9191
    STA $0E2B,X                 ; 9193
    LDA $0E25,X                 ; 9196
    AND #$F7                    ; 9199
    STA $0E25,X                 ; 919B
    INY                         ; 919E
    TYA                         ; 919F
    CLC                         ; 91A0
    ADC $92                     ; 91A1
    STA $92                     ; 91A3
    LDA #$00                    ; 91A5
    TAY                         ; 91A7
    ADC $93                     ; 91A8
    STA $93                     ; 91AA
    LDA $0E25,X                 ; 91AC
    LSR A                       ; 91AF
    BCS B1D5_91B5               ; 91B0
    JMP ParseCommandsFormat0    ; 91B2
B1D5_91B5:
    LDA $0E25,X                 ; 91B5
    AND #$FB                    ; 91B8
    STA $0E25,X                 ; 91BA
    JMP ParseCommandsFormat1    ; 91BD
RunStreamControl:
; sound driver: stream commands $FB-$FF: loop start/count, call, return, end (same code as RunStreamControl in other games)
    CMP #$0E                    ; 91C0
    BEQ B1D5_9150               ; 91C2
    BCC B1D5_91C9               ; 91C4
    JMP EndChannelTrack         ; 91C6
B1D5_91C9:
    CMP #$0D                    ; 91C9
    BEQ B1D5_9206               ; 91CB
    CMP #$0C                    ; 91CD
    BEQ B1D5_91FA               ; 91CF
    CMP #$0B                    ; 91D1
    BEQ B1D5_91E0               ; 91D3
    LDA ($92),Y                 ; 91D5
    AND #$0F                    ; 91D7
    STA $0E7F,X                 ; 91D9
    INY                         ; 91DC
    JMP ParseCommandsFormat0    ; 91DD
B1D5_91E0:
    INY                         ; 91E0
    TYA                         ; 91E1
    CLC                         ; 91E2
    ADC $92                     ; 91E3
    STA $0E43,X                 ; 91E5
    LDA #$00                    ; 91E8
    ADC $93                     ; 91EA
    STA $0E49,X                 ; 91EC
    LDA $0E25,X                 ; 91EF
    ORA #$08                    ; 91F2
    STA $0E25,X                 ; 91F4
    JMP RunSoundStream          ; 91F7
B1D5_91FA:
    INY                         ; 91FA
    LDA $0E25,X                 ; 91FB
    AND #$DF                    ; 91FE
    STA $0E25,X                 ; 9200
    JMP RunSoundStream          ; 9203
B1D5_9206:
    LDA $0E25,X                 ; 9206
    AND #$20                    ; 9209
    BEQ B1D5_9210               ; 920B
    JMP B1D5_922E               ; 920D
B1D5_9210:
    JSR ReadTrackJumpPointer    ; 9210
    INY                         ; 9213
    TYA                         ; 9214
    CLC                         ; 9215
    ADC $92                     ; 9216
    STA $0E5B,X                 ; 9218
    LDA #$00                    ; 921B
    TAY                         ; 921D
    ADC $93                     ; 921E
    STA $0E61,X                 ; 9220
    LDA $0E25,X                 ; 9223
    ORA #$20                    ; 9226
    STA $0E25,X                 ; 9228
    JMP B1D5_9183               ; 922B
B1D5_922E:
    LDA $0E5B,X                 ; 922E
    STA $92                     ; 9231
    LDA $0E61,X                 ; 9233
    STA $93                     ; 9236
    LDA $0E25,X                 ; 9238
    AND #$DF                    ; 923B
    STA $0E25,X                 ; 923D
    LDY #$00                    ; 9240
    JMP RunSoundStream          ; 9242
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from a table
    LDA $0E19,X                 ; 9245
    STA $96                     ; 9248
    LDA #$00                    ; 924A
    STA $0E19,X                 ; 924C
    TXA                         ; 924F
    ASL A                       ; 9250
    TAX                         ; 9251
    LDA B1D5_9401,X             ; 9252
    STA $94                     ; 9255
    INX                         ; 9257
    LDA B1D5_9401,X             ; 9258
    STA $95                     ; 925B
    LDX $0E6A                   ; 925D
    JMP ($0094)                 ; 9260
B1D5_9263:
    LDA #$30                    ; 9263
    JSR GetChannelRegOffset     ; 9265
    BCS B1D5_9270               ; 9268
    STA SQ1_VOL,X               ; 926A
    JSR ApuWriteDelay           ; 926D
B1D5_9270:
    LDX $0E6A                   ; 9270
    RTS                         ; 9273
SilenceTriangle:
; sound driver: $4015 = $0B, triangle linear counter 0, $4015 = $0F (same code as SilenceTriangle in other games)
    LDA #$0B                    ; 9274
    STA SND_CHN                 ; 9276
    LDA #$00                    ; 9279
    STA TRI_LINEAR              ; 927B
    LDA #$0F                    ; 927E
    STA SND_CHN                 ; 9280
    RTS                         ; 9283
B1D5_9284:
    LDX $0E6F                   ; 9284
    LDA #$30                    ; 9287
    STA SQ1_VOL,X               ; 9289
    JSR ApuWriteDelay           ; 928C
    LDA #$7F                    ; 928F
    STA SQ1_SWEEP,X             ; 9291
    JSR ApuWriteDelay           ; 9294
    LDA $0E29                   ; 9297
    AND #$F9                    ; 929A
    STA $0E29                   ; 929C
    STX $0E9C                   ; 929F
    LDA $0E19,X                 ; 92A2
    BEQ B1D5_92AD               ; 92A5
    LDY $0E6F                   ; 92A7
    JSR RestoreMusicChannel     ; 92AA
B1D5_92AD:
    LDX $0E6A                   ; 92AD
    RTS                         ; 92B0
B1D5_92B1:
    .byte $A9
; data region $3AB2B2-$3AB2B9 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $30,$8D,$0C,$40,$20,$D7,$92,$60
SetTrackPointerAfterY:
; channel data pointer = command pointer + Y + 1
    INY                         ; 92BA
    TYA                         ; 92BB
    CLC                         ; 92BC
    ADC $92                     ; 92BD
    STA $0E37,X                 ; 92BF
    LDA #$00                    ; 92C2
    ADC $93                     ; 92C4
    STA $0E3D,X                 ; 92C6
    RTS                         ; 92C9
ReadTrackJumpPointer:
; channel data pointer = the word at command pointer + Y + 1
    INY                         ; 92CA
    LDA ($92),Y                 ; 92CB
    STA $0E37,X                 ; 92CD
    INY                         ; 92D0
    LDA ($92),Y                 ; 92D1
    STA $0E3D,X                 ; 92D3
    RTS                         ; 92D6
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 92D7
    NOP                         ; 92D8
    NOP                         ; 92D9
    NOP                         ; 92DA
    NOP                         ; 92DB
    NOP                         ; 92DC
    NOP                         ; 92DD
    NOP                         ; 92DE
    NOP                         ; 92DF
    NOP                         ; 92E0
    RTS                         ; 92E1
UpdateSound:
; sound driver entry, called from the NMI: UpdatePowerControls; sound request byte ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 92E2
    LDA $0EDF                   ; 92E5
    CMP #$FF                    ; 92E8
    BEQ B1D5_92F8               ; 92EA
    CMP #$FE                    ; 92EC
    BEQ B1D5_92FC               ; 92EE
    JSR PlayRequestedSound      ; 92F0
    LDA #$FF                    ; 92F3
    STA $0EDF                   ; 92F5
B1D5_92F8:
    JSR UpdateSoundChannels     ; 92F8
    RTS                         ; 92FB
B1D5_92FC:
    LDA #$00                    ; 92FC
    STA $0E19                   ; 92FE
    STA $0E1A                   ; 9301
    STA $0E1B                   ; 9304
    STA $0E1C                   ; 9307
    STA $0E1D                   ; 930A
    STA $0E1E                   ; 930D
    JSR SilenceApu              ; 9310
    JSR UpdateSoundChannels     ; 9313
    LDA #$FF                    ; 9316
    STA $0EDF                   ; 9318
    RTS                         ; 931B
PlayRequestedSound:
; sound number from a table indexed by the request byte, then PlaySound
    LDY $0EDF                   ; 931C
    LDA B1D5_96C8,Y             ; 931F
    JSR PlaySound               ; 9322
    RTS                         ; 9325
    .byte $8D
; data region $3AB327-$3AB337 (code): sound driver code, reached from the jump tables at $93F9, $9401, $940D, $901F or from decoded driver code by branches and calls
    .byte $DD,$0E,$A9,$3D,$20,$38,$93,$AD,$DD,$0E,$20,$71,$86,$A8,$A9,$07
    .byte $60
SelectSoundStubY:
; sound driver: Y = $31 if A is $32 or $36, else $3D; A = 7 (same code as SelectSoundStubY in other games)
    LDY #$31                    ; 9338
    CMP #$32                    ; 933A
    BEQ B1D5_9344               ; 933C
    CMP #$36                    ; 933E
    BEQ B1D5_9344               ; 9340
    LDY #$3D                    ; 9342
B1D5_9344:
    LDA #$07                    ; 9344
    RTS                         ; 9346
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called first by UpdateSound)
    JSR CheckPowerSwitch        ; 9347
    JSR UpdateAutoPowerOff      ; 934A
    RTS                         ; 934D
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA $0FF0                   ; 934E
    EOR VT_412C                 ; 9351
    AND #$80                    ; 9354
    BEQ B1D5_938C               ; 9356
    LDA VT_412C                 ; 9358
    AND #$80                    ; 935B
    STA $0FF0                   ; 935D
    LDA $0FF0                   ; 9360
    AND #$80                    ; 9363
    BNE B1D5_9386               ; 9365
    LDA $0FF1                   ; 9367
    CMP $0FF4                   ; 936A
    BCS B1D5_9372               ; 936D
    JMP ReturnToMenu            ; 936F
B1D5_9372:
    LDA #$04                    ; 9372
    STA VT_411C                 ; 9374
    LDA #$00                    ; 9377
    STA $0FFC                   ; 9379
    STA $0FFD                   ; 937C
    STA $0FFE                   ; 937F
    STA $0FFF                   ; 9382
    RTS                         ; 9385
B1D5_9386:
    LDA #$00                    ; 9386
    STA $0FF1                   ; 9388
    RTS                         ; 938B
B1D5_938C:
    LDA $0FF0                   ; 938C
    BEQ B1D5_939B               ; 938F
    LDA $0FF1                   ; 9391
    CMP #$FF                    ; 9394
    BEQ B1D5_939B               ; 9396
    INC $0FF1                   ; 9398
B1D5_939B:
    RTS                         ; 939B
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset while a button is held, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 939C
    AND #$80                    ; 939F
    BNE B1D5_93E6               ; 93A1
    LDA PadHeld                 ; 93A3
    BEQ B1D5_93B0               ; 93A5
    LDA #$00                    ; 93A7
    STA $0FF2                   ; 93A9
    STA $0FF3                   ; 93AC
    RTS                         ; 93AF
B1D5_93B0:
    LDA $0FF2                   ; 93B0
    CLC                         ; 93B3
    ADC #$01                    ; 93B4
    STA $0FF2                   ; 93B6
    LDA $0FF3                   ; 93B9
    ADC #$00                    ; 93BC
    STA $0FF3                   ; 93BE
    LDA $0FF3                   ; 93C1
    CMP $0FF7                   ; 93C4
    BCC B1D5_93E6               ; 93C7
    BNE B1D5_93D3               ; 93C9
    LDA $0FF2                   ; 93CB
    CMP $0FF6                   ; 93CE
    BCC B1D5_93E6               ; 93D1
B1D5_93D3:
    LDA #$04                    ; 93D3
    STA VT_411C                 ; 93D5
    LDA #$00                    ; 93D8
    STA $0FFC                   ; 93DA
    STA $0FFD                   ; 93DD
    STA $0FFE                   ; 93E0
    STA $0FFF                   ; 93E3
B1D5_93E6:
    RTS                         ; 93E6
B1D5_93E7:
    .byte $01
; data region $3AB3E8-$3AB3F2 (table): drum sound numbers for noise-channel notes 0-B, read at $8B54
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1D5_93F3:
    .byte $00,$04,$08,$0C,$00,$0C
B1D5_93F9:
; data region $3AB3F9-$3AB400 (table): jump table, 4 words, read at $882A with the channel flags & 6
    .addr StepVolumeEnvelope    ; 93F9
    .addr B1D5_8921             ; 93FB
    .addr B1D5_8935             ; 93FD
    .addr B1D5_8986             ; 93FF
B1D5_9401:
    .addr B1D5_9263             ; 9401
; data region $3AB403-$3AB408 (table): per-channel end-of-sound jump table, 6 words, read at $9252 with channel*2
    .addr B1D5_9263             ; 9403
    .addr SilenceTriangle       ; 9405
    .addr B1D5_92B1             ; 9407
    .addr B1D5_9284             ; 9409
    .addr B1D5_9263             ; 940B
B1D5_940D:
; data region $3AB40D-$3AB40E (table): command jump table ($C0/$D0/$E0/$F0 commands), 4 words, read at $8AF0 with (byte & $30) >> 3
    .addr B1D5_8F60             ; 940D
    .addr B1D5_8F8A             ; 940F
    .addr B1D5_8FF0             ; 9411
    .addr RunStreamControl      ; 9413
B1D5_9415:
; data region $3AB415-$3AB42C (table): note period table: $8D4A reads it at $9415 (note*2 - transpose + 24) and $8DAF at $942D (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1D5_942D:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03
; data region $3AB447-$3AB45C (table): note period table: $8D4A reads it at $9415 (note*2 - transpose + 24) and $8DAF at $942D (note*2 + transpose 0-24)
    .byte $27,$03,$FA,$02,$CF,$02,$A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02
    .byte $FD,$01,$E0,$01,$C5,$01
B1D5_945D:
; data region $3AB45D-$3AB470 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $96F8, $37 entries, CMP #$37 at $8674)
    .byte $00,$05
    .addr B1D5_96AB             ; 945F
B1D5_9461:
    .byte $00,$05
    .addr B1D5_96AB             ; 9463
B1D5_9465:
    .byte $00,$05
    .addr B1D5_96B1             ; 9467
B1D5_9469:
    .byte $00,$05
    .addr B1D5_96BE             ; 946B
B1D5_946D:
    .byte $00,$05
    .addr B1D5_96BE             ; 946F
B1D5_9471:
; data region $3AB471-$3AB4D2 (table): volume envelope pointer table, 49 words up to the first envelope, read at $887A with the envelope number from a $Dx command
    .addr B1D5_94D3             ; 9471
    .addr B1D5_94D9             ; 9473
    .addr B1D5_94DF             ; 9475
    .addr B1D5_94E5             ; 9477
    .addr B1D5_94EB             ; 9479
    .addr B1D5_94F2             ; 947B
    .addr B1D5_94F8             ; 947D
    .addr B1D5_94FE             ; 947F
    .addr B1D5_9504             ; 9481
    .addr B1D5_950B             ; 9483
    .addr B1D5_950F             ; 9485
    .addr B1D5_9515             ; 9487
    .addr B1D5_951B             ; 9489
    .addr B1D5_9525             ; 948B
    .addr B1D5_952B             ; 948D
    .addr B1D5_9531             ; 948F
    .addr B1D5_9536             ; 9491
    .addr B1D5_953D             ; 9493
    .addr B1D5_9544             ; 9495
    .addr B1D5_954A             ; 9497
    .addr B1D5_954F             ; 9499
    .addr B1D5_9555             ; 949B
    .addr B1D5_955C             ; 949D
    .addr B1D5_9562             ; 949F
    .addr B1D5_9569             ; 94A1
    .addr B1D5_956F             ; 94A3
    .addr B1D5_9578             ; 94A5
    .addr B1D5_957D             ; 94A7
    .addr B1D5_9584             ; 94A9
    .addr B1D5_958A             ; 94AB
    .addr B1D5_9591             ; 94AD
    .addr B1D5_9597             ; 94AF
    .addr B1D5_959D             ; 94B1
    .addr B1D5_95A6             ; 94B3
    .addr B1D5_95AE             ; 94B5
    .addr B1D5_95B4             ; 94B7
    .addr B1D5_95B9             ; 94B9
    .addr B1D5_95BF             ; 94BB
    .addr B1D5_95C6             ; 94BD
    .addr B1D5_95CD             ; 94BF
    .addr B1D5_95D3             ; 94C1
    .addr B1D5_95DA             ; 94C3
    .addr B1D5_95E9             ; 94C5
    .addr B1D5_95F8             ; 94C7
    .addr B1D5_9607             ; 94C9
    .addr B1D5_9616             ; 94CB
    .addr B1D5_961B             ; 94CD
    .addr B1D5_961C             ; 94CF
    .addr B1D5_962C             ; 94D1
B1D5_94D3:
; data region $3AB4D3-$3AB5CB (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9471, read by StepVolumeEnvelope $8875
    .byte $14,$25,$34,$30,$11,$FF
B1D5_94D9:
    .byte $16,$25,$34,$30,$11,$FF
B1D5_94DF:
    .byte $15,$16,$15,$14,$13,$FF
B1D5_94E5:
    .byte $14,$25,$34,$43,$52,$FF
B1D5_94EB:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1D5_94F2:
    .byte $14,$25,$36,$35,$34,$FF
B1D5_94F8:
    .byte $17,$28,$37,$30,$12,$FF
B1D5_94FE:
    .byte $17,$16,$15,$14,$13,$FF
B1D5_9504:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1D5_950B:
    .byte $16,$25,$34,$FF
B1D5_950F:
    .byte $16,$15,$34,$43,$52,$FF
B1D5_9515:
    .byte $14,$14,$34,$43,$52,$FF
B1D5_951B:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1D5_9525:
    .byte $16,$15,$34,$43,$52,$FF
B1D5_952B:
    .byte $1A,$24,$23,$12,$11,$FF
B1D5_9531:
    .byte $19,$25,$34,$43,$FF
B1D5_9536:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1D5_953D:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1D5_9544:
    .byte $16,$15,$24,$33,$43,$FF
B1D5_954A:
    .byte $17,$15,$14,$43,$FF
B1D5_954F:
    .byte $1B,$16,$25,$34,$43,$FF
B1D5_9555:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1D5_955C:
    .byte $19,$16,$25,$34,$43,$FF
B1D5_9562:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1D5_9569:
    .byte $16,$16,$15,$14,$13,$FF
B1D5_956F:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1D5_9578:
    .byte $18,$35,$24,$13,$FF
B1D5_957D:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1D5_9584:
    .byte $15,$16,$15,$14,$13,$FF
B1D5_958A:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1D5_9591:
    .byte $1A,$18,$17,$16,$15,$FF
B1D5_9597:
    .byte $18,$16,$25,$34,$43,$FF
B1D5_959D:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1D5_95A6:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1D5_95AE:
    .byte $16,$15,$24,$33,$42,$FF
B1D5_95B4:
    .byte $14,$25,$34,$43,$FF
B1D5_95B9:
    .byte $15,$27,$16,$15,$14,$FF
B1D5_95BF:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1D5_95C6:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1D5_95CD:
    .byte $14,$16,$15,$14,$13,$FF
B1D5_95D3:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1D5_95DA:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1D5_95E9:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1D5_95F8:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1D5_9607:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E
; data region $3AB612-$3AB63A (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9471, read by StepVolumeEnvelope $8875
    .byte $1F,$20,$FE,$FF
B1D5_9616:
    .byte $FB,$10,$17,$FE,$FF
B1D5_961B:
    .byte $FF
B1D5_961C:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1D5_962C:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1D5_963B:
; data region $3AB63B-$3AB647 (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8BA4; index = noise note + a base of 3, $0F or $1B, up to $26
    .byte $0F
B1D5_963C:
    .byte $00
B1D5_963D:
    .byte $05
B1D5_963E:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1D5_96AB:
    .byte $01,$45,$24,$21,$11,$FF
B1D5_96B1:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1D5_96BE:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1D5_96C8:
    .byte $28
; data region $3AB6C9-$3AB6F7 (table): sound request table, 48 bytes up to the pointer table, read at $931F with the request number ($0EDF)
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1D5_96F8:
; data region $3AB6F8-$3AB765 (table): sound pointer table, $37 words (CMP #$37 at $8674), read at $868E
    .byte $00,$00
    .addr B1D5_945D             ; 96FA
    .addr B1D5_9461             ; 96FC
    .addr B1D5_9465             ; 96FE
    .addr B1D5_9469             ; 9700
    .addr B1D5_946D             ; 9702
    .addr B1D5_99FC             ; 9704
    .addr B1D5_9A11             ; 9706
    .addr B1D5_9A29             ; 9708
    .addr B1D5_9A6A             ; 970A
    .addr B1D5_9A89             ; 970C
    .addr B1D5_9A93             ; 970E
    .addr B1D5_9AAF             ; 9710
    .addr B1D5_9AD4             ; 9712
    .addr B1D5_9AF2             ; 9714
    .addr B1D5_9B0B             ; 9716
    .addr B1D5_9B21             ; 9718
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1D5_9752             ; 9748
    .addr B1D5_9752             ; 974A
    .addr B1D5_9752             ; 974C
    .addr B1D5_9752             ; 974E
    .addr B1D5_9752             ; 9750
B1D5_9752:
    .byte $02,$00
    .addr B1D5_975C             ; 9754
    .byte $01
    .addr B1D5_984A             ; 9757
    .byte $02
    .addr B1D5_9952             ; 975A
B1D5_975C:
    .byte $FF
B1D5_975D:
    .byte $E9,$30,$EA,$03,$D5,$70,$02,$12,$E5,$92,$E4,$90,$E3,$01,$E4,$91
    .byte $E5,$91,$E4,$91,$91,$C1,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$91,$C1
    .byte $C1,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01
    .byte $C1,$E5,$92,$E4,$90,$E3,$41,$01,$E4,$91,$C1,$C1,$41,$E3,$95,$E2
    .byte $00,$E3,$90,$47,$E2,$40,$00,$E3,$90,$40,$00,$E4,$90,$41,$41,$C1
    .byte $C1,$C1,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$91,$C1
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41,$E2,$41,$51,$71
    .byte $41,$E5,$91,$E4,$91,$E3,$01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$E4
    .byte $91,$C1,$C1,$41,$E2,$41,$51,$71,$41,$E3,$41,$C1,$01,$E4,$91,$E2
    .byte $21,$41,$51,$21,$E4,$91,$C1,$E3,$01,$E4,$41,$52,$50,$71,$81,$91
    .byte $A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41,$E3
    .byte $53,$45,$41,$C1,$41,$E4,$92,$90,$E3,$01,$E4,$91,$91,$C1,$C1,$41
    .byte $52,$50,$71,$C1,$91,$C1,$B1,$C1,$92,$90,$E3,$01,$E4,$91,$91,$E3
    .byte $01,$C1,$E4,$41,$E3,$21,$21,$41,$C1,$51,$C1,$71,$C1,$E4,$92,$90
    .byte $E3,$01,$E4,$91,$91,$71,$51,$41,$FE,$FF
    .addr B1D5_975D             ; 9847
    .byte $FD
B1D5_984A:
    .byte $EA,$03,$D5,$B1,$17,$72,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91
    .byte $E4,$91,$91,$C1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$E4,$41
    .byte $E5,$92,$E4,$90,$E3,$01,$E4,$91,$E5,$91,$E4,$91,$E3,$01,$21,$E5
    .byte $92,$E4,$90,$E3,$41,$01,$E4,$91,$E3,$00,$20,$40,$90,$E4,$41,$E5
    .byte $92,$E4,$90,$E3,$01,$E4,$91,$E3,$41,$E2,$01,$E3,$01,$E4,$91,$E5
    .byte $92,$E4,$90,$E3,$01,$41,$E4,$91,$91,$91,$41,$E5,$92,$E4,$90,$E3
    .byte $01,$E4,$91,$E5,$91,$E4,$91,$E3,$41,$91,$E5,$92,$E4,$90,$E3,$01
    .byte $E4,$91,$E3,$41,$01,$21,$E4,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91
    .byte $E5,$91,$E4,$91,$E3,$01,$C1,$E5,$92,$E4,$90,$E3,$41,$01,$01,$21
    .byte $31,$41,$E5,$92,$E4,$90,$E3,$01,$E4,$91,$E3,$21,$01,$E4,$B1,$91
    .byte $41,$91,$E3,$01,$E4,$91,$B1,$91,$B1,$41,$52,$50,$71,$81,$91,$A1
    .byte $B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$41,$51,$41,$52,$50
    .byte $71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$91,$E3
    .byte $01,$E4,$B1,$41,$52,$50,$71,$81,$91,$A1,$B1,$E3,$01,$E4,$92,$90
    .byte $E3,$01,$E4,$91,$91,$90,$B0,$E3,$00,$20,$41,$E4,$52,$50,$71,$81
    .byte $91,$A1,$B1,$E3,$01,$E4,$92,$90,$E3,$01,$E4,$91,$E3,$90,$71,$50
    .byte $70,$51,$40,$FE,$FF
; data region $3AB94F-$3AB950 (sound): sound data read by the driver for sound $28* $29* $2A* $2B* $2C (pointer table $96F8, $37 entries, CMP #$37 at $8674)
    .addr B1D5_984A             ; 994F
    .byte $FD
B1D5_9952:
    .byte $EA,$03,$D5,$02,$E3,$41
; data region $3AB958-$3AB99F (sound): sound data read by the driver for sound $28* $29* $2A* $2B* $2C (pointer table $96F8, $37 entries, CMP #$37 at $8674)
    .byte $41,$41,$41,$41,$C1,$01,$C1,$41,$41,$41,$41,$01,$C1,$41,$C1,$41
    .byte $C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$01,$C1,$41,$C1,$C1,$01,$41
    .byte $C1,$C1,$41,$41,$41,$C1,$41,$01,$C1,$01,$C1,$41,$C1,$41,$C1,$01
    .byte $C1,$41,$C1,$01,$C1,$41,$41,$01,$C1,$01,$01,$01,$01,$01,$01,$41
    .byte $C1,$41,$C1,$01,$C1,$41,$C1,$41,$C1,$41,$41,$01,$C1,$41,$41,$01
    .byte $C1,$C1,$41,$41,$C1,$C1,$01,$41,$41,$41,$41,$01,$01,$01,$01,$21
    .byte $C1,$21,$C1,$41,$C1,$41,$C1,$91,$C1,$C1,$41,$41,$C1,$C1,$91,$21
    .byte $21,$41,$C1,$51,$C1,$71,$C1,$91,$C1,$C1,$41,$41,$C1,$41,$C1,$21
    .byte $21,$41,$C1,$51,$51,$71,$C1,$91,$C1,$91,$C1,$41,$C1,$41,$C1,$21
    .byte $21,$41,$41,$51,$51,$71,$71,$91,$C1,$91,$C1,$91,$C1,$C1,$41,$FE
    .byte $FF
; data region $3AB9F9-$3AB9FA (sound): sound data read by the driver for sound $28* $29* $2A* $2B* $2C (pointer table $96F8, $37 entries, CMP #$37 at $8674)
    .addr B1D5_9952             ; 99F9
    .byte $FD
B1D5_99FC:
    .byte $00,$04
    .addr B1D5_9A00             ; 99FE
B1D5_9A00:
    .byte $03,$33,$83,$64,$33,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$00
    .byte $FF
B1D5_9A11:
    .byte $00,$04
    .addr B1D5_9A15             ; 9A13
B1D5_9A15:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1D5_9A29:
    .byte $00,$04
    .addr B1D5_9A2D             ; 9A2B
B1D5_9A2D:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1D5_9A6A:
    .byte $00,$04
    .addr B1D5_9A6E             ; 9A6C
B1D5_9A6E:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B1D5_9A89:
    .byte $00,$04
    .addr B1D5_9A8D             ; 9A8B
B1D5_9A8D:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B1D5_9A93:
    .byte $00,$05
    .addr B1D5_9A97             ; 9A95
B1D5_9A97:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
B1D5_9AAF:
    .byte $00,$05
    .addr B1D5_9AB3             ; 9AB1
B1D5_9AB3:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B1D5_9AD4:
    .byte $01,$04
    .addr B1D5_9ADB             ; 9AD6
    .byte $05
    .addr B1D5_9AEC             ; 9AD9
B1D5_9ADB:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1D5_9AEC:
    .byte $01,$AC,$00,$03,$32,$FF
B1D5_9AF2:
    .byte $01,$04
    .addr B1D5_9AF9             ; 9AF4
    .byte $05
    .addr B1D5_9B05             ; 9AF7
B1D5_9AF9:
    .byte $01,$70,$A2,$F3,$BA,$83,$97,$53,$37,$23,$17,$FF
B1D5_9B05:
    .byte $01,$AC,$00,$03,$32,$FF
B1D5_9B0B:
    .byte $00,$05
    .addr B1D5_9B0F             ; 9B0D
B1D5_9B0F:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B1D5_9B21:
    .byte $00,$05
    .addr B1D5_9B25             ; 9B23
B1D5_9B25:
    .incbin "baserom.bin", $3ABB25, $04DB   ; never accessed in recorded play
