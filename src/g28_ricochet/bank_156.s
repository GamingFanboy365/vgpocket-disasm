; Ricochet -- bank $156, file $2AC000-$2ADFFF, CPU $C000-$DFFF
; code 4351 bytes, CPU data 2669, graphics 0, untouched 1524
.segment "BANK_156"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $0E,$00,$26,$00,$06,$00,$1C,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$39,$00,$34,$00,$38,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $02,$00,$11,$00,$31,$00,$27,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $36,$00,$20,$00,$15,$00,$17,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $0E,$00,$16,$00,$15,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$06,$00,$27,$00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $11,$00,$31,$00,$17,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $02,$00,$20,$00
LC101:
    .byte $35
LC102:
    .byte $00,$38,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC11D:
    .addr LC133                 ; C11D
; data region $2AC11F-$2AC130 (table): bank 156: brick layout pointer table $C11D read by LoadBrickLayout ($D2F3) with level $0600 * 2; levels 0-9 (CheckBricksLeft $D82F and ItemNextLevel $AED6 end the game at 10)
    .addr LC213                 ; C11F
    .addr LC2F3                 ; C121
    .addr LC3D3                 ; C123
    .addr LC4B3                 ; C125
    .addr LC593                 ; C127
    .addr LC673                 ; C129
    .addr LC753                 ; C12B
    .addr LC833                 ; C12D
    .addr LC913                 ; C12F
    .addr LC9F3                 ; C131
LC133:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$03,$04,$03,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$09,$02,$02,$03,$02,$02,$09,$02,$02,$03,$02,$02,$09,$00,$00
    .byte $00,$01,$01,$03,$01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$00,$00
    .byte $00,$04,$03,$04,$04,$04,$04,$03,$04,$04,$04,$04,$03,$04,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC213:
; data region $2AC213-$2AC2E2 (table): bank 156: brick layout of level 1 at $C213 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC21D:
    .byte $00
LC21E:
    .byte $00,$00,$00,$00,$00,$00,$02,$02,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$02,$02,$00,$00,$00,$03,$03,$02,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$03,$03,$00,$00,$00,$03,$01,$03,$02,$00,$00,$00,$00,$00,$02
    .byte $03,$01,$03,$00,$00,$00,$03,$03,$01,$03,$02,$00,$00,$00,$02,$03
    .byte $01,$03,$03,$00,$00,$00,$02,$03,$03,$01,$03,$02,$02,$02,$03,$01
    .byte $03,$03,$02,$00,$00,$00,$02,$01,$03,$03,$01,$03,$03,$03,$01,$03
    .byte $03,$01,$02,$00,$00,$00,$00,$02,$02,$03,$03,$03,$03,$03,$03,$03
    .byte $02,$02,$00,$00,$00,$00,$00,$00,$02,$01,$03,$03,$03,$03,$03,$01
    .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$02,$08,$03,$03,$03,$08,$02
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01,$02,$01,$02,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$02,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00
LC2F3:
; data region $2AC2F3-$2AC3C2 (table): bank 156: brick layout of level 2 at $C2F3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$08,$03,$03,$04,$04,$00,$04,$04,$03,$03,$08,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$03,$04,$00,$04,$03,$03,$03,$03,$04,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC3D3:
; data region $2AC3D3-$2AC4A2 (table): bank 156: brick layout of level 3 at $C3D3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$01,$03,$03,$03,$01,$01,$01,$01,$01,$03,$03,$03,$01,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$04,$03,$03,$03,$04,$04,$04,$04,$04,$03,$03,$03,$04,$00,$00
    .byte $00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$00
    .byte $00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $03,$00,$03,$01,$01,$03,$03,$03,$03,$03,$01,$01,$03,$00,$03,$00
    .byte $00,$03,$00,$03,$01,$01,$03,$03,$03,$01,$01,$03,$00,$03,$00,$00
    .byte $03,$00,$03,$00,$03,$01,$01,$03,$01,$01,$03,$00,$03,$00,$03,$00
    .byte $00,$03,$00,$03,$01,$01,$08,$01,$08,$01,$01,$03,$00,$03,$00,$00
    .byte $00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC4B3:
; data region $2AC4B3-$2AC582 (table): bank 156: brick layout of level 4 at $C4B3 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00
    .byte $02,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$02,$00
    .byte $01,$02,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$01,$00
    .byte $03,$01,$02,$03,$00,$00,$00,$00,$00,$00,$00,$03,$02,$01,$03,$00
    .byte $01,$03,$01,$02,$02,$00,$00,$00,$00,$00,$02,$02,$01,$03,$01,$00
    .byte $01,$01,$03,$01,$02,$02,$00,$00,$00,$02,$02,$02,$03,$01,$01,$00
    .byte $01,$01,$01,$03,$01,$02,$03,$00,$03,$02,$03,$03,$01,$01,$01,$00
    .byte $01,$08,$08,$08,$03,$01,$02,$02,$02,$01,$03,$08,$08,$08,$01,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$02,$01,$01,$01,$01,$01,$01,$01,$00
    .byte $03,$03,$03,$03,$03,$03,$01,$01,$01,$03,$03,$03,$03,$03,$03,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC593:
; data region $2AC593-$2AC662 (table): bank 156: brick layout of level 5 at $C593 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $03,$04,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$05,$05,$05,$05,$05,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$01,$03,$03,$03,$03,$03,$01,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$01,$03,$03,$03,$03,$03,$01,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$08,$03,$03,$03,$03,$03,$08,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$08,$03,$03,$03,$03,$03,$08,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00,$04,$03,$00
    .byte $03,$04,$00,$04,$05,$05,$05,$05,$05,$05,$05,$04,$00,$04,$03,$00
    .byte $04,$04,$00,$04,$04,$05,$05,$05,$05,$05,$04,$04,$00,$04,$04,$00
    .byte $05,$05,$00,$04,$04,$00,$00,$00,$00,$00,$04,$04,$00,$05,$05,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC673:
; data region $2AC673-$2AC742 (table): bank 156: brick layout of level 6 at $C673 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$00
    .byte $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$00
    .byte $04,$04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$04,$00
    .byte $03,$04,$04,$01,$00,$00,$00,$00,$00,$00,$00,$01,$04,$04,$03,$00
    .byte $03,$03,$04,$04,$01,$01,$01,$01,$01,$01,$01,$04,$04,$03,$03,$00
    .byte $03,$03,$04,$04,$05,$01,$01,$01,$01,$01,$05,$04,$04,$03,$03,$00
    .byte $03,$04,$04,$05,$01,$05,$01,$01,$01,$05,$01,$05,$04,$04,$03,$00
    .byte $04,$04,$05,$01,$00,$01,$05,$00,$05,$01,$00,$01,$05,$04,$04,$00
    .byte $04,$05,$01,$00,$00,$00,$01,$05,$01,$00,$00,$00,$04,$05,$01,$00
    .byte $05,$00,$05,$01,$00,$01,$05,$00,$05,$01,$00,$01,$05,$00,$05,$00
    .byte $00,$01,$00,$05,$00,$05,$00,$01,$00,$05,$00,$05,$00,$01,$00,$00
    .byte $05,$00,$05,$00,$00,$00,$05,$00,$05,$00,$00,$00,$05,$00,$05,$00
    .byte $00,$05,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$05,$00,$00
LC753:
; data region $2AC753-$2AC822 (table): bank 156: brick layout of level 7 at $C753 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00
    .byte $00,$00,$02,$03,$02,$02,$02,$02,$02,$02,$02,$03,$02,$00,$00,$00
    .byte $00,$00,$02,$08,$02,$02,$02,$02,$02,$02,$02,$08,$02,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$03,$08,$03,$03,$01,$08,$01,$08,$01,$03,$03,$08,$03,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$00
    .byte $04,$03,$04,$04,$03,$04,$04,$03,$04,$04,$03,$04,$04,$03,$04,$00
    .byte $05,$08,$05,$05,$08,$05,$05,$08,$05,$05,$08,$05,$05,$08,$05,$00
LC833:
; data region $2AC833-$2AC902 (table): bank 156: brick layout of level 8 at $C833 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$08,$02,$02,$02,$05,$02,$08,$02,$05,$02,$02,$02,$08,$00,$00
    .byte $00,$02,$02,$02,$02,$05,$02,$02,$02,$05,$02,$02,$02,$02,$00,$00
    .byte $00,$03,$03,$03,$03,$03,$02,$02,$02,$03,$03,$03,$03,$03,$00,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$02,$03,$02,$02,$03,$02,$03,$02,$03,$02,$02,$03,$02,$00,$00
    .byte $05,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$05,$00
    .byte $00,$02,$02,$02,$02,$03,$02,$02,$02,$03,$02,$02,$02,$02,$00,$00
    .byte $00,$02,$02,$02,$05,$03,$02,$02,$02,$03,$05,$02,$02,$02,$00,$00
    .byte $00,$08,$02,$02,$05,$05,$02,$08,$02,$05,$05,$02,$02,$08,$00,$00
    .byte $00,$05,$05,$02,$02,$05,$05,$05,$05,$05,$02,$02,$05,$05,$00,$00
    .byte $05,$05,$05,$02,$02,$02,$05,$05,$05,$02,$02,$02,$05,$05,$05,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC913:
; data region $2AC913-$2AC9E2 (table): bank 156: brick layout of level 9 at $C913 (pointer table $C11D): LoadBrickLayout copies $060D = $D0 bytes (set at $CBCF) into $0800
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$01,$01,$01,$01,$03,$03,$03,$01,$01,$01,$01,$00,$00,$00
    .byte $00,$01,$02,$02,$02,$02,$01,$01,$01,$02,$02,$02,$02,$01,$00,$00
    .byte $01,$02,$02,$02,$02,$04,$01,$01,$01,$04,$02,$02,$02,$02,$01,$00
    .byte $01,$02,$02,$02,$04,$01,$03,$03,$03,$01,$04,$02,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $01,$02,$02,$08,$01,$03,$03,$03,$03,$03,$01,$08,$02,$02,$01,$00
    .byte $05,$02,$02,$02,$02,$01,$03,$03,$03,$01,$02,$02,$02,$02,$05,$00
    .byte $00,$05,$02,$02,$02,$02,$01,$01,$01,$02,$02,$02,$02,$05,$00,$00
    .byte $00,$00,$05,$02,$02,$02,$08,$05,$08,$02,$02,$02,$05,$00,$00,$00
    .byte $00,$00,$00,$05,$05,$05,$05,$05,$05,$05,$05,$05,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
