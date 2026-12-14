; Road Ace -- bank $1CE, file $39C000-$39DFFF, CPU $C000-$DFFF
; code 3245 bytes, CPU data 2369, graphics 0, untouched 2638
.segment "BANK_1CE"

    .incbin "baserom.bin", $39C000, $0801   ; 100% read by CPU
LC801:
    .addr LC805                 ; C801
    .addr LC891                 ; C803
LC805:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC811                 ; C80F
LC811:
    .byte $0E,$00,$08,$00,$18,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $21,$00,$22,$00,$23,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $19,$00,$29,$00,$28,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
    .byte $20,$00,$06,$00,$07,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00
LC891:
    .byte $00,$12,$10,$0F,$00,$FF,$08,$00,$01,$00
    .addr LC89D                 ; C89B
LC89D:
    .byte $21,$00,$22,$00,$20,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$28,$00,$06,$00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $16,$00,$0E,$00,$19,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $18,$00,$0C,$00
LC901:
    .byte $38
LC902:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
GameMain:
; called from MainLoop: InitGameVars, RunTitleScreen, then RunJumpAttempt while $0636 is set
    LDA #$40                    ; C91D
    STA Reg2010_Shadow          ; C91F
    JSR InitGameVars            ; C921
    JSR RunTitleScreen          ; C924
LC927:
    JSR RunJumpAttempt          ; C927
    LDA $0636                   ; C92A
    BNE LC927                   ; C92D
    JMP GameMain                ; C92F
    .byte $60
InitGameVars:
; clear the frame counter, speed, car and score variables; 8x16 sprites; car at X $1A Y $AA
    LDA #$00                    ; C933
    STA $0600                   ; C935
    STA $0601                   ; C938
    STA $0602                   ; C93B
    STA $0604                   ; C93E
    STA $0606                   ; C941
    STA $0608                   ; C944
    STA $060A                   ; C947
    STA $060B                   ; C94A
    STA $0620                   ; C94D
    STA $0622                   ; C950
    STA $062A                   ; C953
    STA $062E                   ; C956
    STA $0630                   ; C959
    STA $0632                   ; C95C
    JSR SetSprites8x16          ; C95F
    LDA #$1A                    ; C962
    STA $060C                   ; C964
    LDA #$AA                    ; C967
    STA $060E                   ; C969
    RTS                         ; C96C
RunTitleScreen:
; stage 1 picture, sound 1; swap two palette bytes every 8 frames until A is held; then ClearObjectsAndPalette, sound 2
    LDA #$00                    ; C96D
    STA $58                     ; C96F
    STA $59                     ; C971
    LDA #$01                    ; C973
    JSR LoadStageNumber         ; C975
    LDA #$05                    ; C978
    STA Addr8000Bank            ; C97A
    JSR MapRom8000              ; C97C
    LDA #$00                    ; C97F
    STA $00                     ; C981
    LDA #$00                    ; C983
    STA $01                     ; C985
    LDA #$0C                    ; C987
    STA $B9                     ; C989
    JSR SetSpriteChrBanks       ; C98B
    LDA #$F5                    ; C98E
    STA $04                     ; C990
    LDA #$83                    ; C992
    STA $05                     ; C994
    JSR LoadPaletteBlocks       ; C996
    LDA #$05                    ; C999
    STA Addr8000Bank            ; C99B
    JSR MapRom8000              ; C99D
    JSR EnablePaletteUploadAndEndFrame; C9A0
    LDA #$01                    ; C9A3
    STA $05CD                   ; C9A5
LC9A8:
    JSR JmpClrACTFun            ; C9A8
    JSR JmpBiosKeyFun           ; C9AB
    LDA $0600                   ; C9AE
    AND #$08                    ; C9B1
    LSR A                       ; C9B3
    LSR A                       ; C9B4
    LSR A                       ; C9B5
    STA $0618                   ; C9B6
    JSR CountFrame              ; C9B9
    LDA $0600                   ; C9BC
    AND #$08                    ; C9BF
    LSR A                       ; C9C1
    LSR A                       ; C9C2
    LSR A                       ; C9C3
    CMP $0618                   ; C9C4
    BEQ LC9CC                   ; C9C7
    JSR SwapPaletteBytes        ; C9C9
LC9CC:
    LDA PadHeld                 ; C9CC
    AND #$80                    ; C9CE
    BNE LC9D8                   ; C9D0
    JSR EndFrame                ; C9D2
    JMP LC9A8                   ; C9D5
LC9D8:
    JSR JmpClrACTFun            ; C9D8
    JSR ClearObjectsAndPalette  ; C9DB
    LDA #$02                    ; C9DE
    STA $05CD                   ; C9E0
    RTS                         ; C9E3
RunJumpAttempt:
; reset the car, stage 0, DrawSpeedBar, PlaceLandingPiece; slide-in animation before the first attempt; then DriveLoop
    LDA #$00                    ; C9E4
    STA $0602                   ; C9E6
    STA $0636                   ; C9E9
    STA $0604                   ; C9EC
    STA $0606                   ; C9EF
    STA $0608                   ; C9F2
    STA $060A                   ; C9F5
    STA $060B                   ; C9F8
    STA $0620                   ; C9FB
    STA $0622                   ; C9FE
    STA $062A                   ; CA01
    LDA #$1A                    ; CA04
    STA $060C                   ; CA06
    LDA #$AA                    ; CA09
    STA $060E                   ; CA0B
    LDA #$00                    ; CA0E
    STA $59                     ; CA10
    LDA #$30                    ; CA12
    STA $58                     ; CA14
    LDA #$00                    ; CA16
    JSR LoadStageNumber         ; CA18
    LDA #$05                    ; CA1B
    STA Addr8000Bank            ; CA1D
    JSR MapRom8000              ; CA1F
    LDA #$00                    ; CA22
    STA $00                     ; CA24
    LDA #$00                    ; CA26
    STA $01                     ; CA28
    LDA #$0C                    ; CA2A
    STA $B9                     ; CA2C
    JSR SetSpriteChrBanks       ; CA2E
    LDA #$F5                    ; CA31
    STA $04                     ; CA33
    LDA #$83                    ; CA35
    STA $05                     ; CA37
    JSR LoadPaletteBlocks       ; CA39
    LDA #$05                    ; CA3C
    STA Addr8000Bank            ; CA3E
    JSR MapRom8000              ; CA40
    JSR DrawSpeedBar            ; CA43
    JSR PlaceLandingPiece       ; CA46
    JSR EnablePaletteUploadAndEndFrame; CA49
    LDA #$00                    ; CA4C
    STA $0602                   ; CA4E
    LDA $062E                   ; CA51
    CMP #$00                    ; CA54
    BEQ LCA5B                   ; CA56
    JMP DriveLoop               ; CA58
LCA5B:
    JSR EndFrame                ; CA5B
    JSR JmpClrACTFun            ; CA5E
    JSR DrawScore               ; CA61
    CLC                         ; CA64
    LDA $0602                   ; CA65
    ADC #$03                    ; CA68
    STA $0602                   ; CA6A
    LDX #$80                    ; CA6D
    LDY #$00                    ; CA6F
    LDA LD578,Y                 ; CA71
    LDY $0602                   ; CA74
    JSR DrawSpriteAt            ; CA77
    LDA #$C0                    ; CA7A
    CLC                         ; CA7C
    SBC $0602                   ; CA7D
    TAY                         ; CA80
    LDX #$04                    ; CA81
    LDA LD578,X                 ; CA83
    LDX #$81                    ; CA86
    JSR DrawSpriteAt            ; CA88
    LDA $0602                   ; CA8B
    CMP #$5A                    ; CA8E
    BCC LCA5B                   ; CA90
    LDA #$1E                    ; CA92
    JSR WaitFrames              ; CA94
    LDA #$00                    ; CA97
    STA $0602                   ; CA99
