; Fungi -- bank $026, file $04C000-$04DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 670, graphics 0, untouched 7522
.segment "BANK_026"

    .byte $06
B026_8001:
    .addr B026_8067             ; 8001
    .addr B026_808B             ; 8003
    .addr B026_80AF             ; 8005
    .addr B026_80D3             ; 8007
    .addr B026_80F7             ; 8009
    .addr B026_811B             ; 800B
    .addr B026_813F             ; 800D
    .addr B026_8163             ; 800F
    .addr B026_8187             ; 8011
    .addr B026_81AB             ; 8013
    .addr B026_81CF             ; 8015
    .addr B026_81F3             ; 8017
    .addr B026_8217             ; 8019
    .addr B026_8233             ; 801B
    .addr B026_824F             ; 801D
    .addr B026_826B             ; 801F
    .addr B026_8287             ; 8021
    .addr B026_82A3             ; 8023
    .addr B026_82BF             ; 8025
    .addr B026_82DB             ; 8027
    .addr B026_82F7             ; 8029
    .addr B026_8313             ; 802B
    .addr B026_832F             ; 802D
    .addr B026_834B             ; 802F
; data region $04C031-$04C032 (table): bank 026 $8001: sprite pointer 24, read by DrawSpriteByIndex ($FCB6) for level digit 2 (DrawLevelNumber via $C09D)
    .addr B026_8367             ; 8031
; data region $04C033-$04C034 (table): bank 026 $8001: sprite pointer 25, read by DrawSpriteByIndex ($FCB6) for level digit 3 (DrawLevelNumber via $C09D)
    .addr B026_8383             ; 8033
; data region $04C035-$04C036 (table): bank 026 $8001: sprite pointer 26, read by DrawSpriteByIndex ($FCB6) for level digit 4 (DrawLevelNumber via $C09D)
    .addr B026_839F             ; 8035
; data region $04C037-$04C038 (table): bank 026 $8001: sprite pointer 27, read by DrawSpriteByIndex ($FCB6) for level digit 5 (DrawLevelNumber via $C09D)
    .addr B026_83BB             ; 8037
; data region $04C039-$04C03A (table): bank 026 $8001: sprite pointer 28, read by DrawSpriteByIndex ($FCB6) for level digit 6 (DrawLevelNumber via $C09D)
    .addr B026_83D7             ; 8039
; data region $04C03B-$04C03C (table): bank 026 $8001: sprite pointer 29, read by DrawSpriteByIndex ($FCB6) for level digit 7 (DrawLevelNumber via $C09D)
    .addr B026_83F3             ; 803B
; data region $04C03D-$04C03E (table): bank 026 $8001: sprite pointer 30, read by DrawSpriteByIndex ($FCB6) for level digit 8 (DrawLevelNumber via $C09D)
    .addr B026_840F             ; 803D
; data region $04C03F-$04C040 (table): bank 026 $8001: sprite pointer 31, read by DrawSpriteByIndex ($FCB6) for level digit 9 (DrawLevelNumber via $C09D)
    .addr B026_842B             ; 803F
    .addr B026_8447             ; 8041
    .addr B026_845F             ; 8043
    .addr B026_8477             ; 8045
    .addr B026_848F             ; 8047
    .addr B026_84A7             ; 8049
    .addr B026_84BF             ; 804B
    .addr B026_84D7             ; 804D
    .addr B026_84EF             ; 804F
    .addr B026_8507             ; 8051
; data region $04C053-$04C054 (table): bank 026 $8001: sprite pointer 41, read by DrawSpriteByIndex ($FCB6) for score digit 9 (DrawScore via $C0A7)
    .addr B026_851F             ; 8053
    .addr B026_8537             ; 8055
; data region $04C057-$04C058 (table): bank 026 $8001: sprite pointer 43, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, odd step (sprite $2B set at $D047)
    .addr B026_855B             ; 8057
; data region $04C059-$04C05A (table): bank 026 $8001: sprite pointer 44, read by DrawSpriteByIndex ($FCB6) for moving cell type 6, even step (sprite $2C set at $D04F)
    .addr B026_857F             ; 8059
; data region $04C05B-$04C05C (table): bank 026 $8001: sprite pointer 45, read by DrawSpriteByIndex ($FCB6) for pushed cell type $0B (sprite $2D set at $D7B7)
    .addr B026_85A3             ; 805B