LC9F3:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$03,$01,$01,$01,$01,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$03,$01,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $65,$45,$74,$89,$6E,$78,$6D,$66,$8A,$7F,$68,$59,$78,$8B,$74,$80
    .byte $6D,$75,$93,$93
RunGame:
; called from the main loop: maps bank 5 at $A000, InitGame, intro screen, then loops PlayLevel and the message screens; returns when $06BE is set
    LDA #$40                    ; CAE7
    STA Reg2010_Shadow          ; CAE9
    LDA #$05                    ; CAEB
    STA AddrA000Bank            ; CAED
    JSR MapRomA000              ; CAEF
    JSR InitGame                ; CAF2
    JSR ShowIntroScreen         ; CAF5
LCAF8:
    JSR PlayLevel               ; CAF8
    JSR ShowLevelClearScreen    ; CAFB
    JSR ShowBallLostScreen      ; CAFE
    JSR ShowGameCompleteScreen  ; CB01
    JSR ShowGameOverScreen      ; CB04
    LDA $06EE                   ; CB07
    CMP #$01                    ; CB0A
    BNE LCB16                   ; CB0C
    LDA #$00                    ; CB0E
    STA $06EE                   ; CB10
    JMP LCB32                   ; CB13
LCB16:
    LDA #$00                    ; CB16
    STA $06EE                   ; CB18
    LDA $06BE                   ; CB1B
    CMP #$01                    ; CB1E
    BNE LCB2A                   ; CB20
    LDA #$00                    ; CB22
    STA $06BE                   ; CB24
    JMP LCB32                   ; CB27
LCB2A:
    LDA #$00                    ; CB2A
    STA $06BE                   ; CB2C
    JMP LCAF8                   ; CB2F
LCB32:
    RTS                         ; CB32
InitGame:
; clears $0600-$06FE, balls $069B = 3, start values for ball X/Y $061A/$061B
    LDA #$00                    ; CB33
    TAY                         ; CB35
LCB36:
    LDA #$00                    ; CB36
    STA $0600,Y                 ; CB38
    INY                         ; CB3B
    TYA                         ; CB3C
    CMP #$FF                    ; CB3D
    BCC LCB36                   ; CB3F
    LDA #$01                    ; CB41
    STA $0691                   ; CB43
    LDA #$03                    ; CB46
    STA $069B                   ; CB48
    LDA #$06                    ; CB4B
    STA $0680                   ; CB4D
    STA $0682                   ; CB50
    LDA #$01                    ; CB53
    STA $06A4                   ; CB55
    LDA #$01                    ; CB58
    STA $06A5                   ; CB5A
    LDA #$00                    ; CB5D
    STA $06DA                   ; CB5F
    STA $06DC                   ; CB62
    LDA #$80                    ; CB65
    STA $06DE                   ; CB67
    STA $06E2                   ; CB6A
    LDA #$80                    ; CB6D
    STA $06E0                   ; CB6F
    STA $06E3                   ; CB72
    LDA #$60                    ; CB75
    STA $06E4                   ; CB77
    STA $06E5                   ; CB7A
    LDA #$10                    ; CB7D
    STA $0615                   ; CB7F
    LDA #$04                    ; CB82
    STA $0619                   ; CB84
    LDA #$83                    ; CB87
    STA $061A                   ; CB89
    LDA #$BD                    ; CB8C
    STA $061B                   ; CB8E
    LDA #$01                    ; CB91
    STA $061C                   ; CB93
    LDA #$01                    ; CB96
    STA $061D                   ; CB98
    LDA #$04                    ; CB9B
    STA $0626                   ; CB9D
    LDA #$02                    ; CBA0
    STA $0616                   ; CBA2
    LDA #$08                    ; CBA5
    STA $062B                   ; CBA7
    LDA #$30                    ; CBAA
    STA $062D                   ; CBAC
    LDA #$C1                    ; CBAF
    STA $0606                   ; CBB1
    LDA #$00                    ; CBB4
    STA $0607                   ; CBB6
    LDA #$02                    ; CBB9
    STA $0604                   ; CBBB
    LDA #$01                    ; CBBE
    STA $0605                   ; CBC0
    LDA #$01                    ; CBC3
    STA $060C                   ; CBC5
    LDA #$02                    ; CBC8
    STA $060A                   ; CBCA
    LDA #$D0                    ; CBCD
    STA $060D                   ; CBCF
    LDA #$10                    ; CBD2
    STA $060E                   ; CBD4
    LDA #$01                    ; CBD7
    STA $0610                   ; CBD9
    LDA #$80                    ; CBDC
    STA $0613                   ; CBDE
    LDA #$C0                    ; CBE1
    STA $0614                   ; CBE3
    LDA #$18                    ; CBE6
    STA $06BC                   ; CBE8
    LDA #$0C                    ; CBEB
    STA $06BD                   ; CBED
    LDA #$10                    ; CBF0
    STA $06C3                   ; CBF2
    LDA #$01                    ; CBF5
    STA $06C6                   ; CBF7
    LDA #$02                    ; CBFA
    STA $069A                   ; CBFC
    LDA #$03                    ; CBFF
    STA $06CC                   ; CC01
    LDA #$C0                    ; CC04
    STA $06D0                   ; CC06
    LDA #$E0                    ; CC09
    STA $06D1                   ; CC0B
    LDA #$01                    ; CC0E
    STA $06C5                   ; CC10
    LDA #$00                    ; CC13
    STA $0600                   ; CC15
    RTS                         ; CC18
ShowIntroScreen:
; loads stage 1 and its palette, sound $11, then the letter-by-letter text writer in bank 155
    LDA #$00                    ; CC19
    STA $58                     ; CC1B
    LDA #$00                    ; CC1D
    STA $59                     ; CC1F
    LDA #$01                    ; CC21
    JSR LoadStageNumber         ; CC23
    LDA #$04                    ; CC26
    STA Addr8000Bank            ; CC28
    JSR MapRom8000              ; CC2A
    LDA #$00                    ; CC2D
    STA $00                     ; CC2F
    LDA #$00                    ; CC31
    STA $01                     ; CC33
    LDA #$0C                    ; CC35
    STA $B2                     ; CC37
    JSR SetSpriteChrBanks       ; CC39
    LDA #$69                    ; CC3C
    STA $04                     ; CC3E
    LDA #$86                    ; CC40
    STA $05                     ; CC42
    JSR LoadPaletteBlocks       ; CC44
    JSR ScreenOn                ; CC47
    JSR JmpClrACTFun            ; CC4A
    JSR JmpReadPadsTwice        ; CC4D
    LDA #$04                    ; CC50
    STA Addr8000Bank            ; CC52
    JSR MapRom8000              ; CC54
    LDA #$11                    ; CC57
    STA $05CD                   ; CC59
    JSR ShowLevelText           ; CC5C
    INC $068C                   ; CC5F
    JSR EndFrame                ; CC62
    JSR ScreenOff               ; CC65
    RTS                         ; CC68
PlayLevel:
; loads stage 0, then per frame: ball count, paddle, ball, item, bricks; loops until $06D8 is set
    JSR EndFrame                ; CC69
    LDA #$00                    ; CC6C
    STA $06D8                   ; CC6E
    LDA #$FE                    ; CC71
    STA $05CD                   ; CC73
    LDA #$00                    ; CC76
    STA $58                     ; CC78
    LDA #$00                    ; CC7A
    STA $59                     ; CC7C
    LDA #$00                    ; CC7E
    JSR LoadStageNumber         ; CC80
    LDA #$04                    ; CC83
    STA Addr8000Bank            ; CC85
    JSR MapRom8000              ; CC87
    LDA #$00                    ; CC8A
    STA $00                     ; CC8C
    LDA #$00                    ; CC8E
    STA $01                     ; CC90
    LDA #$0C                    ; CC92
    STA $B2                     ; CC94
    JSR SetSpriteChrBanks       ; CC96
    LDA #$69                    ; CC99
    STA $04                     ; CC9B
    LDA #$86                    ; CC9D
    STA $05                     ; CC9F
    JSR LoadPaletteBlocks       ; CCA1
    JSR ScreenOn                ; CCA4
LCCA7:
    JSR JmpClrACTFun            ; CCA7
    JSR JmpReadPadsTwice        ; CCAA
    LDA #$04                    ; CCAD
    STA Addr8000Bank            ; CCAF
    JSR MapRom8000              ; CCB1
    LDA $06A4                   ; CCB4
    CMP #$01                    ; CCB7
    BNE LCCC3                   ; CCB9
    JSR FillTopRowsWithBlock    ; CCBB
    LDA #$00                    ; CCBE
    STA $06A4                   ; CCC0
LCCC3:
    JSR DrawBallCount           ; CCC3
    JSR DrawLevelNumber         ; CCC6
    LDA $060C                   ; CCC9
    CMP #$01                    ; CCCC
    BEQ LCCD3                   ; CCCE
    JMP LCCDE                   ; CCD0
LCCD3:
    LDA #$00                    ; CCD3
    STA $060C                   ; CCD5
    JSR DrawScore               ; CCD8
    JSR LoadBrickLayout         ; CCDB
LCCDE:
    JSR CheckLaunchButton       ; CCDE
    LDA $0621                   ; CCE1
    CMP #$01                    ; CCE4
    BNE LCCEE                   ; CCE6
    JSR CallMoveBall            ; CCE8
    JSR RearmPaddleBounce       ; CCEB
LCCEE:
    JSR PauseGame               ; CCEE
    JSR DrawPaddle              ; CCF1
    JSR DrawBall                ; CCF4
    JSR UpdatePaddle            ; CCF7
    JSR MoveItem                ; CCFA
    JSR CyclePalette            ; CCFD
    JSR CheckBricksLeft         ; CD00
    JSR DrawScore               ; CD03
    LDA $06D8                   ; CD06
    BNE LCD14                   ; CD09
    INC $068C                   ; CD0B
    JSR EndFrame                ; CD0E
    JMP LCCA7                   ; CD11
LCD14:
    JSR JmpClrACTFun            ; CD14
    JSR EndFrame                ; CD17
    JSR ScreenOff               ; CD1A
    RTS                         ; CD1D
SwapPaletteBytes:
; exchanges palette buffer bytes $0401 and $0402
    LDA $0401                   ; CD1E
    STA $060F                   ; CD21
    LDA $0402                   ; CD24
    STA $0401                   ; CD27
    LDA $060F                   ; CD2A
    STA $0402                   ; CD2D
    RTS                         ; CD30
    .byte $60