LCA9C:
    JSR EndFrame                ; CA9C
    JSR JmpClrACTFun            ; CA9F
    JSR DrawScore               ; CAA2
    CLC                         ; CAA5
    LDA $0602                   ; CAA6
    ADC #$03                    ; CAA9
    STA $0602                   ; CAAB
    LDA #$80                    ; CAAE
    CLC                         ; CAB0
    ADC $0602                   ; CAB1
    TAX                         ; CAB4
    LDY #$00                    ; CAB5
    LDA LD578,Y                 ; CAB7
    LDY #$5A                    ; CABA
    JSR DrawSpriteAt            ; CABC
    LDA #$81                    ; CABF
    CLC                         ; CAC1
    SBC $0602                   ; CAC2
    TAX                         ; CAC5
    LDY #$04                    ; CAC6
    LDA LD578,Y                 ; CAC8
    LDY #$66                    ; CACB
    JSR DrawSpriteAt            ; CACD
    LDA $0602                   ; CAD0
    CMP #$78                    ; CAD3
    BCC LCA9C                   ; CAD5
DriveLoop:
; per frame: pads, CountFrame, DrawCar, DrawScore; A held raises the speed $0606 by 10 (to $A0) and redraws the bar; CheckTakeoff, then MoveCar once launched
    JSR JmpClrACTFun            ; CAD7
    JSR JmpBiosKeyFun           ; CADA
    JSR CountFrame              ; CADD
    JSR DrawCar                 ; CAE0
    JSR DrawScore               ; CAE3
    LDA $0620                   ; CAE6
    CMP #$02                    ; CAE9
    BNE LCAF6                   ; CAEB
    JSR MoveCar                 ; CAED
    LDA $0636                   ; CAF0
    BEQ LCAF6                   ; CAF3
    RTS                         ; CAF5
LCAF6:
    LDA $0620                   ; CAF6
    CMP #$01                    ; CAF9
    BNE LCB00                   ; CAFB
    JSR CheckTakeoff            ; CAFD
LCB00:
    LDA PadHeld                 ; CB00
    AND #$80                    ; CB02
    BEQ LCB25                   ; CB04
    LDA $0620                   ; CB06
    CMP #$02                    ; CB09
    BEQ LCB25                   ; CB0B
    LDA #$01                    ; CB0D
    STA $0620                   ; CB0F
    LDA $0606                   ; CB12
    CMP #$A0                    ; CB15
    BCS LCB25                   ; CB17
    LDA $0606                   ; CB19
    CLC                         ; CB1C
    ADC #$0A                    ; CB1D
    STA $0606                   ; CB1F
    JSR DrawSpeedBar            ; CB22
LCB25:
    JSR EndFrame                ; CB25
    JMP DriveLoop               ; CB28
    .byte $20,$49,$E5,$60,$60
JudgeLanding:
; car X - 6 against the landing piece ($0624 * 8 + $61 to + $7A): inside is a win (wins $0630 + 1 up to 99, sound $12), else SetLoseResult
    LDA $060C                   ; CB30
    SEC                         ; CB33
    SBC #$06                    ; CB34
    STA $0618                   ; CB36
    ASL $0624                   ; CB39
    ASL $0624                   ; CB3C
    ASL $0624                   ; CB3F
    LDA $0624                   ; CB42
    CLC                         ; CB45
    ADC #$61                    ; CB46
    CMP $0618                   ; CB48
    BCC LCB50                   ; CB4B
    JMP SetLoseResult           ; CB4D
LCB50:
    LDA $0624                   ; CB50
    CLC                         ; CB53
    ADC #$7A                    ; CB54
    CMP $0618                   ; CB56
    BCS LCB5E                   ; CB59
    JMP SetLoseResult           ; CB5B
LCB5E:
    LDX #$0A                    ; CB5E
    LDA LD58D,X                 ; CB60
    STA $062C                   ; CB63
    LDX #$05                    ; CB66
    LDA LD578,X                 ; CB68
    STA $0632                   ; CB6B
    LDA $0630                   ; CB6E
    CMP #$63                    ; CB71
    BEQ LCB7E                   ; CB73
    CLC                         ; CB75
    INC $0630                   ; CB76
    LDA #$12                    ; CB79
    STA $05CD                   ; CB7B
LCB7E:
    JMP ShowJumpResult          ; CB7E
    .byte $60
SetLoseResult:
; result sprite for a loss, sound $10, then ShowJumpResult
    LDX #$09                    ; CB82
    LDA LD58D,X                 ; CB84
    STA $062C                   ; CB87
    LDX #$06                    ; CB8A
    LDA LD578,X                 ; CB8C
    STA $0632                   ; CB8F
    LDA #$10                    ; CB92
    STA $05CD                   ; CB94
    JMP ShowJumpResult          ; CB97
ShowJumpResult:
; reset the frame counter, ClearPathEnd, attempts $062E + 1; loop drawing the car, the result and four sprites replaying the recorded path until B is pressed
    LDA #$00                    ; CB9A
    STA $0600                   ; CB9C
    STA $0601                   ; CB9F
    JSR ClearPathEnd            ; CBA2
    LDA $062E                   ; CBA5
    CMP #$63                    ; CBA8
    BNE LCBB4                   ; CBAA
    LDA #$00                    ; CBAC
    STA $062E                   ; CBAE
    STA $0630                   ; CBB1
LCBB4:
    CLC                         ; CBB4
    INC $062E                   ; CBB5
LCBB8:
    JSR EndFrame                ; CBB8
    JSR JmpClrACTFun            ; CBBB
    JSR JmpBiosKeyFun           ; CBBE
    JSR CountFrame              ; CBC1
    JSR DrawScore               ; CBC4
    LDA $062C                   ; CBC7
    LDX $060C                   ; CBCA
    LDY $060E                   ; CBCD
    JSR DrawSpriteAt            ; CBD0
    LDA $0600                   ; CBD3
    AND #$10                    ; CBD6
    LSR A                       ; CBD8
    LSR A                       ; CBD9
    LSR A                       ; CBDA
    LSR A                       ; CBDB
    CMP #$01                    ; CBDC
    BEQ LCBF6                   ; CBDE
    LDX #$03                    ; CBE0
    LDA LD578,X                 ; CBE2
    LDX #$6E                    ; CBE5
    LDY #$5A                    ; CBE7
    JSR DrawSpriteAt            ; CBE9
    LDA $0632                   ; CBEC
    LDX #$8C                    ; CBEF
    LDY #$5A                    ; CBF1
    JSR DrawSpriteAt            ; CBF3
LCBF6:
    LDA $0600                   ; CBF6
    LSR A                       ; CBF9
    TAX                         ; CBFA
    LDA $071C,X                 ; CBFB
    CMP #$FF                    ; CBFE
    BNE LCC05                   ; CC00
    JMP LCC24                   ; CC02
