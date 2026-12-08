; Wake the Baby -- bank $12D, file $25A000-$25BFFF, CPU $A000-$BFFF
; code 656 bytes, CPU data 334, graphics 0, untouched 7402
.segment "BANK_12D"

    .incbin "baserom.bin", $25A000, $0CCD   ; 6% read by CPU
B12D_ACCD:
    .byte $64,$66,$64,$66,$64,$66,$64,$66,$64,$65,$64,$65,$64,$65,$64,$65
    .byte $64,$65,$64,$65
B12D_ACE1:
    .byte $22,$22,$02,$02,$E2,$E2,$C2,$C2,$A2,$A2,$82,$82,$62,$62,$42,$42
    .byte $22,$22,$02,$02
B12D_ACF5:
    .byte $03,$03,$03,$03,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02
    .byte $02,$02,$02,$02
B12D_AD09:
    .byte $46,$46,$46,$46,$46,$46,$46,$46,$46,$46
B12D_AD13:
    .byte $22,$02,$E2,$C2,$A2,$82,$62,$42,$22,$02
B12D_AD1D:
    .byte $03,$03,$02,$02,$02,$02,$02,$02,$02,$02
B12D_AD27:
    .byte $0C,$10,$14,$8C,$90,$94,$0C,$10,$14,$00,$02,$40,$42,$04
B12D_AD35:
    .byte $3C,$9C,$FC,$5C,$BC
B12D_AD3A:
    .byte $01,$01,$01,$02,$02
B12D_AD3F:
    .byte $21,$22,$23,$24,$25
B12D_AD44:
    .byte $18,$06,$06
B12D_AD47:
    .byte $15,$0F,$0F
B12D_AD4A:
    .byte $0F,$18,$15
B12D_AD4D:
    .byte $0C,$15,$18
B12D_AD50:
    .byte $06,$0C,$18
RemoveItem:
; Y = item slot: $0832,Y = 0, blank tiles over the slot, RedrawTimeBar
    LDA #$00                    ; AD53
    STA $0832,Y                 ; AD55
    LDA #$08                    ; AD58
    STA $04                     ; AD5A
    LDA #$04                    ; AD5C
    STA $05                     ; AD5E
    LDA B12D_AD35,Y             ; AD60
    STA $02                     ; AD63
    LDA B12D_AD3A,Y             ; AD65
    STA $03                     ; AD68
    LDA #$02                    ; AD6A
    STA $06                     ; AD6C
    STA $07                     ; AD6E
    JSR QueueScreenBlock        ; AD70
    JSR RedrawTimeBar           ; AD73
    RTS                         ; AD76
RedrawTimeBar:
; redraws the time bar tiles for the time left $081A after an item changed it (old value in $08E3)
    LDA $08E3                   ; AD77
    CMP #$09                    ; AD7A
    BCS B12D_AD9F               ; AD7C
    LDA $081A                   ; AD7E
    CMP #$09                    ; AD81
    BCC B12D_AD9F               ; AD83
    LDA B12D_AD27,Y             ; AD85
    STA $04                     ; AD88
    LDA #$04                    ; AD8A
    STA $05                     ; AD8C
    LDA #$21                    ; AD8E
    STA $02                     ; AD90
    LDA #$01                    ; AD92
    STA $03                     ; AD94
    LDA #$04                    ; AD96
    STA $06                     ; AD98
    STA $07                     ; AD9A
    JSR QueueScreenBlock        ; AD9C
B12D_AD9F:
    LDA #$00                    ; AD9F
    STA $0820                   ; ADA1
    LDA $081A                   ; ADA4
    CMP #$14                    ; ADA7
    BCC B12D_ADB3               ; ADA9
    LDA #$09                    ; ADAB
    STA $08E0                   ; ADAD
    JMP B12D_ADE8               ; ADB0
B12D_ADB3:
    LDA $081A                   ; ADB3
    CLC                         ; ADB6
    ADC #$01                    ; ADB7
    LSR A                       ; ADB9
    STA $08E3                   ; ADBA
    LDA $081A                   ; ADBD
    LSR A                       ; ADC0
    STA $08E0                   ; ADC1
    CMP $08E3                   ; ADC4
    BEQ B12D_ADE8               ; ADC7
    LDY $081A                   ; ADC9
    LDA B12D_ACCD,Y             ; ADCC
    STA $04                     ; ADCF
    LDA #$04                    ; ADD1
    STA $05                     ; ADD3
    LDA B12D_ACE1,Y             ; ADD5
    STA $02                     ; ADD8
    LDA B12D_ACF5,Y             ; ADDA
    STA $03                     ; ADDD
    LDA #$01                    ; ADDF
    STA $06                     ; ADE1
    STA $07                     ; ADE3
    JSR QueueScreenBlock        ; ADE5