ShowLevelClearScreen:
; when $06B2 is set: ResetGameVars, stage 1, RunLevelClearText
    LDA $06B2                   ; CD32
    BEQ LCD60                   ; CD35
    JSR JmpClrACTFun            ; CD37
    JSR EndFrame                ; CD3A
    LDA #$00                    ; CD3D
    STA $0627                   ; CD3F
    JSR ResetGameVars           ; CD42
    LDA #$00                    ; CD45
    STA $06B2                   ; CD47
    LDA #$00                    ; CD4A
    STA $58                     ; CD4C
    LDA #$00                    ; CD4E
    STA $59                     ; CD50
    LDA #$01                    ; CD52
    JSR LoadStageNumber         ; CD54
    JSR ScreenOn                ; CD57
    JSR RunLevelClearText       ; CD5A
    JSR ScreenOff               ; CD5D
LCD60:
    RTS                         ; CD60
ShowGameOverScreen:
; when $06BE is set (ball lost with none left): stage 1, RunGameOverText
    LDA $06BE                   ; CD61
    BEQ LCD82                   ; CD64
    JSR JmpClrACTFun            ; CD66
    JSR EndFrame                ; CD69
    LDA #$00                    ; CD6C
    STA $58                     ; CD6E
    LDA #$00                    ; CD70
    STA $59                     ; CD72
    LDA #$01                    ; CD74
    JSR LoadStageNumber         ; CD76
    JSR ScreenOn                ; CD79
    JSR RunGameOverText         ; CD7C
    JSR ScreenOff               ; CD7F
LCD82:
    RTS                         ; CD82
ShowBallLostScreen:
; when $06EF is set (ball lost): ResetGameVars, stage 1, RunBallLostText
    LDA $06EF                   ; CD83
    BEQ LCDB1                   ; CD86
    JSR JmpClrACTFun            ; CD88
    JSR EndFrame                ; CD8B
    JSR ResetGameVars           ; CD8E
    LDA #$00                    ; CD91
    STA $06EF                   ; CD93
    LDA #$00                    ; CD96
    STA $58                     ; CD98
    LDA #$00                    ; CD9A
    STA $59                     ; CD9C
    LDA #$01                    ; CD9E
    JSR LoadStageNumber         ; CDA0
    JSR ScreenOn                ; CDA3
    JSR RunBallLostText         ; CDA6
    LDA #$00                    ; CDA9
    STA $06AF                   ; CDAB
    JSR ScreenOff               ; CDAE
LCDB1:
    RTS                         ; CDB1
ShowGameCompleteScreen:
; when $06EE is set (bricks cleared with the level count reaching 10): stage 1, RunGameCompleteText each frame until A or B
    LDA $06EE                   ; CDB2
    BEQ LCDE8                   ; CDB5
    JSR JmpClrACTFun            ; CDB7
    JSR EndFrame                ; CDBA
    JSR ResetGameVars           ; CDBD
    LDA #$00                    ; CDC0
    STA $58                     ; CDC2
    LDA #$00                    ; CDC4
    STA $59                     ; CDC6
    LDA #$01                    ; CDC8
    JSR LoadStageNumber         ; CDCA
    JSR ScreenOn                ; CDCD
LCDD0:
    JSR JmpClrACTFun            ; CDD0
    JSR JmpReadPadsTwice        ; CDD3
    JSR RunGameCompleteText     ; CDD6
    JSR EndFrame                ; CDD9
    LDA PadPressed              ; CDDC
    AND #$C0                    ; CDDE
    BNE LCDE5                   ; CDE0
    JMP LCDD0                   ; CDE2
LCDE5:
    JSR ScreenOff               ; CDE5
LCDE8:
    RTS                         ; CDE8
CheckBallHitsBrick:
; ball cell -> brick type in $0601, 12-entry jump table by brick type, then the item spawn check
    LDA #$00                    ; CDE9
    STA $063E                   ; CDEB
    STA $0601                   ; CDEE
    STA $064A                   ; CDF1
    STA $0645                   ; CDF4
    STA $0646                   ; CDF7
    STA $0647                   ; CDFA
    STA $0648                   ; CDFD
    LDA #$C1                    ; CE00
    STA $0606                   ; CE02
    LDA #$00                    ; CE05
    STA $0607                   ; CE07
    STA $063A                   ; CE0A
    STA $063B                   ; CE0D
    JSR CheckBallInBrickArea    ; CE10
    LDA $064A                   ; CE13
    CMP #$01                    ; CE16
    BNE LCE58                   ; CE18
    JSR BallToBrickCell         ; CE1A
    JSR BrickCellToScreen       ; CE1D
    JSR FindHitBrick            ; CE20
    LDA $0601                   ; CE23
    CMP #$00                    ; CE26
    BNE LCE2D                   ; CE28
    JMP LCE58                   ; CE2A
LCE2D:
    LDA #$02                    ; CE2D
    STA $0604                   ; CE2F
    LDA #$01                    ; CE32
    STA $0605                   ; CE34
    LDA $0601                   ; CE37
    JSR JumpTableA              ; CE3A
    .word HitEmptyCell          ; CE3D
    .word BreakBrickType1       ; CE3F
    .word BreakBrickType2       ; CE41
    .word BreakBrickType3       ; CE43
    .word BreakBrickType4       ; CE45
    .word HitBrickType5         ; CE47
    .word HitBrickType6         ; CE49
    .word BreakBrick            ; CE4B
    .word HitBrickType8         ; CE4D
    .word HitBrickType9         ; CE4F
    .word HitBrickType10        ; CE51
    .word HitBrickType11        ; CE53
CheckBallHitsBrickEnd:
; the tail of CheckBallHitsBrick that the brick-type handlers jump to (HitEmptyCell $D428 and others): CheckItemSpawn, RTS
    JSR CheckItemSpawn          ; CE55
LCE58:
    RTS                         ; CE58
CheckBallInBrickArea:
; $064A = 1 when ball Y is in $20-$AF and X in $08-$F8
    LDA $061B                   ; CE59
    CMP #$20                    ; CE5C
    BCS LCE63                   ; CE5E
    JMP LCE97                   ; CE60
LCE63:
    LDA $061B                   ; CE63
    CMP #$AF                    ; CE66
    BEQ LCE74                   ; CE68
    LDA $061B                   ; CE6A
    CMP #$AF                    ; CE6D
    BCC LCE74                   ; CE6F
    JMP LCE97                   ; CE71
LCE74:
    LDA $061A                   ; CE74
    CMP #$08                    ; CE77
    BCS LCE7E                   ; CE79
    JMP LCE97                   ; CE7B
LCE7E:
    LDA $061A                   ; CE7E
    CMP #$F8                    ; CE81
    BEQ LCE8F                   ; CE83
    LDA $061A                   ; CE85
    CMP #$F8                    ; CE88
    BCC LCE8F                   ; CE8A
    JMP LCE97                   ; CE8C
LCE8F:
    LDA #$01                    ; CE8F
    STA $064A                   ; CE91
    JMP LCE9C                   ; CE94
LCE97:
    LDA #$00                    ; CE97
    STA $064A                   ; CE99
LCE9C:
    RTS                         ; CE9C
BallToBrickCell:
; ($061A - $062B) / 16 and ($061B - $062D) / 8 into $064B/$064C
    LDA $061A                   ; CE9D
    SEC                         ; CEA0
    SBC $062B                   ; CEA1
    STA $0645                   ; CEA4
    LDA #$00                    ; CEA7
    STA $0646                   ; CEA9
    LDA $061B                   ; CEAC
    SEC                         ; CEAF
    SBC $062D                   ; CEB0
    STA $0647                   ; CEB3
    LDA #$00                    ; CEB6
    STA $0648                   ; CEB8
    LDA #$10                    ; CEBB
    STA $060A                   ; CEBD
    LDA #$00                    ; CEC0
    STA $060B                   ; CEC2
    LDA #$00                    ; CEC5
    STA $062F                   ; CEC7
    LDY #$10                    ; CECA
    CLC                         ; CECC
    ROL $0645                   ; CECD
    ROL $0646                   ; CED0
LCED3:
    ROL $062F                   ; CED3
    BCS LCEE0                   ; CED6
    LDA $062F                   ; CED8
    CMP $060A                   ; CEDB
    BCC LCEEA                   ; CEDE
LCEE0:
    LDA $062F                   ; CEE0
    SBC $060A                   ; CEE3
    STA $062F                   ; CEE6
    SEC                         ; CEE9
LCEEA:
    ROL $0645                   ; CEEA
    ROL $0646                   ; CEED
    DEY                         ; CEF0
    BNE LCED3                   ; CEF1
    LDA #$08                    ; CEF3
    STA $060A                   ; CEF5
    LDA #$00                    ; CEF8
    STA $060B                   ; CEFA
    LDA #$00                    ; CEFD
    STA $0631                   ; CEFF
    LDY #$10                    ; CF02
    CLC                         ; CF04
    ROL $0647                   ; CF05
    ROL $0648                   ; CF08
LCF0B:
    ROL $0631                   ; CF0B
    BCS LCF18                   ; CF0E
    LDA $0631                   ; CF10
    CMP $060A                   ; CF13
    BCC LCF22                   ; CF16
LCF18:
    LDA $0631                   ; CF18
    SBC $060A                   ; CF1B
    STA $0631                   ; CF1E
    SEC                         ; CF21
LCF22:
    ROL $0647                   ; CF22
    ROL $0648                   ; CF25
    DEY                         ; CF28
    BNE LCF0B                   ; CF29
    LDA $0645                   ; CF2B
    STA $064B                   ; CF2E
    LDA $0647                   ; CF31
    STA $064C                   ; CF34
    RTS                         ; CF37
BrickCellToScreen:
; cell index $063E, pixel position $064D/$064E and VRAM address $0606/$0607 of the brick
    LDA $062B                   ; CF38
    STA $064D                   ; CF3B
    LDA $062D                   ; CF3E
    STA $064E                   ; CF41
    LDA $064C                   ; CF44
    STA $063E                   ; CF47
    ASL A                       ; CF4A
    ASL A                       ; CF4B
    ASL A                       ; CF4C
    ASL A                       ; CF4D
    CLC                         ; CF4E
    ADC $064B                   ; CF4F
    STA $063E                   ; CF52
    STA $064F                   ; CF55
    LDA $064B                   ; CF58
    CMP #$00                    ; CF5B
    BEQ LCF92                   ; CF5D