LCC05:
    SEC                         ; CC05
    SBC #$04                    ; CC06
    STA $061A                   ; CC08
    LDA $0600                   ; CC0B
    LSR A                       ; CC0E
    TAX                         ; CC0F
    LDA $0638,X                 ; CC10
    STA $0618                   ; CC13
    LDX #$00                    ; CC16
    LDA LD589,X                 ; CC18
    LDX $0618                   ; CC1B
    LDY $061A                   ; CC1E
    JSR DrawSpriteAt            ; CC21
LCC24:
    LDA $0600                   ; CC24
    CMP #$06                    ; CC27
    BCS LCC2E                   ; CC29
    JMP LCCD6                   ; CC2B
LCC2E:
    LDA $0600                   ; CC2E
    SEC                         ; CC31
    SBC #$06                    ; CC32
    LSR A                       ; CC34
    STA $0618                   ; CC35
    TAX                         ; CC38
    LDA $0638,X                 ; CC39
    STA $061A                   ; CC3C
    CMP #$FF                    ; CC3F
    BNE LCC46                   ; CC41
    JMP LCC5B                   ; CC43
LCC46:
    LDX $0618                   ; CC46
    LDA $071C,X                 ; CC49
    SEC                         ; CC4C
    SBC #$04                    ; CC4D
    TAY                         ; CC4F
    LDX #$01                    ; CC50
    LDA LD589,X                 ; CC52
    LDX $061A                   ; CC55
    JSR DrawSpriteAt            ; CC58
LCC5B:
    LDA #$06                    ; CC5B
    ASL A                       ; CC5D
    CMP $0600                   ; CC5E
    BCS LCCD6                   ; CC61
    LDA $0600                   ; CC63
    SEC                         ; CC66
    SBC #$06                    ; CC67
    SBC #$06                    ; CC69
    LSR A                       ; CC6B
    STA $0618                   ; CC6C
    TAX                         ; CC6F
    LDA $0638,X                 ; CC70
    STA $061A                   ; CC73
    CMP #$FF                    ; CC76
    BNE LCC7D                   ; CC78
    JMP LCC92                   ; CC7A
LCC7D:
    LDX $0618                   ; CC7D
    LDA $071C,X                 ; CC80
    SEC                         ; CC83
    SBC #$04                    ; CC84
    TAY                         ; CC86
    LDX #$02                    ; CC87
    LDA LD589,X                 ; CC89
    LDX $061A                   ; CC8C
    JSR DrawSpriteAt            ; CC8F
LCC92:
    LDA #$06                    ; CC92
    ASL A                       ; CC94
    CLC                         ; CC95
    ADC #$06                    ; CC96
    CMP $0600                   ; CC98
    BCS LCCD6                   ; CC9B
    LDA $0600                   ; CC9D
    SEC                         ; CCA0
    SBC #$06                    ; CCA1
    SBC #$06                    ; CCA3
    SBC #$06                    ; CCA5
    LSR A                       ; CCA7
    STA $0618                   ; CCA8
    TAX                         ; CCAB
    LDA $0638,X                 ; CCAC
    STA $061A                   ; CCAF
    CMP #$FF                    ; CCB2
    BNE LCCC1                   ; CCB4
    LDA #$00                    ; CCB6
    STA $0600                   ; CCB8
    STA $0601                   ; CCBB
    JMP LCCD6                   ; CCBE
LCCC1:
    LDX $0618                   ; CCC1
    LDA $071C,X                 ; CCC4
    SEC                         ; CCC7
    SBC #$04                    ; CCC8
    TAY                         ; CCCA
    LDX #$03                    ; CCCB
    LDA LD589,X                 ; CCCD
    LDX $061A                   ; CCD0
    JSR DrawSpriteAt            ; CCD3
LCCD6:
    LDA PadPressed              ; CCD6
    AND #$40                    ; CCD8
    BEQ LCCE5                   ; CCDA
    JSR ClearObjectsAndPalette  ; CCDC
    LDA #$01                    ; CCDF
    STA $0636                   ; CCE1
    RTS                         ; CCE4
LCCE5:
    JMP LCBB8                   ; CCE5
DrawScore:
; wins $0630 and attempts $062E as two digits each (divide by 10) with DrawSpriteAt
    LDA $0630                   ; CCE8
    STA $0610                   ; CCEB
    LDA #$0A                    ; CCEE
    STA $0612                   ; CCF0
    LDA #$00                    ; CCF3
    STA $0616                   ; CCF5
    LDY #$10                    ; CCF8
    CLC                         ; CCFA
    ROL $0610                   ; CCFB
    ROL $0611                   ; CCFE
LCD01:
    ROL $0616                   ; CD01
    BCS LCD0E                   ; CD04
    LDA $0616                   ; CD06
    CMP $0612                   ; CD09
    BCC LCD18                   ; CD0C
LCD0E:
    LDA $0616                   ; CD0E
    SBC $0612                   ; CD11
    STA $0616                   ; CD14
    SEC                         ; CD17
LCD18:
    ROL $0610                   ; CD18
    ROL $0611                   ; CD1B
    DEY                         ; CD1E
    BNE LCD01                   ; CD1F
    LDX $0610                   ; CD21
    LDA LD57F,X                 ; CD24
    LDX #$D6                    ; CD27
    LDY #$D3                    ; CD29
    JSR DrawSpriteAt            ; CD2B
    LDX $0616                   ; CD2E
    LDA LD57F,X                 ; CD31
    LDX #$DE                    ; CD34
    LDY #$D3                    ; CD36
    JSR DrawSpriteAt            ; CD38
    LDA $062E                   ; CD3B
    STA $0610                   ; CD3E
    LDA #$0A                    ; CD41
    STA $0612                   ; CD43
    LDA #$00                    ; CD46
    STA $0616                   ; CD48
    LDY #$10                    ; CD4B
    CLC                         ; CD4D
    ROL $0610                   ; CD4E
    ROL $0611                   ; CD51
LCD54:
    ROL $0616                   ; CD54
    BCS LCD61                   ; CD57
    LDA $0616                   ; CD59
    CMP $0612                   ; CD5C
    BCC LCD6B                   ; CD5F
LCD61:
    LDA $0616                   ; CD61
    SBC $0612                   ; CD64
    STA $0616                   ; CD67
    SEC                         ; CD6A
LCD6B:
    ROL $0610                   ; CD6B
    ROL $0611                   ; CD6E
    DEY                         ; CD71
    BNE LCD54                   ; CD72
    LDX $0610                   ; CD74
    LDA LD57F,X                 ; CD77
    LDX #$EE                    ; CD7A
    LDY #$D3                    ; CD7C
    JSR DrawSpriteAt            ; CD7E
    LDX $0616                   ; CD81
    LDA LD57F,X                 ; CD84
    LDX #$F6                    ; CD87
    LDY #$D3                    ; CD89
    JSR DrawSpriteAt            ; CD8B
    RTS                         ; CD8E
ClearPathEnd:
; find the end of the path record $0638 and set the entries from 4 before it to 20 after it to $FF
    LDA #$FF                    ; CD8F
    STA $0602                   ; CD91
LCD94:
    CLC                         ; CD94
    INC $0602                   ; CD95
    LDA $0602                   ; CD98
    CMP #$FE                    ; CD9B
    BCS LCDA9                   ; CD9D
    LDX $0602                   ; CD9F
    LDA $0638,X                 ; CDA2
    CMP #$FF                    ; CDA5
    BNE LCD94                   ; CDA7