; data region $04C05D-$04C05E (table): bank 026 $8001: sprite pointer 46, read by DrawSpriteByIndex ($FCB6) for pushed cell type 7 (sprite $2E set at $D7AB)
    .addr B026_85C7             ; 805D
    .addr B026_85EB             ; 805F
; data region $04C061-$04C062 (table): bank 026 $8001: sprite pointer 48, read by DrawSpriteByIndex ($FCB6) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .addr B026_863F             ; 8061
; data region $04C063-$04C064 (table): bank 026 $8001: sprite pointer 49, read by DrawSpriteByIndex ($FCB6) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .addr B026_8673             ; 8063
    .addr B026_86BF             ; 8065
B026_8067:
    .byte $00,$00
    .addr B026_86F3             ; 8069
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$01,$00,$00,$00,$02,$00
B026_808B:
    .byte $00,$00
    .addr B026_86F3             ; 808D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$03,$00,$00,$00,$03,$40
B026_80AF:
    .byte $00,$00
    .addr B026_86F3             ; 80B1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$00,$00,$F8,$00,$00,$40,$00,$F8,$02,$40,$00,$00,$01,$40
B026_80D3:
    .byte $00,$00
    .addr B026_86F3             ; 80D5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$04,$00,$F8,$00,$05,$00,$00,$F8,$06,$00,$00,$00,$07,$00
B026_80F7:
    .byte $00,$00
    .addr B026_86F3             ; 80F9
    .byte $00,$00,$00,$00,$00,$00
B026_8101:
    .byte $08
B026_8102:
    .byte $08,$08,$08,$08,$08,$08,$08,$6D,$04,$F8,$F8,$04,$00,$F8,$00,$05
    .byte $00,$00,$F8,$08,$00,$00,$00,$09,$00
B026_811B:
    .byte $00,$00
    .addr B026_86F3             ; 811D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$05,$40,$F8,$00,$04,$40,$00,$F8,$07,$40,$00,$00,$06,$40
B026_813F:
    .byte $00,$00
    .addr B026_86F3             ; 8141
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0A,$00,$F8,$00,$0B,$00,$00,$F8,$0C,$00,$00,$00,$0D,$00
B026_8163:
    .byte $00,$00
    .addr B026_86F3             ; 8165
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0E,$00,$F8,$00,$0F,$00,$00,$F8,$10,$00,$00,$00,$11,$00
B026_8187:
    .byte $00,$00
    .addr B026_86F3             ; 8189
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$12,$00,$F8,$00,$13,$00,$00,$F8,$14,$00,$00,$00,$15,$00
B026_81AB:
    .byte $00,$00
    .addr B026_86F3             ; 81AD
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$13,$40,$F8,$00,$12,$40,$00,$F8,$15,$40,$00,$00,$14,$40
B026_81CF:
    .byte $00,$00
    .addr B026_86F3             ; 81D1
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0F,$40,$F8,$00,$0E,$40,$00,$F8,$11,$40,$00,$00,$10,$40
B026_81F3:
    .byte $00,$00
    .addr B026_86F3             ; 81F5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$0B,$40,$F8,$00,$0A,$40,$00,$F8,$0D,$40,$00,$00,$0C,$40
B026_8217:
    .byte $00,$00
    .addr B026_86F3             ; 8219
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$17,$00
B026_8233:
    .byte $00,$00
    .addr B026_86F3             ; 8235
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$18,$00,$00,$FC,$19,$00
B026_824F:
    .byte $00,$00
    .addr B026_86F3             ; 8251
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$1B,$00
B026_826B:
    .byte $00,$00
    .addr B026_86F3             ; 826D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$1C,$00
B026_8287:
    .byte $00,$00
    .addr B026_86F3             ; 8289
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1D,$00,$00,$FC,$1E,$00
B026_82A3:
    .byte $00,$00
    .addr B026_86F3             ; 82A5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1F,$00,$00,$FC,$1C,$00
B026_82BF:
    .byte $00,$00
    .addr B026_86F3             ; 82C1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1F,$00,$00,$FC,$20,$00
B026_82DB:
    .byte $00,$00
    .addr B026_86F3             ; 82DD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$1A,$00,$00,$FC,$19,$00
B026_82F7:
    .byte $00,$00
    .addr B026_86F3             ; 82F9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$20,$00