LCF5F:
    LDA $064D                   ; CF5F
    CLC                         ; CF62
    ADC #$10                    ; CF63
    STA $064D                   ; CF65
    STA $0675                   ; CF68
    LDA #$02                    ; CF6B
    STA $060A                   ; CF6D
    LDA #$00                    ; CF70
    STA $060B                   ; CF72
    LDA $0606                   ; CF75
    CLC                         ; CF78
    ADC $060A                   ; CF79
    STA $0606                   ; CF7C
    LDA $0607                   ; CF7F
    ADC $060B                   ; CF82
    STA $0607                   ; CF85
    DEC $064B                   ; CF88
    LDA $064B                   ; CF8B
    CMP #$00                    ; CF8E
    BNE LCF5F                   ; CF90
LCF92:
    LDA $064C                   ; CF92
    CMP #$00                    ; CF95
    BEQ LCFCC                   ; CF97
LCF99:
    LDA $064E                   ; CF99
    CLC                         ; CF9C
    ADC #$08                    ; CF9D
    STA $064E                   ; CF9F
    STA $0676                   ; CFA2
    LDA #$20                    ; CFA5
    STA $060A                   ; CFA7
    LDA #$00                    ; CFAA
    STA $060B                   ; CFAC
    LDA $0606                   ; CFAF
    CLC                         ; CFB2
    ADC $060A                   ; CFB3
    STA $0606                   ; CFB6
    LDA $0607                   ; CFB9
    ADC $060B                   ; CFBC
    STA $0607                   ; CFBF
    DEC $064C                   ; CFC2
    LDA $064C                   ; CFC5
    CMP #$00                    ; CFC8
    BNE LCF99                   ; CFCA
LCFCC:
    LDY $063E                   ; CFCC
    LDA EVTType,Y               ; CFCF
    STA $0601                   ; CFD2
    LDA #$00                    ; CFD5
    STA $0631                   ; CFD7
    STA $062F                   ; CFDA
    RTS                         ; CFDD
CheckBallSideWalls:
; sets ball direction $061E when ball X minus/plus $0626 passes $08 or $F8
    JSR SetPaddleBox            ; CFDE
    LDA $061A                   ; CFE1
    SBC $0626                   ; CFE4
    STA $0624                   ; CFE7
    LDA $0624                   ; CFEA
    CMP #$08                    ; CFED
    BCS LD008                   ; CFEF
    LDA $0620                   ; CFF1
    CMP #$00                    ; CFF4
    BNE LD000                   ; CFF6
    LDA #$03                    ; CFF8
    STA $061E                   ; CFFA
    JMP LD113                   ; CFFD
LD000:
    LDA #$00                    ; D000
    STA $061E                   ; D002
    JMP LD113                   ; D005
LD008:
    LDA $061A                   ; D008
    CLC                         ; D00B
    ADC $0626                   ; D00C
    STA $0624                   ; D00F
    LDA $0624                   ; D012
    CMP #$F8                    ; D015
    BCC LD030                   ; D017
    LDA $0620                   ; D019
    CMP #$00                    ; D01C
    BNE LD028                   ; D01E
    LDA #$02                    ; D020
    STA $061E                   ; D022
    JMP LD113                   ; D025
LD028:
    LDA #$01                    ; D028
    STA $061E                   ; D02A
    JMP LD113                   ; D02D
LD030:
    LDA $061B                   ; D030
    SBC $0626                   ; D033
    STA $0625                   ; D036
    LDA $0625                   ; D039
    CMP #$16                    ; D03C
    BCS LD057                   ; D03E
    LDA $061F                   ; D040
    CMP #$00                    ; D043
    BNE LD04F                   ; D045
    LDA #$03                    ; D047
    STA $061E                   ; D049
    JMP LD113                   ; D04C
LD04F:
    LDA #$02                    ; D04F
    STA $061E                   ; D051
    JMP LD113                   ; D054
LD057:
    LDA $061B                   ; D057
    CLC                         ; D05A
    ADC $0626                   ; D05B
    STA $0625                   ; D05E
    LDA $0625                   ; D061
    SEC                         ; D064
    SBC #$02                    ; D065
    CMP $0697                   ; D067
    BCS LD06F                   ; D06A
    JMP LD113                   ; D06C
LD06F:
    LDA $0625                   ; D06F
    CLC                         ; D072
    ADC #$02                    ; D073
    CMP $0698                   ; D075
    BEQ LD091                   ; D078
    LDA $0625                   ; D07A
    CMP $0698                   ; D07D
    BCC LD091                   ; D080
    DEC $0625                   ; D082
    LDA $061B                   ; D085
    SEC                         ; D088
    SBC $0626                   ; D089
    CMP $0625                   ; D08C
    BCS LD06F                   ; D08F
LD091:
    LDA $061A                   ; D091
    SEC                         ; D094
    SBC $0626                   ; D095
    STA $06D5                   ; D098
    LDA $06D5                   ; D09B
    CMP $0696                   ; D09E
    BEQ LD0CB                   ; D0A1
    LDA $06D5                   ; D0A3
    CMP $0696                   ; D0A6
    BCS LD0D9                   ; D0A9
LD0AB:
    LDA $06D5                   ; D0AB
    CMP $0695                   ; D0AE
    BCS LD0CB                   ; D0B1
    LDA $06D5                   ; D0B3
    CLC                         ; D0B6
    ADC #$01                    ; D0B7
    STA $06D5                   ; D0B9
    LDA $061A                   ; D0BC
    CLC                         ; D0BF
    ADC $0626                   ; D0C0
    CMP $06D5                   ; D0C3
    BCS LD0AB                   ; D0C6
    JMP LD0D9                   ; D0C8
LD0CB:
    JSR BounceBallOffPaddle     ; D0CB
    LDA #$01                    ; D0CE
    STA $0643                   ; D0D0
    STA $06CE                   ; D0D3
    JMP LD113                   ; D0D6
LD0D9:
    LDA $0625                   ; D0D9
    CMP #$C4                    ; D0DC
    BCS LD0E3                   ; D0DE
    JMP LD113                   ; D0E0
LD0E3:
    LDA #$01                    ; D0E3
    STA $0627                   ; D0E5
    LDA $069B                   ; D0E8
    CMP #$00                    ; D0EB
    BEQ LD104                   ; D0ED
    DEC $069B                   ; D0EF
    LDA #$01                    ; D0F2
    STA $06EF                   ; D0F4
    LDA #$01                    ; D0F7
    STA $06D8                   ; D0F9
    LDA #$00                    ; D0FC
    STA $06AF                   ; D0FE
    JMP LD113                   ; D101
LD104:
    LDA #$01                    ; D104
    STA $06BE                   ; D106
    LDA #$01                    ; D109
    STA $06D8                   ; D10B
    LDA #$00                    ; D10E
    STA $06AF                   ; D110
LD113:
    RTS                         ; D113
CheckLaunchButton:
; A held: $0621 = 1 (ball released from the paddle)
    LDA PadHeld                 ; D114
    AND #$80                    ; D116
    BEQ LD11F                   ; D118
    LDA #$01                    ; D11A
    STA $0621                   ; D11C
LD11F:
    RTS                         ; D11F
UpdatePaddle:
; d-pad left/right moves paddle X $0613 by $0619 within the walls; carries the ball while $0621 = 0
    JSR SetPaddleBox            ; D120
    LDA PadHeld                 ; D123
    AND #$02                    ; D125
    BEQ LD165                   ; D127
    LDA $0695                   ; D129
    CMP #$0A                    ; D12C
    BCC LD153                   ; D12E
    LDA $0695                   ; D130
    CMP #$0A                    ; D133
    BEQ LD153                   ; D135
    LDA $0613                   ; D137
    SBC $0619                   ; D13A
    STA $0613                   ; D13D
    LDA $0621                   ; D140
    CMP #$00                    ; D143
    BNE LD150                   ; D145
    LDA $061A                   ; D147
    SBC $0619                   ; D14A
    STA $061A                   ; D14D
LD150:
    JMP LD19F                   ; D150
LD153:
    LDA #$08                    ; D153
    STA $0695                   ; D155
    LDA $0695                   ; D158
    CLC                         ; D15B
    ADC $0615                   ; D15C
    STA $0613                   ; D15F
    JMP LD19F                   ; D162
LD165:
    LDA PadHeld                 ; D165
    AND #$01                    ; D167
    BEQ LD19F                   ; D169
    LDA $0696                   ; D16B
    CMP #$F8                    ; D16E
    BCS LD190                   ; D170
    LDA $0613                   ; D172
    CLC                         ; D175
    ADC $0619                   ; D176
    STA $0613                   ; D179
    LDA $0621                   ; D17C
    CMP #$00                    ; D17F
    BNE LD19F                   ; D181
    LDA $061A                   ; D183
    CLC                         ; D186
    ADC $0619                   ; D187
    STA $061A                   ; D18A
    JMP LD19F                   ; D18D
LD190:
    LDA #$F8                    ; D190
    STA $0696                   ; D192
    LDA $0696                   ; D195
    SEC                         ; D198
    SBC $0615                   ; D199
    STA $0613                   ; D19C
LD19F:
    RTS                         ; D19F
DrawBall:
; sprite frame from table $D415 indexed by $0699 at ball X/Y $061A/$061B
    LDY $0699                   ; D1A0
    LDA LD415,Y                 ; D1A3
    LDX $061A                   ; D1A6
    LDY $061B                   ; D1A9
    JSR DrawSpriteAt            ; D1AC
    RTS                         ; D1AF
SetBallDirectionFromHit:
; picks ball direction $061E from the hit-side flags $063F-$0642 and the current direction bits
    LDA $0641                   ; D1B0
    CMP #$01                    ; D1B3
    BNE LD1CE                   ; D1B5
    LDA $0620                   ; D1B7
    CMP #$00                    ; D1BA
    BNE LD1C6                   ; D1BC
    LDA #$02                    ; D1BE
    STA $061E                   ; D1C0
    JMP LD225                   ; D1C3
LD1C6:
    LDA #$01                    ; D1C6
    STA $061E                   ; D1C8
    JMP LD225                   ; D1CB
LD1CE:
    LDA $0642                   ; D1CE
    CMP #$01                    ; D1D1
    BNE LD1EC                   ; D1D3
    LDA $0620                   ; D1D5
    CMP #$00                    ; D1D8
    BNE LD1E4                   ; D1DA
    LDA #$03                    ; D1DC
    STA $061E                   ; D1DE
    JMP LD225                   ; D1E1
LD1E4:
    LDA #$00                    ; D1E4
    STA $061E                   ; D1E6
    JMP LD225                   ; D1E9