LCDA9:
    LDA $0602                   ; CDA9
    CMP #$04                    ; CDAC
    BCC LCDDA                   ; CDAE
    LDA $0602                   ; CDB0
    SEC                         ; CDB3
    SBC #$04                    ; CDB4
    STA $0604                   ; CDB6
    LDA $0602                   ; CDB9
    CLC                         ; CDBC
    ADC #$14                    ; CDBD
    STA $0602                   ; CDBF
LCDC2:
    LDA $0604                   ; CDC2
    TAX                         ; CDC5
    LDA #$FF                    ; CDC6
    STA $0638,X                 ; CDC8
    STA $071C,X                 ; CDCB
    CLC                         ; CDCE
    INC $0604                   ; CDCF
    LDA $0604                   ; CDD2
    CMP $0602                   ; CDD5
    BCC LCDC2                   ; CDD8
LCDDA:
    RTS                         ; CDDA
MoveCar:
; X < $40: along the road by SpeedToPixelStep of the speed; X < $56: up the ramp; then in the air by $0608/$060A until Y >= $AA (JudgeLanding) or X >= $FA (SetLoseResult)
    LDA $0606                   ; CDDB
    CMP #$00                    ; CDDE
    BNE LCDE5                   ; CDE0
    JMP LCF85                   ; CDE2
LCDE5:
    LDA $060C                   ; CDE5
    CMP #$40                    ; CDE8
    BCS LCE02                   ; CDEA
    LDA $0606                   ; CDEC
    JSR SpeedToPixelStep        ; CDEF
    STA $0618                   ; CDF2
    LDA $060C                   ; CDF5
    CLC                         ; CDF8
    ADC $0618                   ; CDF9
    STA $060C                   ; CDFC
    JMP LCF85                   ; CDFF
LCE02:
    LDA $060C                   ; CE02
    CMP #$56                    ; CE05
    BCS LCE26                   ; CE07
    LDA $0608                   ; CE09
    JSR SpeedToPixelStep        ; CE0C
    STA $0618                   ; CE0F
    CLC                         ; CE12
    ADC $060C                   ; CE13
    STA $060C                   ; CE16
    LDA $060E                   ; CE19
    SEC                         ; CE1C
    SBC $0618                   ; CE1D
    STA $060E                   ; CE20
    JMP LCF85                   ; CE23
LCE26:
    LDA $062A                   ; CE26
    CMP #$00                    ; CE29
    BNE LCE35                   ; CE2B
    JSR RecordTakeoffFrame      ; CE2D
    LDA #$01                    ; CE30
    STA $062A                   ; CE32
LCE35:
    LDA $060E                   ; CE35
    CMP #$AA                    ; CE38
    BCC LCE46                   ; CE3A
    LDX #$FF                    ; CE3C
    LDY #$FF                    ; CE3E
    JSR RecordCarPath           ; CE40
    JMP JudgeLanding            ; CE43
LCE46:
    LDA $060C                   ; CE46
    CMP #$FA                    ; CE49
    BCC LCE57                   ; CE4B
    LDX #$FF                    ; CE4D
    LDY #$FF                    ; CE4F
    JSR RecordCarPath           ; CE51
    JMP SetLoseResult           ; CE54
LCE57:
    LDA $0608                   ; CE57
    JSR SpeedToPixelStep        ; CE5A
    CLC                         ; CE5D
    ADC $060C                   ; CE5E
    STA $060C                   ; CE61
    JSR GetFramesSinceTakeoff   ; CE64
    STA $0610                   ; CE67
    LDA #$05                    ; CE6A
    STA $0612                   ; CE6C
    LDA #$00                    ; CE6F
    STA $0616                   ; CE71
    LDY #$10                    ; CE74
    CLC                         ; CE76
    ROL $0610                   ; CE77
    ROL $0611                   ; CE7A
LCE7D:
    ROL $0616                   ; CE7D
    BCS LCE8A                   ; CE80
    LDA $0616                   ; CE82
    CMP $0612                   ; CE85
    BCC LCE94                   ; CE88
LCE8A:
    LDA $0616                   ; CE8A
    SBC $0612                   ; CE8D
    STA $0616                   ; CE90
    SEC                         ; CE93
LCE94:
    ROL $0610                   ; CE94
    ROL $0611                   ; CE97
    DEY                         ; CE9A
    BNE LCE7D                   ; CE9B
    LDA $0616                   ; CE9D
    CMP #$00                    ; CEA0
    BNE LCEA7                   ; CEA2
    JMP LCEAA                   ; CEA4
LCEA7:
    JMP LCF5B                   ; CEA7
LCEAA:
    LDA $060B                   ; CEAA
    CMP #$00                    ; CEAD
    BNE LCF15                   ; CEAF
    LDA GetFramesSinceTakeoff   ; CEB1
    STA $0610                   ; CEB4
    LDA #$0C                    ; CEB7
    STA $0612                   ; CEB9
    LDA #$00                    ; CEBC
    STA $0616                   ; CEBE
    LDY #$10                    ; CEC1
    CLC                         ; CEC3
    ROL $0610                   ; CEC4
    ROL $0611                   ; CEC7
LCECA:
    ROL $0616                   ; CECA
    BCS LCED7                   ; CECD
    LDA $0616                   ; CECF
    CMP $0612                   ; CED2
    BCC LCEE1                   ; CED5
LCED7:
    LDA $0616                   ; CED7
    SBC $0612                   ; CEDA
    STA $0616                   ; CEDD
    SEC                         ; CEE0
LCEE1:
    ROL $0610                   ; CEE1
    ROL $0611                   ; CEE4
    DEY                         ; CEE7
    BNE LCECA                   ; CEE8
    CLC                         ; CEEA
    INC $0610                   ; CEEB
    LDA $060A                   ; CEEE
    CMP $0610                   ; CEF1
    BCS LCF08                   ; CEF4
    LDA #$01                    ; CEF6
    STA $060B                   ; CEF8
    LDA $0610                   ; CEFB
    SEC                         ; CEFE
    SBC $060A                   ; CEFF
    STA $060A                   ; CF02
    JMP LCF5B                   ; CF05
LCF08:
    LDA $060A                   ; CF08
    SEC                         ; CF0B
    SBC $0610                   ; CF0C
    STA $060A                   ; CF0F
    JMP LCF5B                   ; CF12
LCF15:
    LDA GetFramesSinceTakeoff   ; CF15
    STA $0610                   ; CF18
    LDA #$0C                    ; CF1B
    STA $0612                   ; CF1D
    LDA #$00                    ; CF20
    STA $0616                   ; CF22
    LDY #$10                    ; CF25
    CLC                         ; CF27
    ROL $0610                   ; CF28
    ROL $0611                   ; CF2B
LCF2E:
    ROL $0616                   ; CF2E
    BCS LCF3B                   ; CF31
    LDA $0616                   ; CF33
    CMP $0612                   ; CF36
    BCC LCF45                   ; CF39
LCF3B:
    LDA $0616                   ; CF3B
    SBC $0612                   ; CF3E
    STA $0616                   ; CF41
    SEC                         ; CF44
LCF45:
    ROL $0610                   ; CF45
    ROL $0611                   ; CF48
    DEY                         ; CF4B
    BNE LCF2E                   ; CF4C
    CLC                         ; CF4E
    INC $0610                   ; CF4F
    LDA $060A                   ; CF52
    ADC $0610                   ; CF55
    STA $060A                   ; CF58