B12D_ADE8:
    LDY $08E0                   ; ADE8
    LDA B12D_AD09,Y             ; ADEB
    STA $04                     ; ADEE
    LDA #$04                    ; ADF0
    STA $05                     ; ADF2
    LDA B12D_AD13,Y             ; ADF4
    STA $02                     ; ADF7
    LDA B12D_AD1D,Y             ; ADF9
    STA $03                     ; ADFC
    LDA #$01                    ; ADFE
    STA $06                     ; AE00
    STA $07                     ; AE02
    JSR QueueScreenBlock        ; AE04
    DEC $08E0                   ; AE07
    LDA $08E0                   ; AE0A
    CMP #$FF                    ; AE0D
    BEQ B12D_AE14               ; AE0F
    JMP B12D_ADE8               ; AE11
B12D_AE14:
    RTS                         ; AE14
B12D_AE15:
    RTS                         ; AE15
HandleItemSlot5:
; slot 5 if still held: every 8 frames a random item sprite (table $AD3F) at $E8/$C8; B clears the slot and adds the item's time through AddItem0Time-AddItem4Time (never run in testing)
    LDY #$05                    ; AE16
    LDA $0832,Y                 ; AE18
    BEQ B12D_AE15               ; AE1B
    INC $0838                   ; AE1D
    LDA $0838                   ; AE20
    CMP #$08                    ; AE23
    BCC B12D_AE4B               ; AE25
    JSR RandomNext              ; AE27
    LDA #$00                    ; AE2A
    STA $0838                   ; AE2C
    LDA RandomSeed              ; AE2F
    AND #$07                    ; AE31
    STA $0839                   ; AE33
    CMP #$05                    ; AE36
    BCC B12D_AE42               ; AE38
    LDA $0839                   ; AE3A
    AND #$03                    ; AE3D
    STA $0839                   ; AE3F
B12D_AE42:
    LDY $0839                   ; AE42
    LDA B12D_AD3F,Y             ; AE45
    STA $083A                   ; AE48
B12D_AE4B:
    LDA $083A                   ; AE4B
    LDX #$E8                    ; AE4E
    LDY #$C8                    ; AE50
    JSR DrawSpriteAt            ; AE52
    LDA PadPressed              ; AE55
    AND #$40                    ; AE57
    BEQ B12D_AE15               ; AE59
    LDY #$05                    ; AE5B
    LDA #$00                    ; AE5D
    STA $0832,Y                 ; AE5F
    LDA $081A                   ; AE62
    STA $08E3                   ; AE65
    LDA $0839                   ; AE68
    JSR JumpTableA              ; AE6B
    .word AddItem0Time          ; AE6E
    .word AddItem1Time          ; AE70
    .word AddItem2Time          ; AE72
    .word AddItem3Time          ; AE74
    .word AddItem4Time          ; AE76
AddItem0Time:
; slot 5 with random item 0, B pressed: time left $081A += table $AD44 by baby $0803, RedrawTimeBar
    LDY $0803                   ; AE78
    LDA B12D_AD44,Y             ; AE7B
    CLC                         ; AE7E
    ADC $081A                   ; AE7F
    STA $081A                   ; AE82
    JSR RedrawTimeBar           ; AE85
    RTS                         ; AE88
AddItem1Time:
; the same for item 1 (table $AD47)
    LDY $0803                   ; AE89
    LDA B12D_AD47,Y             ; AE8C
    CLC                         ; AE8F
    ADC $081A                   ; AE90
    STA $081A                   ; AE93
    JSR RedrawTimeBar           ; AE96
    RTS                         ; AE99
AddItem2Time:
; item 2 (table $AD4A)
    LDY $0803                   ; AE9A
    LDA B12D_AD4A,Y             ; AE9D
    CLC                         ; AEA0
    ADC $081A                   ; AEA1
    STA $081A                   ; AEA4
    JSR RedrawTimeBar           ; AEA7
    RTS                         ; AEAA
AddItem3Time:
; item 3 (table $AD4D)
    LDY $0803                   ; AEAB
    LDA B12D_AD4D,Y             ; AEAE
    CLC                         ; AEB1
    ADC $081A                   ; AEB2
    STA $081A                   ; AEB5
    JSR RedrawTimeBar           ; AEB8
    RTS                         ; AEBB
AddItem4Time:
; item 4 (table $AD50)
    LDY $0803                   ; AEBC
    LDA B12D_AD50,Y             ; AEBF
    CLC                         ; AEC2
    ADC $081A                   ; AEC3
    STA $081A                   ; AEC6
    JSR RedrawTimeBar           ; AEC9
    RTS                         ; AECC
    .byte $60
SelectBabyFromPad:
; instruction screen: Left/Right change the baby $0803 (0-2), sound $10, the frame tiles move to the new portrait
    LDA PadPressed              ; AECE
    AND #$02                    ; AED0
    BEQ B12D_AF18               ; AED2
    LDA $0803                   ; AED4
    BEQ B12D_AF18               ; AED7
    LDA #$10                    ; AED9
    STA $05CD                   ; AEDB
    LDY $0803                   ; AEDE
    LDA B12D_AF68,Y             ; AEE1
    STA $02                     ; AEE4
    STA $04                     ; AEE6
    LDA #$02                    ; AEE8
    STA $03                     ; AEEA
    STA $05                     ; AEEC
    LDA #$04                    ; AEEE
    STA $06                     ; AEF0
    STA $07                     ; AEF2
    JSR QueueScreenBlock        ; AEF4
    DEC $0803                   ; AEF7
    LDY $0803                   ; AEFA
    LDA B12D_AF65,Y             ; AEFD
    STA $04                     ; AF00
    LDA #$04                    ; AF02
    STA $05                     ; AF04
    LDA B12D_AF68,Y             ; AF06
    STA $02                     ; AF09
    LDA #$02                    ; AF0B
    STA $03                     ; AF0D
    LDA #$04                    ; AF0F
    STA $06                     ; AF11
    STA $07                     ; AF13
    JSR QueueScreenBlock        ; AF15