LD1EC:
    LDA $063F                   ; D1EC
    CMP #$01                    ; D1EF
    BNE LD20A                   ; D1F1
    LDA $061F                   ; D1F3
    CMP #$00                    ; D1F6
    BNE LD202                   ; D1F8
    LDA #$00                    ; D1FA
    STA $061E                   ; D1FC
    JMP LD225                   ; D1FF
LD202:
    LDA #$01                    ; D202
    STA $061E                   ; D204
    JMP LD225                   ; D207
LD20A:
    LDA $0640                   ; D20A
    CMP #$01                    ; D20D
    BNE LD225                   ; D20F
    LDA $061F                   ; D211
    CMP #$00                    ; D214
    BNE LD220                   ; D216
    LDA #$03                    ; D218
    STA $061E                   ; D21A
    JMP LD225                   ; D21D
LD220:
    LDA #$02                    ; D220
    STA $061E                   ; D222
LD225:
    LDA #$00                    ; D225
    STA $0641                   ; D227
    STA $0642                   ; D22A
    STA $063F                   ; D22D
    STA $0640                   ; D230
    RTS                         ; D233
CallMoveBall:
; JSR MoveBall in bank $155
    JSR MoveBall                ; D234
    RTS                         ; D237
DrawPaddle:
; sprite by paddle size $0610 (tables $D3FB-$D403) and flash frame $0612 (4 frames while $06CE = 1) at $0613/$0614
    LDA $06CE                   ; D238
    CMP #$01                    ; D23B
    BNE LD260                   ; D23D
    LDA #$01                    ; D23F
    STA $0612                   ; D241
    INC $0611                   ; D244
    LDA $0611                   ; D247
    CMP #$04                    ; D24A
    BNE LD265                   ; D24C
    LDA #$00                    ; D24E
    STA $0611                   ; D250
    LDA #$00                    ; D253
    STA $0612                   ; D255
    LDA #$00                    ; D258
    STA $06CE                   ; D25A
    JMP LD265                   ; D25D
LD260:
    LDA #$00                    ; D260
    STA $0612                   ; D262
LD265:
    LDA $0610                   ; D265
    CMP #$00                    ; D268
    BNE LD27E                   ; D26A
    LDY $0612                   ; D26C
    LDA LD3FB,Y                 ; D26F
    LDX $0613                   ; D272
    LDY $0614                   ; D275
    JSR DrawSpriteAt            ; D278
    JMP LD2DF                   ; D27B
LD27E:
    LDA $0610                   ; D27E
    CMP #$01                    ; D281
    BNE LD297                   ; D283
    LDY $0612                   ; D285
    LDA LD3FD,Y                 ; D288
    LDX $0613                   ; D28B
    LDY $0614                   ; D28E
    JSR DrawSpriteAt            ; D291
    JMP LD2DF                   ; D294
LD297:
    LDA $0610                   ; D297
    CMP #$02                    ; D29A
    BNE LD2B0                   ; D29C
    LDY $0612                   ; D29E
    LDA LD3FF,Y                 ; D2A1
    LDX $0613                   ; D2A4
    LDY $0614                   ; D2A7
    JSR DrawSpriteAt            ; D2AA
    JMP LD2DF                   ; D2AD
LD2B0:
    LDA $0610                   ; D2B0
    CMP #$03                    ; D2B3
    BNE LD2C9                   ; D2B5
    LDY $0612                   ; D2B7
    LDA LD401,Y                 ; D2BA
    LDX $0613                   ; D2BD
    LDY $0614                   ; D2C0
    JSR DrawSpriteAt            ; D2C3
    JMP LD2DF                   ; D2C6
LD2C9:
    LDA $0610                   ; D2C9
    CMP #$04                    ; D2CC
    BNE LD2DF                   ; D2CE
    LDY $0612                   ; D2D0
    LDA LD403,Y                 ; D2D3
    LDX $0613                   ; D2D6
    LDY $0614                   ; D2D9
    JSR DrawSpriteAt            ; D2DC
LD2DF:
    RTS                         ; D2DF
LoadBrickLayout:
; copies the brick layout for level $0600 (pointer table $C11D) into EVTType
    LDA $0627                   ; D2E0
    CMP #$01                    ; D2E3
    BNE LD2F3                   ; D2E5
    LDA #$00                    ; D2E7
    STA $0627                   ; D2E9
    LDA #$00                    ; D2EC
    TAY                         ; D2EE
    TAX                         ; D2EF
    JMP LD312                   ; D2F0
LD2F3:
    LDA $0600                   ; D2F3
    ASL A                       ; D2F6
    TAY                         ; D2F7
    LDA LC11D,Y                 ; D2F8
    STA $04                     ; D2FB
    LDA LC11D+1,Y               ; D2FD
    STA $05                     ; D300
    LDA #$00                    ; D302
    TAX                         ; D304
    TAY                         ; D305
LD306:
    LDA ($04),Y                 ; D306
    STA EVTType,Y               ; D308
    INY                         ; D30B
    TYA                         ; D30C
    CMP $060D                   ; D30D
    BCC LD306                   ; D310
LD312:
    LDY $063E                   ; D312
    LDA EVTType,Y               ; D315
    STA $0601                   ; D318
    LDA #$08                    ; D31B
    STA $0602                   ; D31D
    LDA #$00                    ; D320
    STA $0603                   ; D322
    LDA $0601                   ; D325
    CMP #$00                    ; D328
    BEQ LD366                   ; D32A
    LDA $0601                   ; D32C
    CMP #$11                    ; D32F
    BNE LD34D                   ; D331
    LDA $0600                   ; D333
    ASL A                       ; D336
    TAY                         ; D337
    LDA LC11D,Y                 ; D338
    STA $04                     ; D33B
    LDA LC11D+1,Y               ; D33D
    STA $05                     ; D340
    LDY $063E                   ; D342
    LDA ($04),Y                 ; D345
    STA EVTType,Y               ; D347
    STA $0601                   ; D34A
LD34D:
    LDA $0602                   ; D34D
    CLC                         ; D350
    ADC #$02                    ; D351
    STA $0602                   ; D353
    DEC $0601                   ; D356
    LDA $0601                   ; D359
    CMP #$00                    ; D35C
    BNE LD34D                   ; D35E
    JSR QueueScreenBlockVars    ; D360
    JSR EndFrame                ; D363
LD366:
    INC $063E                   ; D366
    LDA $063E                   ; D369
    CMP $060D                   ; D36C
    BCS LD387                   ; D36F
    LDA $0606                   ; D371
    CLC                         ; D374
    ADC $060A                   ; D375
    STA $0606                   ; D378
    LDA $0607                   ; D37B
    ADC $060B                   ; D37E
    STA $0607                   ; D381
    JMP LD312                   ; D384
LD387:
    LDA #$00                    ; D387
    STA $063E                   ; D389
    LDA #$C1                    ; D38C
    STA $0606                   ; D38E
    LDA #$00                    ; D391
    STA $0607                   ; D393
    RTS                         ; D396
CyclePalette:
; every 16 frames ($060E) calls SwapPaletteBytes
    DEC $060E                   ; D397
    LDA $060E                   ; D39A
    CMP #$00                    ; D39D
    BNE LD3A9                   ; D39F
    JSR SwapPaletteBytes        ; D3A1
    LDA #$10                    ; D3A4
    STA $060E                   ; D3A6
LD3A9:
    RTS                         ; D3A9
SetBoxFrom063A:
; box $0636-$0639 from position $063A/$063B (+$0F wide, +$07 high)
    LDA $063A                   ; D3AA
    STA $0636                   ; D3AD
    LDA $063A                   ; D3B0
    CLC                         ; D3B3
    ADC #$0F                    ; D3B4
    STA $0637                   ; D3B6
    LDA $063B                   ; D3B9
    STA $0638                   ; D3BC
    LDA $063B                   ; D3BF
    CLC                         ; D3C2
    ADC #$07                    ; D3C3
    STA $0639                   ; D3C5
    RTS                         ; D3C8
QueueScreenBlockVars:
; $0602/$0603 source, $0606/$0607 VRAM target, $0604/$0605 size
    LDA $0602                   ; D3C9
    STA $04                     ; D3CC
    LDA $0603                   ; D3CE
    STA $05                     ; D3D1
    LDA $0606                   ; D3D3
    STA $02                     ; D3D6
    LDA $0607                   ; D3D8
    STA $03                     ; D3DB
    LDA $0604                   ; D3DD
    STA $06                     ; D3E0
    LDA $0605                   ; D3E2
    STA $07                     ; D3E5
    JSR QueueScreenBlock        ; D3E7
    RTS                         ; D3EA
    .byte $00,$02,$04,$06,$08,$0A,$0C,$0E,$10,$12,$14,$16,$17,$18,$19,$1A
LD3FB:
    .byte $00,$01
LD3FD:
    .byte $02,$03
LD3FF:
    .byte $04,$05
LD401:
    .byte $06,$07
LD403:
    .byte $08,$09
LD405:
    .byte $0D,$0E,$12,$10,$11,$12,$13,$14,$15,$16,$10,$0E,$12,$10,$11,$12
LD415:
    .byte $0A,$0B,$0C
DrawItem:
; sprite frame from table $D405 indexed by $069A at item X/Y $068A/$068B
    LDY $069A                   ; D418
    LDA LD405,Y                 ; D41B
    LDX $068A                   ; D41E
    LDY $068B                   ; D421
    JSR DrawSpriteAt            ; D424
    RTS                         ; D427
HitEmptyCell:
; brick type 0: no change, only the item spawn check
    JMP CheckBallHitsBrickEnd   ; D428
BreakBrickType1:
; brick type 1: as BreakBrick (redraw, clear EVTType, sound $12, score +$32)
    LDA $0606                   ; D42B
    STA $0602                   ; D42E
    LDA $0607                   ; D431
    STA $0603                   ; D434
    JSR QueueScreenBlockVars    ; D437
    LDA #$17                    ; D43A
    LDX $064D                   ; D43C
    LDY $064E                   ; D43F
    JSR DrawSpriteAt            ; D442
    LDY $063E                   ; D445
    LDA #$00                    ; D448
    STA EVTType,Y               ; D44A
    LDA #$12                    ; D44D
    STA $05CD                   ; D44F
    INC $0677                   ; D452
    INC $069D                   ; D455
    LDA $06A6                   ; D458
    CLC                         ; D45B
    ADC #$32                    ; D45C
    STA $06A6                   ; D45E
    LDA #$01                    ; D461
    STA $06AC                   ; D463
    JMP CheckBallHitsBrickEnd   ; D466