LCF5B:
    LDA $060B                   ; CF5B
    CMP #$00                    ; CF5E
    BNE LCF78                   ; CF60
    LDA $060A                   ; CF62
    JSR SpeedToPixelStep        ; CF65
    STA $0618                   ; CF68
    LDA $060E                   ; CF6B
    SEC                         ; CF6E
    SBC $0618                   ; CF6F
    STA $060E                   ; CF72
    JMP LCF85                   ; CF75
LCF78:
    LDA $060A                   ; CF78
    JSR SpeedToPixelStep        ; CF7B
    CLC                         ; CF7E
    ADC $060E                   ; CF7F
    STA $060E                   ; CF82
LCF85:
    RTS                         ; CF85
GetFramesSinceTakeoff:
; A = frame counter $0600 - $0626
    LDA $0600                   ; CF86
    STA $0610                   ; CF89
    LDA $0601                   ; CF8C
    STA $0611                   ; CF8F
    LDA $0626                   ; CF92
    STA $0612                   ; CF95
    LDA $0601                   ; CF98
    STA $0613                   ; CF9B
    LDA $0610                   ; CF9E
    SEC                         ; CFA1
    SBC $0612                   ; CFA2
    STA $061C                   ; CFA5
    LDA $0611                   ; CFA8
    SBC $0613                   ; CFAB
    STA $061D                   ; CFAE
    LDA $061C                   ; CFB1
    RTS                         ; CFB4
RecordTakeoffFrame:
; $0626/$0627 = frame counter $0600/$0601
    LDA $0600                   ; CFB5
    STA $0626                   ; CFB8
    LDA $0601                   ; CFBB
    STA $0627                   ; CFBE
    RTS                         ; CFC1
SpeedToPixelStep:
; A = speed: A / 40 pixels, plus 1 on some frames by the remainder and the frame counter
    STA $0610                   ; CFC2
    LDA #$A0                    ; CFC5
    LSR A                       ; CFC7
    LSR A                       ; CFC8
    STA $0612                   ; CFC9
    LDA #$00                    ; CFCC
    STA $0616                   ; CFCE
    LDY #$10                    ; CFD1
    CLC                         ; CFD3
    ROL $0610                   ; CFD4
    ROL $0611                   ; CFD7
LCFDA:
    ROL $0616                   ; CFDA
    BCS LCFE7                   ; CFDD
    LDA $0616                   ; CFDF
    CMP $0612                   ; CFE2
    BCC LCFF1                   ; CFE5
LCFE7:
    LDA $0616                   ; CFE7
    SBC $0612                   ; CFEA
    STA $0616                   ; CFED
    SEC                         ; CFF0
LCFF1:
    ROL $0610                   ; CFF1
    ROL $0611                   ; CFF4
    DEY                         ; CFF7
    BNE LCFDA                   ; CFF8
    LDA $0616                   ; CFFA
    CMP #$14                    ; CFFD
    BCC LD004                   ; CFFF
    JMP LD007                   ; D001
LD004:
    JMP LD090                   ; D004
LD007:
    LDA #$28                    ; D007
    CLC                         ; D009
    SBC $0616                   ; D00A
    STA $0612                   ; D00D
    LDA $0616                   ; D010
    STA $0618                   ; D013
    LDA #$00                    ; D016
    STA $061C                   ; D018
    LDY #$10                    ; D01B
    CLC                         ; D01D
    ROL $0618                   ; D01E
    ROL $0619                   ; D021
LD024:
    ROL $061C                   ; D024
    BCS LD031                   ; D027
    LDA $061C                   ; D029
    CMP $0612                   ; D02C
    BCC LD03B                   ; D02F
LD031:
    LDA $061C                   ; D031
    SBC $0612                   ; D034
    STA $061C                   ; D037
    SEC                         ; D03A
LD03B:
    ROL $0618                   ; D03B
    ROL $0619                   ; D03E
    DEY                         ; D041
    BNE LD024                   ; D042
    CLC                         ; D044
    INC $0618                   ; D045
    LDA $0600                   ; D048
    STA $061C                   ; D04B
    LDA #$00                    ; D04E
    STA $0616                   ; D050
    LDY #$10                    ; D053
    CLC                         ; D055
    ROL $061C                   ; D056
    ROL $061D                   ; D059
LD05C:
    ROL $0616                   ; D05C
    BCS LD069                   ; D05F
    LDA $0616                   ; D061
    CMP $0618                   ; D064
    BCC LD073                   ; D067
LD069:
    LDA $0616                   ; D069
    SBC $0618                   ; D06C
    STA $0616                   ; D06F
    SEC                         ; D072
LD073:
    ROL $061C                   ; D073
    ROL $061D                   ; D076
    DEY                         ; D079
    BNE LD05C                   ; D07A
    LDA $0616                   ; D07C
    CMP #$00                    ; D07F
    BEQ LD086                   ; D081
    JMP LD089                   ; D083
LD086:
    JMP LD110                   ; D086
LD089:
    CLC                         ; D089
    INC $0610                   ; D08A
    JMP LD110                   ; D08D
LD090:
    LDA #$28                    ; D090
    CLC                         ; D092
    SBC $0616                   ; D093
    STA $0612                   ; D096
    LDA $0616                   ; D099
    STA $0618                   ; D09C
    LDA #$00                    ; D09F
    STA $061C                   ; D0A1
    LDY #$10                    ; D0A4
    CLC                         ; D0A6
    ROL $0612                   ; D0A7
    ROL $0613                   ; D0AA
LD0AD:
    ROL $061C                   ; D0AD
    BCS LD0BA                   ; D0B0
    LDA $061C                   ; D0B2
    CMP $0618                   ; D0B5
    BCC LD0C4                   ; D0B8
LD0BA:
    LDA $061C                   ; D0BA
    SBC $0618                   ; D0BD
    STA $061C                   ; D0C0
    SEC                         ; D0C3
LD0C4:
    ROL $0612                   ; D0C4
    ROL $0613                   ; D0C7
    DEY                         ; D0CA
    BNE LD0AD                   ; D0CB
    CLC                         ; D0CD
    INC $0618                   ; D0CE
    LDA $0600                   ; D0D1
    STA $061C                   ; D0D4
    LDA #$00                    ; D0D7
    STA $0616                   ; D0D9
    LDY #$10                    ; D0DC
    CLC                         ; D0DE
    ROL $061C                   ; D0DF
    ROL $061D                   ; D0E2
LD0E5:
    ROL $0616                   ; D0E5
    BCS LD0F2                   ; D0E8
    LDA $0616                   ; D0EA
    CMP $0618                   ; D0ED
    BCC LD0FC                   ; D0F0
LD0F2:
    LDA $0616                   ; D0F2
    SBC $0618                   ; D0F5
    STA $0616                   ; D0F8
    SEC                         ; D0FB
LD0FC:
    ROL $061C                   ; D0FC
    ROL $061D                   ; D0FF
    DEY                         ; D102
    BNE LD0E5                   ; D103
    LDA $0616                   ; D105
    CMP #$00                    ; D108
    BNE LD110                   ; D10A
    CLC                         ; D10C
    INC $0610                   ; D10D
LD110:
    LDA $0610                   ; D110
    RTS                         ; D113