B12D_AF18:
    LDA PadPressed              ; AF18
    AND #$01                    ; AF1A
    BEQ B12D_AF64               ; AF1C
    LDA $0803                   ; AF1E
    CMP #$02                    ; AF21
    BEQ B12D_AF64               ; AF23
    LDA #$10                    ; AF25
    STA $05CD                   ; AF27
    LDY $0803                   ; AF2A
    LDA B12D_AF68,Y             ; AF2D
    STA $02                     ; AF30
    STA $04                     ; AF32
    LDA #$02                    ; AF34
    STA $03                     ; AF36
    STA $05                     ; AF38
    LDA #$04                    ; AF3A
    STA $06                     ; AF3C
    STA $07                     ; AF3E
    JSR QueueScreenBlock        ; AF40
    INC $0803                   ; AF43
    LDY $0803                   ; AF46
    LDA B12D_AF65,Y             ; AF49
    STA $04                     ; AF4C
    LDA #$04                    ; AF4E
    STA $05                     ; AF50
    LDA B12D_AF68,Y             ; AF52
    STA $02                     ; AF55
    LDA #$02                    ; AF57
    STA $03                     ; AF59
    LDA #$04                    ; AF5B
    STA $06                     ; AF5D
    STA $07                     ; AF5F
    JSR QueueScreenBlock        ; AF61
B12D_AF64:
    RTS                         ; AF64
B12D_AF65:
    .byte $0C,$10,$14
B12D_AF68:
    .byte $86,$8E,$96
WipeScreenStep:
; covers the screen with tile $041C of the stage screen, 20 tiles per call, from position $0821/$0822 (columns 0 and 31 kept)
    LDA $0821                   ; AF6B
    CLC                         ; AF6E
    ADC #$01                    ; AF6F
    STA $0821                   ; AF71
    STA $02                     ; AF74
    LDA $0822                   ; AF76
    ADC #$00                    ; AF79
    STA $0822                   ; AF7B
    STA $03                     ; AF7E
    JSR GetWipeColumn           ; AF80
    LDA $08E0                   ; AF83
    BEQ WipeScreenStep          ; AF86
    LDA $08E0                   ; AF88
    CMP #$1F                    ; AF8B
    BEQ WipeScreenStep          ; AF8D
    LDA #$1C                    ; AF8F
    STA $04                     ; AF91
    LDA #$04                    ; AF93
    STA $05                     ; AF95
    LDA #$01                    ; AF97
    STA $06                     ; AF99
    STA $07                     ; AF9B
    JSR QueueScreenBlock        ; AF9D
    INC $0823                   ; AFA0
    LDA $0823                   ; AFA3
    CMP #$14                    ; AFA6
    BCC WipeScreenStep          ; AFA8
    LDA #$00                    ; AFAA
    STA $0823                   ; AFAC
    RTS                         ; AFAF
GetWipeColumn:
; $08E0 = $0821 mod 32
    LDA $0821                   ; AFB0
    STA $08E0                   ; AFB3
B12D_AFB6:
    LDA $08E0                   ; AFB6
    CMP #$20                    ; AFB9
    BCC B12D_AFC9               ; AFBB
    LDA $08E0                   ; AFBD
    SEC                         ; AFC0
    SBC #$20                    ; AFC1
    STA $08E0                   ; AFC3
    JMP B12D_AFB6               ; AFC6
B12D_AFC9:
    RTS                         ; AFC9
RevealScreenStep:
; copies one more tile of the stage screen back to the PPU at position $0821/$0822 until it reaches $0200
    LDA $0822                   ; AFCA
    CMP #$02                    ; AFCD
    BCS B12D_AFF3               ; AFCF
    LDA $0821                   ; AFD1
    CLC                         ; AFD4
    ADC #$01                    ; AFD5
    STA $0821                   ; AFD7
    STA $04                     ; AFDA
    STA $02                     ; AFDC
    LDA $0822                   ; AFDE
    ADC #$00                    ; AFE1
    STA $0822                   ; AFE3
    STA $05                     ; AFE6
    STA $03                     ; AFE8
    LDA #$01                    ; AFEA
    STA $06                     ; AFEC
    STA $07                     ; AFEE
    JSR QueueScreenBlock        ; AFF0
B12D_AFF3:
    RTS                         ; AFF3
    .incbin "baserom.bin", $25AFF4, $100C   ; 0% read by CPU