BreakBrickType2:
; brick type 2: as BreakBrick
    LDA $0606                   ; D469
    STA $0602                   ; D46C
    LDA $0607                   ; D46F
    STA $0603                   ; D472
    JSR QueueScreenBlockVars    ; D475
    LDA #$17                    ; D478
    LDX $064D                   ; D47A
    LDY $064E                   ; D47D
    JSR DrawSpriteAt            ; D480
    LDY $063E                   ; D483
    LDA #$00                    ; D486
    STA EVTType,Y               ; D488
    LDA #$12                    ; D48B
    STA $05CD                   ; D48D
    INC $0677                   ; D490
    INC $069D                   ; D493
    LDA $06A6                   ; D496
    CLC                         ; D499
    ADC #$32                    ; D49A
    STA $06A6                   ; D49C
    LDA #$01                    ; D49F
    STA $06AC                   ; D4A1
    JMP CheckBallHitsBrickEnd   ; D4A4
BreakBrickType3:
; brick type 3: as BreakBrick
    LDA $0606                   ; D4A7
    STA $0602                   ; D4AA
    LDA $0607                   ; D4AD
    STA $0603                   ; D4B0
    JSR QueueScreenBlockVars    ; D4B3
    LDA #$17                    ; D4B6
    LDX $064D                   ; D4B8
    LDY $064E                   ; D4BB
    JSR DrawSpriteAt            ; D4BE
    LDY $063E                   ; D4C1
    LDA #$00                    ; D4C4
    STA EVTType,Y               ; D4C6
    LDA #$12                    ; D4C9
    STA $05CD                   ; D4CB
    INC $0677                   ; D4CE
    INC $069D                   ; D4D1
    LDA $06A6                   ; D4D4
    CLC                         ; D4D7
    ADC #$32                    ; D4D8
    STA $06A6                   ; D4DA
    LDA #$01                    ; D4DD
    STA $06AC                   ; D4DF
    JMP CheckBallHitsBrickEnd   ; D4E2
BreakBrickType4:
; brick type 4: as BreakBrick, with QueueScreenBlock called directly
    LDA $0606                   ; D4E5
    STA $04                     ; D4E8
    LDA $0607                   ; D4EA
    STA $05                     ; D4ED
    LDA $0606                   ; D4EF
    STA $02                     ; D4F2
    LDA $0607                   ; D4F4
    STA $03                     ; D4F7
    LDA $0604                   ; D4F9
    STA $06                     ; D4FC
    LDA $0605                   ; D4FE
    STA $07                     ; D501
    JSR QueueScreenBlock        ; D503
    LDA #$17                    ; D506
    LDX $064D                   ; D508
    LDY $064E                   ; D50B
    JSR DrawSpriteAt            ; D50E
    LDY $063E                   ; D511
    LDA #$00                    ; D514
    STA EVTType,Y               ; D516
    LDA #$12                    ; D519
    STA $05CD                   ; D51B
    INC $0677                   ; D51E
    INC $069D                   ; D521
    LDA $06A6                   ; D524
    CLC                         ; D527
    ADC #$32                    ; D528
    STA $06A6                   ; D52A
    LDA #$01                    ; D52D
    STA $06AC                   ; D52F
    JMP CheckBallHitsBrickEnd   ; D532
HitBrickType5:
; brick type 5: breaks with the strong ball ($0699 = 2), else becomes type 6 drawn from screen offset $0014
    LDA $0699                   ; D535
    CMP #$02                    ; D538
    BNE LD53F                   ; D53A
    JMP BreakBrick              ; D53C
LD53F:
    LDY $063E                   ; D53F
    LDA #$06                    ; D542
    STA EVTType,Y               ; D544
    LDA #$14                    ; D547
    STA $0602                   ; D549
    LDA #$00                    ; D54C
    STA $0603                   ; D54E
    JSR QueueScreenBlockVars    ; D551
    JMP CheckBallHitsBrickEnd   ; D554
HitBrickType6:
; brick type 6: breaks with the strong ball, else becomes type 7 drawn from screen offset $0016
    LDA $0699                   ; D557
    CMP #$02                    ; D55A
    BNE LD561                   ; D55C
    JMP BreakBrick              ; D55E
LD561:
    LDY $063E                   ; D561
    LDA #$07                    ; D564
    STA EVTType,Y               ; D566
    LDA #$16                    ; D569
    STA $0602                   ; D56B
    LDA #$00                    ; D56E
    STA $0603                   ; D570
    JSR QueueScreenBlockVars    ; D573
    JMP CheckBallHitsBrickEnd   ; D576
BreakBrick:
; brick-type handler: redraws the cell, clears EVTType, sound $12, counts the brick, score +$32
    LDA $0606                   ; D579
    STA $0602                   ; D57C
    LDA $0607                   ; D57F
    STA $0603                   ; D582
    JSR QueueScreenBlockVars    ; D585
    LDA #$17                    ; D588
    LDX $064D                   ; D58A
    LDY $064E                   ; D58D
    JSR DrawSpriteAt            ; D590
    LDY $063E                   ; D593
    LDA #$00                    ; D596
    STA EVTType,Y               ; D598
    LDA #$12                    ; D59B
    STA $05CD                   ; D59D
    INC $0677                   ; D5A0
    INC $069D                   ; D5A3
    LDA $06A6                   ; D5A6
    CLC                         ; D5A9
    ADC #$32                    ; D5AA
    STA $06A6                   ; D5AC
    LDA #$01                    ; D5AF
    STA $06AC                   ; D5B1
    JMP CheckBallHitsBrickEnd   ; D5B4
HitBrickType8:
; brick type 8: becomes type 9 (not counted by CheckBricksLeft), drawn from screen offset $001A
    LDY $063E                   ; D5B7
    LDA #$09                    ; D5BA
    STA EVTType,Y               ; D5BC
    LDA #$1A                    ; D5BF
    STA $0602                   ; D5C1
    LDA #$00                    ; D5C4
    STA $0603                   ; D5C6
    JSR QueueScreenBlockVars    ; D5C9
    JMP CheckBallHitsBrickEnd   ; D5CC
HitBrickType9:
; brick type 9: breaks only with the strong ball ($0699 = 2)
    LDA $0699                   ; D5CF
    CMP #$02                    ; D5D2
    BNE LD611                   ; D5D4
    LDA $0606                   ; D5D6
    STA $0602                   ; D5D9
    LDA $0607                   ; D5DC
    STA $0603                   ; D5DF
    JSR QueueScreenBlockVars    ; D5E2
    LDA #$17                    ; D5E5
    LDX $064D                   ; D5E7
    LDY $064E                   ; D5EA
    JSR DrawSpriteAt            ; D5ED
    LDY $063E                   ; D5F0
    LDA #$00                    ; D5F3
    STA EVTType,Y               ; D5F5
    LDA #$12                    ; D5F8
    STA $05CD                   ; D5FA
    INC $0677                   ; D5FD
    INC $069D                   ; D600
    LDA $06A6                   ; D603
    CLC                         ; D606
    ADC #$32                    ; D607
    STA $06A6                   ; D609
    LDA #$01                    ; D60C
    .byte $8D,$AC,$06
LD611:
    JMP CheckBallHitsBrickEnd   ; D611
HitBrickType10:
; brick type 10: no effect
    JMP CheckBallHitsBrickEnd   ; D614
HitBrickType11:
; brick type 11: sets $0643 = 1
    LDA #$01                    ; D617
    STA $0643                   ; D619
    JMP CheckBallHitsBrickEnd   ; D61C
SetItemBox:
; box $068D-$0690 from item X/Y $068A/$068B (+$10)
    LDA $068A                   ; D61F
    STA $068D                   ; D622
    LDA $068A                   ; D625
    CLC                         ; D628
    ADC #$10                    ; D629
    STA $068E                   ; D62B
    LDA $068B                   ; D62E
    STA $068F                   ; D631
    LDA $068B                   ; D634
    CLC                         ; D637
    ADC #$10                    ; D638
    STA $0690                   ; D63A
    RTS                         ; D63D
SetPaddleBox:
; box $0695-$0698 from paddle position $0613/$0614 and size $0615/$0616
    LDA $0613                   ; D63E
    SEC                         ; D641
    SBC $0615                   ; D642
    STA $0695                   ; D645
    LDA $0613                   ; D648
    CLC                         ; D64B
    ADC $0615                   ; D64C
    CLC                         ; D64F
    ADC #$03                    ; D650
    STA $0696                   ; D652
    LDA $0614                   ; D655
    SEC                         ; D658
    SBC $0616                   ; D659
    STA $0697                   ; D65C
    LDA $0614                   ; D65F
    CLC                         ; D662
    ADC $0616                   ; D663
    STA $0698                   ; D666
    RTS                         ; D669
MoveItem:
; item X +1 or -1 by direction $0691, Y +1
    LDA $0691                   ; D66A
    CMP #$00                    ; D66D
    BNE LD686                   ; D66F
    LDA $068A                   ; D671
    CLC                         ; D674
    ADC #$01                    ; D675
    STA $068A                   ; D677
    LDA $068B                   ; D67A
    CLC                         ; D67D
    ADC #$01                    ; D67E
    STA $068B                   ; D680
    JMP LD69F                   ; D683
LD686:
    LDA $0691                   ; D686
    CMP #$01                    ; D689
    BNE LD69F                   ; D68B
    LDA $068A                   ; D68D
    SEC                         ; D690
    SBC #$01                    ; D691
    STA $068A                   ; D693
    LDA $068B                   ; D696
    CLC                         ; D699
    ADC #$01                    ; D69A
    STA $068B                   ; D69C
LD69F:
    LDA $0694                   ; D69F
    CMP #$01                    ; D6A2
    BNE LD6AC                   ; D6A4
    JSR DrawItem                ; D6A6
    JSR CheckItemCollisions     ; D6A9
LD6AC:
    RTS                         ; D6AC
CheckItemCollisions:
; item box against the side walls ($0691 flips at $08/$F8) and against the paddle box
    JSR SetItemBox              ; D6AD
    JSR SetPaddleBox            ; D6B0
    LDA $068A                   ; D6B3
    STA $0692                   ; D6B6
    LDA $068B                   ; D6B9
    STA $0693                   ; D6BC
    LDA $068D                   ; D6BF
    CMP #$08                    ; D6C2
    BCS LD6CE                   ; D6C4
    LDA #$00                    ; D6C6
    STA $0691                   ; D6C8
    JMP LD743                   ; D6CB