PlaceLandingPiece:
; erase the 4x4 road piece at $034C, then redraw it (frame counter mod 9) * 2 tiles further right; offset kept in $0624
    LDA #$50                    ; D114
    STA $04                     ; D116
    LDA #$03                    ; D118
    STA $05                     ; D11A
    STA $03                     ; D11C
    LDA #$4C                    ; D11E
    STA $02                     ; D120
    LDA #$04                    ; D122
    STA $06                     ; D124
    STA $07                     ; D126
    JSR QueueScreenBlockTwice   ; D128
    JSR EndFrame                ; D12B
    LDA $0600                   ; D12E
    STA $0610                   ; D131
    LDA #$09                    ; D134
    STA $0612                   ; D136
    LDA #$00                    ; D139
    STA $0616                   ; D13B
    LDY #$10                    ; D13E
    CLC                         ; D140
    ROL $0610                   ; D141
    ROL $0611                   ; D144
LD147:
    ROL $0616                   ; D147
    BCS LD154                   ; D14A
    LDA $0616                   ; D14C
    CMP $0612                   ; D14F
    BCC LD15E                   ; D152
LD154:
    LDA $0616                   ; D154
    SBC $0612                   ; D157
    STA $0616                   ; D15A
    SEC                         ; D15D
LD15E:
    ROL $0610                   ; D15E
    ROL $0611                   ; D161
    DEY                         ; D164
    BNE LD147                   ; D165
    ASL $0616                   ; D167
    LDA $0616                   ; D16A
    STA $0624                   ; D16D
    LDA #$4C                    ; D170
    STA $04                     ; D172
    LDA #$03                    ; D174
    STA $05                     ; D176
    STA $03                     ; D178
    LDA $0616                   ; D17A
    CLC                         ; D17D
    ADC #$4C                    ; D17E
    STA $02                     ; D180
    LDA #$04                    ; D182
    STA $06                     ; D184
    STA $07                     ; D186
    JSR QueueScreenBlockTwice   ; D188
    RTS                         ; D18B
CheckTakeoff:
; while A is held the speed changes; once it stops changing, $0620 = 2, flight speeds $0608/$060A = (speed / 10) * 7, launch frame, sound $11
    LDA $0606                   ; D18C
    CMP $0622                   ; D18F
    BEQ LD19D                   ; D192
    LDA $0606                   ; D194
    STA $0622                   ; D197
    JMP LD214                   ; D19A
LD19D:
    LDA #$02                    ; D19D
    STA $0620                   ; D19F
    LDA $0606                   ; D1A2
    STA $0610                   ; D1A5
    LDA #$0A                    ; D1A8
    STA $0612                   ; D1AA
    LDA #$00                    ; D1AD
    STA $0616                   ; D1AF
    LDY #$10                    ; D1B2
    CLC                         ; D1B4
    ROL $0610                   ; D1B5
    ROL $0611                   ; D1B8
LD1BB:
    ROL $0616                   ; D1BB
    BCS LD1C8                   ; D1BE
    LDA $0616                   ; D1C0
    CMP $0612                   ; D1C3
    BCC LD1D2                   ; D1C6
LD1C8:
    LDA $0616                   ; D1C8
    SBC $0612                   ; D1CB
    STA $0616                   ; D1CE
    SEC                         ; D1D1
LD1D2:
    ROL $0610                   ; D1D2
    ROL $0611                   ; D1D5
    DEY                         ; D1D8
    BNE LD1BB                   ; D1D9
    LDA #$07                    ; D1DB
    STA $0612                   ; D1DD
    LDA #$00                    ; D1E0
    STA $061C                   ; D1E2
    LDY #$08                    ; D1E5
LD1E7:
    LSR $0610                   ; D1E7
    BCC LD1F0                   ; D1EA
    CLC                         ; D1EC
    ADC $0612                   ; D1ED
LD1F0:
    ROR A                       ; D1F0
    ROR $061C                   ; D1F1
    DEY                         ; D1F4
    BNE LD1E7                   ; D1F5
    STA $061D                   ; D1F7
    LDA $061C                   ; D1FA
    STA $0608                   ; D1FD
    STA $060A                   ; D200
    LDA $0600                   ; D203
    STA $0628                   ; D206
    LDA $0601                   ; D209
    STA $0629                   ; D20C
    LDA #$11                    ; D20F
    STA $05CD                   ; D211
LD214:
    RTS                         ; D214
RecordCarPath:
; X/Y into the path record $0638/$071C at index (frames since launch) / 2
    STX $0618                   ; D215
    STY $061A                   ; D218
    LDA $0600                   ; D21B
    STA $0610                   ; D21E
    LDA $0628                   ; D221
    STA $0612                   ; D224
    LDA $0610                   ; D227
    SEC                         ; D22A
    SBC $0612                   ; D22B
    STA $061C                   ; D22E
    LDA $0611                   ; D231
    SBC $0613                   ; D234
    STA $061D                   ; D237
    LDA $061C                   ; D23A
    LSR A                       ; D23D
    CMP #$E4                    ; D23E
    BCC LD244                   ; D240
    LDA #$00                    ; D242
LD244:
    TAX                         ; D244
    LDA $0618                   ; D245
    STA $0638,X                 ; D248
    LDA $061A                   ; D24B
    STA $071C,X                 ; D24E
    RTS                         ; D251
DrawCar:
; RecordCarPath, then pick the car frame from the table at $D58D by speed and position (road, ramp, air) and DrawCarFrame
    LDA $0606                   ; D252
    CMP #$00                    ; D255
    BNE LD264                   ; D257
    LDX #$00                    ; D259
    LDA LD58D,X                 ; D25B
    STA $0618                   ; D25E
    JMP DrawCarFrame            ; D261
LD264:
    LDY $060E                   ; D264
    LDX $060C                   ; D267
    JSR RecordCarPath           ; D26A
    LDA $060C                   ; D26D
    CMP #$40                    ; D270
    BCS LD29C                   ; D272
    LDA $0600                   ; D274
    AND #$04                    ; D277
    STA $061A                   ; D279
    LDA $0600                   ; D27C
    AND #$01                    ; D27F
    CMP $061A                   ; D281
    BEQ LD291                   ; D284
    LDX #$01                    ; D286
    LDA LD58D,X                 ; D288
    STA $0618                   ; D28B
    JMP DrawCarFrame            ; D28E
LD291:
    LDX #$02                    ; D291
    LDA LD58D,X                 ; D293
    STA $0618                   ; D296
    JMP DrawCarFrame            ; D299
LD29C:
    LDA $060C                   ; D29C
    CMP #$56                    ; D29F
    BCS LD2CC                   ; D2A1
    LDA $060C                   ; D2A3
    SEC                         ; D2A6
    SBC #$08                    ; D2A7
    CMP #$40                    ; D2A9
    BCC LD2B8                   ; D2AB
    LDX #$07                    ; D2AD
    LDA LD58D,X                 ; D2AF
    STA $0618                   ; D2B2
    JMP DrawCarFrame            ; D2B5
LD2B8:
    LDA $060C                   ; D2B8
    SEC                         ; D2BB
    SBC #$40                    ; D2BC
    LSR A                       ; D2BE
    CLC                         ; D2BF
    ADC #$03                    ; D2C0
    TAX                         ; D2C2
    LDA LD58D,X                 ; D2C3
    STA $0618                   ; D2C6
    JMP DrawCarFrame            ; D2C9