B026_8313:
    .byte $00,$00
    .addr B026_86F3             ; 8315
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$16,$00,$00,$FC,$1C,$00
B026_832F:
    .byte $00,$00
    .addr B026_86F3             ; 8331
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$21,$00,$00,$FC,$22,$00
B026_834B:
    .byte $00,$00
    .addr B026_86F3             ; 834D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC,$23,$00,$00,$FC,$24,$00
B026_8367:
    .byte $00,$00
    .addr B026_86F3             ; 8369
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C37A-$04C382 (sprite): bank 026 $8367: sprite 24 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 2 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$25,$00,$00,$FC,$26,$00
B026_8383:
    .byte $00,$00
    .addr B026_86F3             ; 8385
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C396-$04C39E (sprite): bank 026 $8383: sprite 25 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 3 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$27,$00,$00,$FC,$28,$00
B026_839F:
    .byte $00,$00
    .addr B026_86F3             ; 83A1
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3B2-$04C3BA (sprite): bank 026 $839F: sprite 26 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 4 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$29,$00,$00,$FC,$2A,$00
B026_83BB:
    .byte $00,$00
    .addr B026_86F3             ; 83BD
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3CE-$04C3D6 (sprite): bank 026 $83BB: sprite 27 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 5 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2B,$00,$00,$FC,$2C,$00
B026_83D7:
    .byte $00,$00
    .addr B026_86F3             ; 83D9
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C3EA-$04C3EE (sprite): bank 026 $83D7: sprite 28 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 6 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$2D,$00,$00,$FC,$22,$00
B026_83F3:
    .byte $00,$00
    .addr B026_86F3             ; 83F5
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC
; data region $04C409-$04C40E (sprite): bank 026 $83F3: sprite 29 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 7 (DrawLevelNumber via $C09D)
    .byte $2E,$00,$00,$FC,$2F,$00
B026_840F:
    .byte $00,$00
    .addr B026_86F3             ; 8411
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D
; data region $04C422-$04C426 (sprite): bank 026 $840F: sprite 30 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 8 (DrawLevelNumber via $C09D)
    .byte $02,$F8,$FC,$30,$00,$00,$FC,$22,$00
B026_842B:
    .byte $00,$00
    .addr B026_86F3             ; 842D
    .byte $00,$00,$00,$00,$00,$00,$08,$04,$08,$04,$08,$04,$08,$04,$6D,$02
    .byte $F8,$FC
; data region $04C441-$04C446 (sprite): bank 026 $842B: sprite 31 record +$13 count 2 and 2 sprite entries, read by DrawSpriteRecord ($FB9D) for level digit 9 (DrawLevelNumber via $C09D)
    .byte $31,$00,$00,$FC,$2C,$00
B026_8447:
    .byte $00,$00
    .addr B026_86F3             ; 8449
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$32,$00
B026_845F:
    .byte $00,$00
    .addr B026_86F3             ; 8461
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$33,$00
B026_8477:
    .byte $00,$00
    .addr B026_86F3             ; 8479
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$34,$00
B026_848F:
    .byte $00,$00
    .addr B026_86F3             ; 8491
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$35,$00
B026_84A7:
    .byte $00,$00
    .addr B026_86F3             ; 84A9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$36,$00
B026_84BF:
    .byte $00,$00
    .addr B026_86F3             ; 84C1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$37,$00
B026_84D7:
    .byte $00,$00
    .addr B026_86F3             ; 84D9
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$38,$00
B026_84EF:
    .byte $00,$00
    .addr B026_86F3             ; 84F1
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$39,$00
B026_8507:
    .byte $00,$00
    .addr B026_86F3             ; 8509
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$3A,$00
B026_851F:
    .byte $00,$00
    .addr B026_86F3             ; 8521
    .byte $00,$00,$00,$00,$00,$00,$04,$04,$04,$04,$04,$04,$04,$04,$6D,$01
    .byte $FC,$FC,$3B,$00
B026_8537:
    .byte $00,$00
    .addr B026_86F3             ; 8539
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D,$04
    .byte $F8,$F8,$3C,$00,$F8,$00,$3D,$00,$00,$F8,$3E,$00,$00,$00,$3F,$00
B026_855B:
    .byte $00,$00
    .addr B026_86F3             ; 855D
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C56E-$04C57E (sprite): bank 026 $855B: sprite 43 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, odd step (sprite $2B set at $D047)
    .byte $04,$F8,$F8,$00,$04,$F8,$00,$01,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04