LD6CE:
    LDA $068E                   ; D6CE
    CMP #$F8                    ; D6D1
    BCC LD6DD                   ; D6D3
    LDA #$01                    ; D6D5
    STA $0691                   ; D6D7
    JMP LD743                   ; D6DA
LD6DD:
    LDA $0692                   ; D6DD
    CMP $0696                   ; D6E0
    BCC LD6F0                   ; D6E3
    LDA $0692                   ; D6E5
    CMP $0696                   ; D6E8
    BEQ LD6F0                   ; D6EB
    JMP LD737                   ; D6ED
LD6F0:
    LDA $0692                   ; D6F0
    CMP $0695                   ; D6F3
    BCS LD70E                   ; D6F6
    INC $0692                   ; D6F8
    LDA $0692                   ; D6FB
    CMP $068E                   ; D6FE
    BCC LD6F0                   ; D701
    LDA $0692                   ; D703
    CMP $068E                   ; D706
    BEQ LD6F0                   ; D709
    JMP LD737                   ; D70B
LD70E:
    LDA $0693                   ; D70E
    CMP $0698                   ; D711
    BCS LD737                   ; D714
LD716:
    LDA $0693                   ; D716
    CMP $0697                   ; D719
    BCC LD724                   ; D71C
    JSR ApplyItem               ; D71E
    JMP LD743                   ; D721
LD724:
    INC $0693                   ; D724
    LDA $0693                   ; D727
    CMP $0690                   ; D72A
    BCC LD716                   ; D72D
    LDA $0693                   ; D72F
    CMP $0690                   ; D732
    BEQ LD716                   ; D735
LD737:
    LDA $0690                   ; D737
    CMP #$CA                    ; D73A
    BCC LD743                   ; D73C
    LDA #$00                    ; D73E
    STA $0694                   ; D740
LD743:
    RTS                         ; D743
StepRandom:
; $068C = $068C * 5 + carry
    LDA $068C                   ; D744
    PHA                         ; D747
    ASL A                       ; D748
    ASL A                       ; D749
    STA $0F                     ; D74A
    PLA                         ; D74C
    ROL A                       ; D74D
    CLC                         ; D74E
    ADC $0F                     ; D74F
    STA $068C                   ; D751
    RTS                         ; D754
CheckItemSpawn:
; every 16 bricks spawns the item at the brick position ($068A/$068B, $0694 = 1)
    LDA $069D                   ; D755
    CMP #$10                    ; D758
    BCC LD78C                   ; D75A
    LDA #$00                    ; D75C
    STA $069D                   ; D75E
    LDA $0694                   ; D761
    CMP #$00                    ; D764
    BNE LD78C                   ; D766
    JSR StepRandom              ; D768
    LDA $064D                   ; D76B
    STA $068A                   ; D76E
    LDA $064E                   ; D771
    STA $068B                   ; D774
    LDA $068C                   ; D777
    AND #$01                    ; D77A
    STA $0691                   ; D77C
    LDA $068C                   ; D77F
    AND #$0F                    ; D782
    STA $069A                   ; D784
    LDA #$01                    ; D787
    STA $0694                   ; D789
LD78C:
    RTS                         ; D78C
DrawDigit:
; one digit as a 1x2 tile block through QueueScreenBlockVars
    LDA #$01                    ; D78D
    STA $0604                   ; D78F
    LDA #$02                    ; D792
    STA $0605                   ; D794
    JSR QueueScreenBlockVars    ; D797
    LDA #$02                    ; D79A
    STA $0604                   ; D79C
    LDA #$01                    ; D79F
    STA $0605                   ; D7A1
    LDA #$C1                    ; D7A4
    STA $0606                   ; D7A6
    LDA #$00                    ; D7A9
    STA $0607                   ; D7AB
    RTS                         ; D7AE
DrawBallCount:
; draws balls left $069B
    LDA $06A5                   ; D7AF
    CMP #$01                    ; D7B2
    BNE LD80C                   ; D7B4
    LDA #$00                    ; D7B6
    STA $06A5                   ; D7B8
    LDA $069B                   ; D7BB
    STA $06FE                   ; D7BE
    LDA #$00                    ; D7C1
    STA $06FF                   ; D7C3
LD7C6:
    LDA $06FE                   ; D7C6
    CMP #$0A                    ; D7C9
    BCC LD7DC                   ; D7CB
    LDA $06FE                   ; D7CD
    SEC                         ; D7D0
    SBC #$0A                    ; D7D1
    STA $06FE                   ; D7D3
    INC $06FF                   ; D7D6
    JMP LD7C6                   ; D7D9
LD7DC:
    LDA $06FE                   ; D7DC
    STA $0602                   ; D7DF
    LDA #$00                    ; D7E2
    STA $0603                   ; D7E4
    LDA #$45                    ; D7E7
    STA $0606                   ; D7E9
    LDA #$03                    ; D7EC
    STA $0607                   ; D7EE
    JSR DrawDigit               ; D7F1
    LDA $06FF                   ; D7F4
    STA $0602                   ; D7F7
    LDA #$00                    ; D7FA
    STA $0603                   ; D7FC
    LDA #$44                    ; D7FF
    STA $0606                   ; D801
    LDA #$03                    ; D804
    STA $0607                   ; D806
    JSR DrawDigit               ; D809
LD80C:
    LDA #$00                    ; D80C
    STA $06A5                   ; D80E
    RTS                         ; D811
CheckBricksLeft:
; scans EVTType ($060D entries); returns at the first entry that is not 0 or 9
    LDY #$00                    ; D812
LD814:
    LDA EVTType,Y               ; D814
    CMP #$00                    ; D817
    BNE LD81E                   ; D819
    JMP LD825                   ; D81B
LD81E:
    LDA EVTType,Y               ; D81E
    CMP #$09                    ; D821
    BNE LD850                   ; D823
LD825:
    INY                         ; D825
    TYA                         ; D826
    CMP $060D                   ; D827
    BNE LD814                   ; D82A
    INC $06C5                   ; D82C
    INC $0600                   ; D82F
    LDA $0600                   ; D832
    CMP #$0A                    ; D835
    BCS LD846                   ; D837
    LDA #$01                    ; D839
    STA $06B2                   ; D83B
    LDA #$01                    ; D83E
    STA $06D8                   ; D840
    JMP LD850                   ; D843
LD846:
    LDA #$01                    ; D846
    STA $06EE                   ; D848
    LDA #$01                    ; D84B
    STA $06D8                   ; D84D
LD850:
    RTS                         ; D850
RunGameOverText:
; ShowGameOverText in bank $155
    JSR ShowGameOverText        ; D851
    RTS                         ; D854
RunLevelClearText:
; the text routine at $ABC4 (not decoded), then ShowLevelText
    JSR ShowPassText            ; D855
    JSR ShowLevelText           ; D858
    RTS                         ; D85B
RunBallLostText:
; ShowLostText, then ShowLevelText
    JSR ShowLostText            ; D85C
    JSR ShowLevelText           ; D85F
    RTS                         ; D862
RunGameCompleteText:
; from level $0600 = 10, the text routine at $AC18 (not decoded)
    LDA $0600                   ; D863
    CMP #$0A                    ; D866
    BCC LD86D                   ; D868
    JSR ShowVictoryText         ; D86A
LD86D:
    RTS                         ; D86D