LD2CC:
    LDA $0606                   ; D2CC
    STA $0610                   ; D2CF
    LDA #$07                    ; D2D2
    STA $0612                   ; D2D4
    LDA #$00                    ; D2D7
    STA $0616                   ; D2D9
    LDY #$10                    ; D2DC
    CLC                         ; D2DE
    ROL $0610                   ; D2DF
    ROL $0611                   ; D2E2
LD2E5:
    ROL $0616                   ; D2E5
    BCS LD2F2                   ; D2E8
    LDA $0616                   ; D2EA
    CMP $0612                   ; D2ED
    BCC LD2FC                   ; D2F0
LD2F2:
    LDA $0616                   ; D2F2
    SBC $0612                   ; D2F5
    STA $0616                   ; D2F8
    SEC                         ; D2FB
LD2FC:
    ROL $0610                   ; D2FC
    ROL $0611                   ; D2FF
    DEY                         ; D302
    BNE LD2E5                   ; D303
    LDA $060C                   ; D305
    SEC                         ; D308
    SBC #$56                    ; D309
    STA $061A                   ; D30B
    LDA #$00                    ; D30E
    STA $0616                   ; D310
    LDY #$10                    ; D313
    CLC                         ; D315
    ROL $061A                   ; D316
    ROL $061B                   ; D319
LD31C:
    ROL $0616                   ; D31C
    BCS LD329                   ; D31F
    LDA $0616                   ; D321
    CMP $0610                   ; D324
    BCC LD333                   ; D327
LD329:
    LDA $0616                   ; D329
    SBC $0610                   ; D32C
    STA $0616                   ; D32F
    SEC                         ; D332
LD333:
    ROL $061A                   ; D333
    ROL $061B                   ; D336
    DEY                         ; D339
    BNE LD31C                   ; D33A
    LDA #$07                    ; D33C
    SEC                         ; D33E
    SBC $061A                   ; D33F
    TAX                         ; D342
    LDA LD58D,X                 ; D343
    STA $0618                   ; D346
DrawCarFrame:
; DrawSpriteAt frame $0618 at the car position $060C/$060E
    LDX $060C                   ; D349
    LDY $060E                   ; D34C
    LDA $0618                   ; D34F
    JSR DrawSpriteAt            ; D352
    RTS                         ; D355
DrawSpeedBar:
; speed $0606 / 40 full colour bands of 4 blocks, then the remainder / 10 blocks, with QueueScreenBlock
    LDA $0606                   ; D356
    STA $0610                   ; D359
    LDA #$28                    ; D35C
    STA $0618                   ; D35E
    LDA #$00                    ; D361
    STA $0616                   ; D363
    LDY #$10                    ; D366
    CLC                         ; D368
    ROL $0610                   ; D369
    ROL $0611                   ; D36C
LD36F:
    ROL $0616                   ; D36F
    BCS LD37C                   ; D372
    LDA $0616                   ; D374
    CMP $0618                   ; D377
    BCC LD386                   ; D37A
LD37C:
    LDA $0616                   ; D37C
    SBC $0618                   ; D37F
    STA $0616                   ; D382
    SEC                         ; D385
LD386:
    ROL $0610                   ; D386
    ROL $0611                   ; D389
    DEY                         ; D38C
    BNE LD36F                   ; D38D
    LDA #$0A                    ; D38F
    STA $0618                   ; D391
    LDA #$00                    ; D394
    STA $0612                   ; D396
    LDY #$10                    ; D399
    CLC                         ; D39B
    ROL $0616                   ; D39C
    ROL $0617                   ; D39F
LD3A2:
    ROL $0612                   ; D3A2
    BCS LD3AF                   ; D3A5
    LDA $0612                   ; D3A7
    CMP $0618                   ; D3AA
    BCC LD3B9                   ; D3AD
LD3AF:
    LDA $0612                   ; D3AF
    SBC $0618                   ; D3B2
    STA $0612                   ; D3B5
    SEC                         ; D3B8
LD3B9:
    ROL $0616                   ; D3B9
    ROL $0617                   ; D3BC
    DEY                         ; D3BF
    BNE LD3A2                   ; D3C0
    LDA #$00                    ; D3C2
    STA $0602                   ; D3C4
    LDA #$04                    ; D3C7
    STA $0614                   ; D3C9
    LDA $0610                   ; D3CC
    CMP #$00                    ; D3CF
    BNE LD3D9                   ; D3D1
    LDA $0616                   ; D3D3
    STA $0614                   ; D3D6
LD3D9:
    CLC                         ; D3D9
    INC $0602                   ; D3DA
    LDA #$25                    ; D3DD
    STA $04                     ; D3DF
    LDA #$00                    ; D3E1
    STA $05                     ; D3E3
    STA $03                     ; D3E5
    LDA $0602                   ; D3E7
    ADC #$24                    ; D3EA
    STA $02                     ; D3EC
    LDA #$01                    ; D3EE
    STA $06                     ; D3F0
    LDA #$02                    ; D3F2
    STA $07                     ; D3F4
    JSR QueueScreenBlock        ; D3F6
    LDA $0602                   ; D3F9
    CMP $0614                   ; D3FC
    BNE LD3D9                   ; D3FF
    JSR EndFrame                ; D401
    LDA $0610                   ; D404
    CMP #$00                    ; D407
    BNE LD40E                   ; D409
    JMP LD4F1                   ; D40B
LD40E:
    LDA #$04                    ; D40E
    CLC                         ; D410
    ADC $0602                   ; D411
    STA $0614                   ; D414
    LDA $0610                   ; D417
    CMP #$01                    ; D41A
    BNE LD428                   ; D41C
    LDA $0616                   ; D41E
    CLC                         ; D421
    ADC $0602                   ; D422
    STA $0614                   ; D425
LD428:
    CLC                         ; D428
    INC $0602                   ; D429
    LDA #$26                    ; D42C
    STA $04                     ; D42E
    LDA #$00                    ; D430
    STA $05                     ; D432
    STA $03                     ; D434
    LDA $0602                   ; D436
    ADC #$24                    ; D439
    STA $02                     ; D43B
    LDA #$01                    ; D43D
    STA $06                     ; D43F
    LDA #$02                    ; D441
    STA $07                     ; D443
    JSR QueueScreenBlock        ; D445
    LDA $0602                   ; D448
    CMP $0614                   ; D44B
    BNE LD428                   ; D44E
    JSR EndFrame                ; D450
    LDA $0610                   ; D453
    CMP #$01                    ; D456
    BNE LD45D                   ; D458
    JMP LD4F1                   ; D45A
LD45D:
    LDA #$04                    ; D45D
    CLC                         ; D45F
    ADC $0602                   ; D460
    STA $0614                   ; D463
    LDA $0610                   ; D466
    CMP #$02                    ; D469
    BNE LD477                   ; D46B
    LDA $0616                   ; D46D
    CLC                         ; D470
    ADC $0602                   ; D471
    STA $0614                   ; D474
LD477:
    CLC                         ; D477
    INC $0602                   ; D478
    LDA #$27                    ; D47B
    STA $04                     ; D47D
    LDA #$00                    ; D47F
    STA $05                     ; D481
    STA $03                     ; D483
    LDA $0602                   ; D485
    ADC #$24                    ; D488
    STA $02                     ; D48A
    LDA #$01                    ; D48C
    STA $06                     ; D48E
    LDA #$02                    ; D490
    STA $07                     ; D492
    JSR QueueScreenBlock        ; D494
    LDA $0602                   ; D497
    CMP $0614                   ; D49A
    BNE LD477                   ; D49D
    JSR EndFrame                ; D49F
    LDA $0610                   ; D4A2
    CMP #$02                    ; D4A5
    BNE LD4AC                   ; D4A7
    JMP LD4F1                   ; D4A9