B026_857F:
    .byte $00,$00
    .addr B026_86F3             ; 8581
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C592-$04C5A2 (sprite): bank 026 $857F: sprite 44 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for moving cell type 6, even step (sprite $2C set at $D04F)
    .byte $04,$F8,$F8,$04,$04,$F8,$00,$05,$04,$00,$F8,$02,$04,$00,$00,$03
    .byte $04
B026_85A3:
    .byte $00,$00
    .addr B026_86F3             ; 85A5
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C5B6-$04C5C6 (sprite): bank 026 $85A3: sprite 45 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type $0B (sprite $2D set at $D7B7)
    .byte $04,$F8,$F8,$06,$04,$F8,$00,$07,$04,$00,$F8,$08,$04,$00,$00,$09
    .byte $04
B026_85C7:
    .byte $00,$00
    .addr B026_86F3             ; 85C9
    .byte $00,$00,$00,$00,$00,$00,$08,$08,$08,$08,$08,$08,$08,$08,$6D
; data region $04C5DA-$04C5EA (sprite): bank 026 $85C7: sprite 46 record +$13 count 4 and 4 sprite entries, read by DrawSpriteRecord ($FB9D) for pushed cell type 7 (sprite $2E set at $D7AB)
    .byte $04,$F8,$F8,$0A,$04,$F8,$00,$0B,$04,$00,$F8,$0C,$04,$00,$00,$0D
    .byte $04
B026_85EB:
    .byte $00,$00
    .addr B026_86F3             ; 85ED
    .byte $00,$00,$00,$00,$00,$00,$08,$20,$08,$20,$08,$20,$08,$20,$6D,$10
    .byte $F8,$E0,$0E,$04,$F8,$E8,$0F,$04,$F8,$F0,$10,$04,$F8,$F8,$11,$04
    .byte $F8,$00,$12,$04,$F8,$08,$13,$04,$F8,$10,$11,$04,$F8,$18,$14,$04
    .byte $00,$E0,$15,$04,$00,$E8,$16,$04,$00,$F0,$17,$04,$00,$F8,$18,$04
    .byte $00,$00,$19,$04,$00,$08,$1A,$04,$00,$10,$18,$04,$00,$18,$1B,$04
B026_863F:
    .byte $00,$00
    .addr B026_86F3             ; 8641
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$6D
; data region $04C652-$04C672 (sprite): bank 026 $863F: sprite 48 record +$13 count 8 and 8 sprite entries, read by DrawSpriteRecord ($FB9D) for level complete (LDA #$30 before JSR DrawSpriteAt in the $A241 code, called at $CC0D)
    .byte $08,$F8,$F0,$14,$04,$F8,$F8,$0F,$04,$F8,$00,$1C,$04,$F8,$08,$1C
    .byte $04,$00,$F0,$1D,$04,$00,$F8,$16,$04,$00,$00,$1E,$04,$00,$08,$1E
    .byte $04
B026_8673:
    .byte $00,$00
    .addr B026_86F3             ; 8675
    .byte $00,$00,$00,$00,$00,$00,$08,$1C,$08,$1C,$08,$1C,$08,$1C,$6D
; data region $04C686-$04C6BE (sprite): bank 026 $8673: sprite 49 record +$13 count 14 and 14 sprite entries, read by DrawSpriteRecord ($FB9D) for all levels done (LDA #$31 in the $A29B code, called at $CC16)
    .byte $0E,$F8,$E4,$13,$04,$F8,$EC,$1F,$04,$F8,$F4,$20,$04,$F8,$FC,$21
    .byte $04,$F8,$04,$12,$04,$F8,$0C,$14,$04,$F8,$14,$22,$04,$00,$E4,$1A
    .byte $04,$00,$EC,$23,$04,$00,$F4,$24,$04,$00,$FC,$25,$04,$00,$04,$19
    .byte $04,$00,$0C,$1B,$04,$00,$14,$26,$04
B026_86BF:
    .byte $00,$00
    .addr B026_86F3             ; 86C1
    .byte $00,$00,$00,$00,$00,$00,$08,$10,$08,$10,$08,$10,$08,$10,$6D,$08
    .byte $F8,$F0,$27,$04,$F8,$F8,$0F,$04,$F8,$00,$28,$04,$F8,$08,$29,$04
    .byte $00,$F0,$2A,$04,$00,$F8,$16,$04,$00,$00,$2B,$04,$00,$08,$2C,$04
B026_86F3:
    .incbin "baserom.bin", $04C6F3, $190D   ; 0% read by CPU