ResetGameVars:
; clears the game variables
    LDA #$00                    ; D86E
    STA $0601                   ; D870
    STA $0608                   ; D873
    STA $060A                   ; D876
    STA $060C                   ; D879
    STA $060D                   ; D87C
    STA $060E                   ; D87F
    STA $060F                   ; D882
    STA $0610                   ; D885
    STA $0611                   ; D888
    STA $0612                   ; D88B
    STA $0613                   ; D88E
    STA $0614                   ; D891
    STA $0615                   ; D894
    STA $0616                   ; D897
    STA $0617                   ; D89A
    STA $0618                   ; D89D
    STA $0619                   ; D8A0
    STA $061A                   ; D8A3
    STA $061B                   ; D8A6
    STA $061C                   ; D8A9
    STA $061D                   ; D8AC
    STA $061E                   ; D8AF
    STA $061F                   ; D8B2
    STA $0620                   ; D8B5
    STA $0621                   ; D8B8
    STA $0622                   ; D8BB
    STA $0623                   ; D8BE
    STA $0624                   ; D8C1
    STA $0625                   ; D8C4
    STA $0626                   ; D8C7
    STA $0628                   ; D8CA
    STA $062A                   ; D8CD
    STA $062B                   ; D8D0
    STA $062D                   ; D8D3
    STA $062F                   ; D8D6
    STA $0631                   ; D8D9
    STA $0636                   ; D8DC
    STA $0637                   ; D8DF
    STA $0638                   ; D8E2
    STA $0639                   ; D8E5
    STA $063A                   ; D8E8
    STA $063B                   ; D8EB
    STA $063C                   ; D8EE
    STA $063D                   ; D8F1
    STA $063E                   ; D8F4
    STA $063F                   ; D8F7
    STA $0640                   ; D8FA
    STA $0641                   ; D8FD
    STA $0642                   ; D900
    STA $0643                   ; D903
    STA $0644                   ; D906
    STA $0645                   ; D909
    STA $0647                   ; D90C
    STA $064A                   ; D90F
    STA $064B                   ; D912
    STA $064C                   ; D915
    STA $064D                   ; D918
    STA $064E                   ; D91B
    STA $064F                   ; D91E
    STA $0650                   ; D921
    STA $0652                   ; D924
    STA $0653                   ; D927
    STA $0654                   ; D92A
    STA $0655                   ; D92D
    STA $0657                   ; D930
    STA $0658                   ; D933
    STA $0659                   ; D936
    STA $065A                   ; D939
    STA $065C                   ; D93C
    STA $065D                   ; D93F
    STA $065E                   ; D942
    STA $065F                   ; D945
    STA $0661                   ; D948
    STA $0662                   ; D94B
    STA $0663                   ; D94E
    STA $0664                   ; D951
    STA $0666                   ; D954
    STA $0667                   ; D957
    STA $0668                   ; D95A
    STA $0669                   ; D95D
    STA $066B                   ; D960
    STA $066C                   ; D963
    STA $066D                   ; D966
    STA $066E                   ; D969
    STA $0670                   ; D96C
    STA $0671                   ; D96F
    STA $0672                   ; D972
    STA $0673                   ; D975
    STA $0675                   ; D978
    STA $0676                   ; D97B
    STA $0678                   ; D97E
    STA $0679                   ; D981
    STA $067A                   ; D984
    STA $067B                   ; D987
    STA $067C                   ; D98A
    STA $067D                   ; D98D
    STA $067E                   ; D990
    STA $067F                   ; D993
    STA $0680                   ; D996
    STA $0681                   ; D999
    STA $0682                   ; D99C
    STA $0683                   ; D99F
    STA $0684                   ; D9A2
    STA $0685                   ; D9A5
    STA $0686                   ; D9A8
    STA $0687                   ; D9AB
    STA $0688                   ; D9AE
    STA $0689                   ; D9B1
    STA $068A                   ; D9B4
    STA $068B                   ; D9B7
    STA $068D                   ; D9BA
    STA $068E                   ; D9BD
    STA $068F                   ; D9C0
    STA $0690                   ; D9C3
    STA $0691                   ; D9C6
    STA $0692                   ; D9C9
    STA $0693                   ; D9CC
    STA $0694                   ; D9CF
    STA $0695                   ; D9D2
    STA $0696                   ; D9D5
    STA $0697                   ; D9D8
    STA $0698                   ; D9DB
    STA $0699                   ; D9DE
    STA $069A                   ; D9E1
    STA $069D                   ; D9E4
    STA $069E                   ; D9E7
    STA $06A0                   ; D9EA
    STA $06A1                   ; D9ED
    STA $06A2                   ; D9F0
    STA $06A3                   ; D9F3
    STA $06A4                   ; D9F6
    STA $06A5                   ; D9F9
    STA $06A6                   ; D9FC
    STA $06AC                   ; D9FF
    STA $06AD                   ; DA02
    STA $06AE                   ; DA05
    STA $06AF                   ; DA08
    STA $06B0                   ; DA0B
    STA $06B1                   ; DA0E
    STA $06B2                   ; DA11
    STA $06B3                   ; DA14
    STA $06B5                   ; DA17
    STA $06B7                   ; DA1A
    STA $06B9                   ; DA1D
    STA $06BA                   ; DA20
    STA $06BB                   ; DA23
    STA $06BC                   ; DA26
    STA $06BD                   ; DA29
    STA $06C9                   ; DA2C
    STA $06BF                   ; DA2F
    STA $06C1                   ; DA32
    STA $06C2                   ; DA35
    STA $06C3                   ; DA38
    STA $06C6                   ; DA3B
    STA $06C7                   ; DA3E
    STA $06CB                   ; DA41
    STA $06CC                   ; DA44
    STA $06CD                   ; DA47
    STA $06CE                   ; DA4A
    STA $06CF                   ; DA4D
    STA $06D0                   ; DA50
    STA $06D1                   ; DA53
    STA $06D2                   ; DA56
    STA $06D3                   ; DA59
    STA $06D4                   ; DA5C
    STA $06D5                   ; DA5F
    STA $06D6                   ; DA62
    STA $06D7                   ; DA65
    STA $06D9                   ; DA68
    STA $06DA                   ; DA6B
    STA $06DC                   ; DA6E
    STA $06DE                   ; DA71
    STA $06E0                   ; DA74
    STA $06E2                   ; DA77
    STA $06E3                   ; DA7A
    STA $06E4                   ; DA7D
    STA $06E5                   ; DA80
    STA $06E6                   ; DA83
    STA $06E7                   ; DA86
    STA $06E8                   ; DA89
    STA $06E9                   ; DA8C
    STA $06EA                   ; DA8F
    STA $06EB                   ; DA92
    STA $06FE                   ; DA95
    STA $069C                   ; DA98
    LDA #$10                    ; DA9B
    STA $0615                   ; DA9D
    LDA #$04                    ; DAA0
    STA $0619                   ; DAA2
    LDA #$83                    ; DAA5
    STA $061A                   ; DAA7
    LDA #$BD                    ; DAAA
    STA $061B                   ; DAAC
    LDA #$01                    ; DAAF
    STA $061C                   ; DAB1
    LDA #$01                    ; DAB4
    STA $061D                   ; DAB6
    LDA #$04                    ; DAB9
    STA $0626                   ; DABB
    LDA #$02                    ; DABE
    STA $0616                   ; DAC0
    LDA #$08                    ; DAC3
    STA $062B                   ; DAC5
    LDA #$30                    ; DAC8
    STA $062D                   ; DACA
    LDA #$C1                    ; DACD
    STA $0606                   ; DACF
    LDA #$00                    ; DAD2
    STA $0607                   ; DAD4
    LDA #$02                    ; DAD7
    STA $0604                   ; DAD9
    LDA #$01                    ; DADC
    STA $0605                   ; DADE
    LDA #$01                    ; DAE1
    STA $060C                   ; DAE3
    LDA #$02                    ; DAE6
    STA $060A                   ; DAE8
    LDA #$00                    ; DAEB
    STA $060B                   ; DAED
    LDA #$01                    ; DAF0
    STA $0691                   ; DAF2
    LDA #$06                    ; DAF5
    STA $0680                   ; DAF7
    STA $0682                   ; DAFA
    LDA #$01                    ; DAFD
    STA $06A4                   ; DAFF
    LDA #$01                    ; DB02
    STA $06A5                   ; DB04
    STA $06AC                   ; DB07
    LDA #$00                    ; DB0A
    STA $06DA                   ; DB0C
    STA $06DC                   ; DB0F
    LDA #$80                    ; DB12
    STA $06DE                   ; DB14
    STA $06E2                   ; DB17
    LDA #$80                    ; DB1A
    STA $06E0                   ; DB1C
    STA $06E3                   ; DB1F
    LDA #$60                    ; DB22
    STA $06E4                   ; DB24
    STA $06E5                   ; DB27
    LDA #$10                    ; DB2A
    STA $0615                   ; DB2C
    LDA #$04                    ; DB2F
    STA $0619                   ; DB31
    LDA #$83                    ; DB34
    STA $061A                   ; DB36
    LDA #$BD                    ; DB39
    STA $061B                   ; DB3B
    LDA #$01                    ; DB3E
    STA $061C                   ; DB40
    LDA #$01                    ; DB43
    STA $061D                   ; DB45
    LDA #$04                    ; DB48
    STA $0626                   ; DB4A
    LDA #$02                    ; DB4D
    STA $0616                   ; DB4F
    LDA #$08                    ; DB52
    STA $062B                   ; DB54
    LDA #$30                    ; DB57
    STA $062D                   ; DB59
    LDA #$C1                    ; DB5C
    STA $0606                   ; DB5E
    LDA #$00                    ; DB61
    STA $0607                   ; DB63
    LDA #$02                    ; DB66
    STA $0604                   ; DB68
    LDA #$01                    ; DB6B
    STA $0605                   ; DB6D
    LDA #$01                    ; DB70
    STA $060C                   ; DB72
    LDA #$02                    ; DB75
    STA $060A                   ; DB77
    LDA #$00                    ; DB7A
    STA $060B                   ; DB7C
    LDA #$D0                    ; DB7F
    STA $060D                   ; DB81
    LDA #$10                    ; DB84
    STA $060E                   ; DB86
    LDA #$01                    ; DB89
    STA $0610                   ; DB8B
    LDA #$80                    ; DB8E
    STA $0613                   ; DB90
    LDA #$C0                    ; DB93
    STA $0614                   ; DB95
    LDA #$18                    ; DB98
    STA $06BC                   ; DB9A
    LDA #$0C                    ; DB9D
    STA $06BD                   ; DB9F
    LDA #$10                    ; DBA2
    STA $06C3                   ; DBA4
    LDA #$01                    ; DBA7
    STA $06C6                   ; DBA9
    LDA #$03                    ; DBAC
    STA $06CC                   ; DBAE
    LDA $0627                   ; DBB1
    CMP #$00                    ; DBB4
    BNE LDBC0                   ; DBB6
    LDA #$00                    ; DBB8
    STA $0677                   ; DBBA
    STA $06B0                   ; DBBD
LDBC0:
    RTS                         ; DBC0
LDBC1:
    .byte $00
LDBC2:
    .byte $00
LDBC3:
    .byte $00
LDBC4:
    .byte $00
LDBC5:
    .byte $00
LDBC6:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; DBC7
    CLD                         ; DBC9
    SEI                         ; DBCA
    LDX #$FF                    ; DBCB
    TXS                         ; DBCD
    LDA #$00                    ; DBCE
    STA PPUCTRL                 ; DBD0
    STA PPUMASK                 ; DBD3
    STA PPUSCROLL               ; DBD6
    STA PPUSCROLL               ; DBD9
    STA VT_TIMER_IRQOFF         ; DBDC
    LDA #$00                    ; DBDF
    STA SND_CHN                 ; DBE1
    LDA #$C0                    ; DBE4
    STA JOY2                    ; DBE6
LDBE9:
    LDA PPUSTATUS               ; DBE9
    BMI LDBE9                   ; DBEC
LDBEE:
    LDA PPUSTATUS               ; DBEE
    BPL LDBEE                   ; DBF1
    LDA #$3F                    ; DBF3
    STA PPUADDR                 ; DBF5
    LDA #$00                    ; DBF8
    STA PPUADDR                 ; DBFA
    LDX #$00                    ; DBFD
LDBFF:
    LDA #$0E                    ; DBFF
    STA PPUDATA                 ; DC01
    INX                         ; DC04
    BNE LDBFF                   ; DC05
    TYA                         ; DC07
    PHA                         ; DC08
    LDA LDBC1,Y                 ; DC09
    PHA                         ; DC0C
    LDA LDBC2,Y                 ; DC0D
    PHA                         ; DC10
    LDA LDBC3,Y                 ; DC11
    PHA                         ; DC14
    LDA LDBC4,Y                 ; DC15
    PHA                         ; DC18
    LDA LDBC5,Y                 ; DC19
    PHA                         ; DC1C
    LDA LDBC6,Y                 ; DC1D
    PHA                         ; DC20
    LDX #$00                    ; DC21
LDC23:
    LDA LDC35,X                 ; DC23
    STA $0100,X                 ; DC26
    INX                         ; DC29
    TXA                         ; DC2A
    CLC                         ; DC2B
    ADC #$35                    ; DC2C
    CMP #$61                    ; DC2E
    BNE LDC23                   ; DC30
    JMP $0100                   ; DC32
LDC35:
    .byte $68,$8D,$00,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41,$38,$E9,$02,$8D
    .byte $09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D,$07,$41,$68,$8D
    .byte $1A,$20,$68,$8D,$18,$20,$A2,$FF,$9A,$6C,$FC,$FF,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