LD4AC:
    LDA #$04                    ; D4AC
    CLC                         ; D4AE
    ADC $0602                   ; D4AF
    STA $0614                   ; D4B2
    LDA $0610                   ; D4B5
    CMP #$04                    ; D4B8
    BCS LD4C6                   ; D4BA
    LDA $0616                   ; D4BC
    CLC                         ; D4BF
    ADC $0602                   ; D4C0
    STA $0614                   ; D4C3
LD4C6:
    CLC                         ; D4C6
    INC $0602                   ; D4C7
    LDA #$28                    ; D4CA
    STA $04                     ; D4CC
    LDA #$00                    ; D4CE
    STA $05                     ; D4D0
    STA $03                     ; D4D2
    LDA $0602                   ; D4D4
    ADC #$24                    ; D4D7
    STA $02                     ; D4D9
    LDA #$01                    ; D4DB
    STA $06                     ; D4DD
    LDA #$02                    ; D4DF
    STA $07                     ; D4E1
    JSR QueueScreenBlock        ; D4E3
    LDA $0602                   ; D4E6
    CMP $0614                   ; D4E9
    BNE LD4C6                   ; D4EC
    JSR EndFrame                ; D4EE
LD4F1:
    LDA $0602                   ; D4F1
    CMP #$10                    ; D4F4
    BCC LD4F9                   ; D4F6
    RTS                         ; D4F8
LD4F9:
    CLC                         ; D4F9
    INC $0602                   ; D4FA
    LDA #$29                    ; D4FD
    STA $04                     ; D4FF
    LDA #$00                    ; D501
    STA $05                     ; D503
    STA $03                     ; D505
    LDA $0602                   ; D507
    ADC #$24                    ; D50A
    STA $02                     ; D50C
    LDA #$01                    ; D50E
    STA $06                     ; D510
    LDA #$02                    ; D512
    STA $07                     ; D514
    JSR QueueScreenBlock        ; D516
    LDA $0602                   ; D519
    AND #$04                    ; D51C
    LSR A                       ; D51E
    LSR A                       ; D51F
    STA $0618                   ; D520
    LDA $0602                   ; D523
    AND #$01                    ; D526
    CMP $0618                   ; D528
    BEQ LD530                   ; D52B
    JSR EndFrame                ; D52D
LD530:
    LDA $0602                   ; D530
    CMP #$10                    ; D533
    BNE LD4F9                   ; D535
    RTS                         ; D537
CountFrame:
; $0600/$0601 + 1
    LDA $0600                   ; D538
    CLC                         ; D53B
    ADC #$01                    ; D53C
    STA $0600                   ; D53E
    LDA #$00                    ; D541
    ADC $0601                   ; D543
    STA $0601                   ; D546
    RTS                         ; D549
SwapPaletteBytes:
; swap $0461 and $0462, EndFrame (title blink)
    LDA $0461                   ; D54A
    STA $0634                   ; D54D
    LDA $0462                   ; D550
    STA $0461                   ; D553
    LDA $0634                   ; D556
    STA $0462                   ; D559
    JSR EndFrame                ; D55C
    RTS                         ; D55F
WaitFrames:
; A = number of frames to wait with EndFrame
    STA $0618                   ; D560
    LDA #$00                    ; D563
    STA $061A                   ; D565
    CLC                         ; D568
LD569:
    JSR EndFrame                ; D569
    INC $061A                   ; D56C
    LDA $061A                   ; D56F
    CMP $0618                   ; D572
    BCC LD569                   ; D575
    RTS                         ; D577
LD578:
    .byte $0B,$0C,$1B,$1C,$1D,$1E,$1F
LD57F:
    .byte $0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
LD589:
    .byte $17,$18,$19,$1A
LD58D:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A
QueueScreenBlockTwice:
; QueueScreenBlock and QueueScreenBlock_2 with the same parameters ($02-$07)
    LDA $04                     ; D598
    STA $00                     ; D59A
    LDA $05                     ; D59C
    STA $01                     ; D59E
    LDA $02                     ; D5A0
    STA $11                     ; D5A2
    LDA $03                     ; D5A4
    STA $13                     ; D5A6
    LDA $06                     ; D5A8
    STA $12                     ; D5AA
    LDA $07                     ; D5AC
    STA $14                     ; D5AE
    JSR QueueScreenBlock        ; D5B0
    LDA $01                     ; D5B3
    STA $05                     ; D5B5
    LDA $00                     ; D5B7
    STA $04                     ; D5B9
    LDA $11                     ; D5BB
    STA $02                     ; D5BD
    LDA $13                     ; D5BF
    STA $03                     ; D5C1
    LDA $12                     ; D5C3
    STA $07                     ; D5C5
    LDA $14                     ; D5C7
    STA $06                     ; D5C9
    JSR QueueScreenBlock_2      ; D5CB
    RTS                         ; D5CE
    .byte $00
; data region $39D5D0-$39D5D4 (table): six launch bytes pushed before the return-to-menu stub (LDA $D5CF,Y ... with Y = $00 set at $D5D5)
    .byte $00,$00,$00,$00,$00
ReturnToMenu:
    LDY #$00                    ; D5D5
    CLD                         ; D5D7
    SEI                         ; D5D8
    LDX #$FF                    ; D5D9
    TXS                         ; D5DB
    LDA #$00                    ; D5DC
    STA PPUCTRL                 ; D5DE
    STA PPUMASK                 ; D5E1
    STA PPUSCROLL               ; D5E4
    STA PPUSCROLL               ; D5E7
    STA VT_TIMER_IRQOFF         ; D5EA
    LDA #$00                    ; D5ED
    STA SND_CHN                 ; D5EF
    LDA #$C0                    ; D5F2
    STA JOY2                    ; D5F4
; data region $39D5F7-$39D5F8 (code): code reachable from executed code but not decoded: STA fall-through at $D5F4, reached by BEQ fall-through at $915E
    .byte $AD,$02,$20
; data region $39D5FA-$39D642 (code): code reachable from executed code but not decoded: LDA fall-through at $D5F7, reached by BEQ fall-through at $915E
    .byte $30,$FB,$AD,$02,$20,$10,$FB,$A9,$3F,$8D,$06,$20,$A9,$00,$8D,$06
    .byte $20,$A2,$00,$A9,$0E,$8D,$07,$20,$E8,$D0,$F8,$98,$48,$B9,$CF,$D5
    .byte $48,$B9,$D0,$D5,$48,$B9,$D1,$D5,$48,$B9,$D2,$D5,$48,$B9,$D3,$D5
    .byte $48,$B9,$D4,$D5,$48,$A2,$00,$BD,$43,$D6,$9D,$00,$01,$E8,$8A,$18
    .byte $69,$43,$C9,$6F,$D0,$F1,$4C,$00,$01
; data region $39D643-$39D66E (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D62F (X = 0 to $2B, LDA $D643,X) and run there by JMP $0100
    .incbin "baserom.bin", $39D643, $09BD   ; never accessed in recorded play
