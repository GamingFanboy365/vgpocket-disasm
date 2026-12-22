; Road Ace -- bank $1CE, file $39C000-$39DFFF, CPU $C000-$DFFF
; code 3365 bytes, CPU data 2369, graphics 0, untouched 2638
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
    LDA RetryFlag               ; C92A
    BNE LC927                   ; C92D
    JMP GameMain                ; C92F
; data region $39C932-$39C932 (unused): RTS after JMP GameMain at $C92F that ends GameMain: never reached (no branch or pointer to $C932)
    .byte $60
InitGameVars:
; clear the frame counter, speed, car and score variables; 8x16 sprites; car at X $1A Y $AA
    LDA #$00                    ; C933
    STA FrameCount              ; C935
    STA FrameCount+1            ; C938
    STA WorkIndex               ; C93B
    STA ClearIndex              ; C93E
    STA Speed                   ; C941
    STA FlightSpeedX            ; C944
    STA FlightSpeedY            ; C947
    STA Falling                 ; C94A
    STA DriveState              ; C94D
    STA LastSpeed               ; C950
    STA RampLeft                ; C953
    STA Attempts                ; C956
    STA Wins                    ; C959
    STA ResultSprite2           ; C95C
    JSR SetSprites8x16          ; C95F
    LDA #$1A                    ; C962
    STA CarX                    ; C964
    LDA #$AA                    ; C967
    STA CarY                    ; C969
    RTS                         ; C96C
RunTitleScreen:
; stage 1 picture, sound 1; swap two palette bytes every 8 frames until A is held; then ClearObjectsAndPalette, sound 2
    LDA #$00                    ; C96D
    STA StageStartScrollY       ; C96F
    STA StageStartScrollX       ; C971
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
    STA SprChrSetup             ; C989
    JSR SetSpriteChrBanks       ; C98B
    LDA #<B1CD_83F5             ; C98E
    STA $04                     ; C990
    LDA #>B1CD_83F5             ; C992
    STA $05                     ; C994
    JSR LoadPaletteBlocks       ; C996
    LDA #$05                    ; C999
    STA Addr8000Bank            ; C99B
    JSR MapRom8000              ; C99D
    JSR EnablePaletteUploadAndEndFrame; C9A0
    LDA #$01                    ; C9A3
    STA SndRequest              ; C9A5
LC9A8:
    JSR JmpClrACTFun            ; C9A8
    JSR JmpBiosKeyFun           ; C9AB
    LDA FrameCount              ; C9AE
    AND #$08                    ; C9B1
    LSR A                       ; C9B3
    LSR A                       ; C9B4
    LSR A                       ; C9B5
    STA TempA                   ; C9B6
    JSR CountFrame              ; C9B9
    LDA FrameCount              ; C9BC
    AND #$08                    ; C9BF
    LSR A                       ; C9C1
    LSR A                       ; C9C2
    LSR A                       ; C9C3
    CMP TempA                   ; C9C4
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
    STA SndRequest              ; C9E0
    RTS                         ; C9E3
RunJumpAttempt:
; reset the car, stage 0, DrawSpeedBar, PlaceLandingPiece; slide-in animation before the first attempt; then DriveLoop
    LDA #$00                    ; C9E4
    STA WorkIndex               ; C9E6
    STA RetryFlag               ; C9E9
    STA ClearIndex              ; C9EC
    STA Speed                   ; C9EF
    STA FlightSpeedX            ; C9F2
    STA FlightSpeedY            ; C9F5
    STA Falling                 ; C9F8
    STA DriveState              ; C9FB
    STA LastSpeed               ; C9FE
    STA RampLeft                ; CA01
    LDA #$1A                    ; CA04
    STA CarX                    ; CA06
    LDA #$AA                    ; CA09
    STA CarY                    ; CA0B
    LDA #$00                    ; CA0E
    STA StageStartScrollX       ; CA10
    LDA #$30                    ; CA12
    STA StageStartScrollY       ; CA14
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
    STA SprChrSetup             ; CA2C
    JSR SetSpriteChrBanks       ; CA2E
    LDA #<B1CD_83F5             ; CA31
    STA $04                     ; CA33
    LDA #>B1CD_83F5             ; CA35
    STA $05                     ; CA37
    JSR LoadPaletteBlocks       ; CA39
    LDA #$05                    ; CA3C
    STA Addr8000Bank            ; CA3E
    JSR MapRom8000              ; CA40
    JSR DrawSpeedBar            ; CA43
    JSR PlaceLandingPiece       ; CA46
    JSR EnablePaletteUploadAndEndFrame; CA49
    LDA #$00                    ; CA4C
    STA WorkIndex               ; CA4E
    LDA Attempts                ; CA51
    CMP #$00                    ; CA54
    BEQ LCA5B                   ; CA56
    JMP DriveLoop               ; CA58
LCA5B:
    JSR EndFrame                ; CA5B
    JSR JmpClrACTFun            ; CA5E
    JSR DrawScore               ; CA61
    CLC                         ; CA64
    LDA WorkIndex               ; CA65
    ADC #$03                    ; CA68
    STA WorkIndex               ; CA6A
    LDX #$80                    ; CA6D
    LDY #$00                    ; CA6F
    LDA LD578,Y                 ; CA71
    LDY WorkIndex               ; CA74
    JSR DrawSpriteAt            ; CA77
    LDA #$C0                    ; CA7A
    CLC                         ; CA7C
    SBC WorkIndex               ; CA7D
    TAY                         ; CA80
    LDX #$04                    ; CA81
    LDA LD578,X                 ; CA83
    LDX #$81                    ; CA86
    JSR DrawSpriteAt            ; CA88
    LDA WorkIndex               ; CA8B
    CMP #$5A                    ; CA8E
    BCC LCA5B                   ; CA90
    LDA #$1E                    ; CA92
    JSR WaitFrames              ; CA94
    LDA #$00                    ; CA97
    STA WorkIndex               ; CA99
LCA9C:
    JSR EndFrame                ; CA9C
    JSR JmpClrACTFun            ; CA9F
    JSR DrawScore               ; CAA2
    CLC                         ; CAA5
    LDA WorkIndex               ; CAA6
    ADC #$03                    ; CAA9
    STA WorkIndex               ; CAAB
    LDA #$80                    ; CAAE
    CLC                         ; CAB0
    ADC WorkIndex               ; CAB1
    TAX                         ; CAB4
    LDY #$00                    ; CAB5
    LDA LD578,Y                 ; CAB7
    LDY #$5A                    ; CABA
    JSR DrawSpriteAt            ; CABC
    LDA #$81                    ; CABF
    CLC                         ; CAC1
    SBC WorkIndex               ; CAC2
    TAX                         ; CAC5
    LDY #$04                    ; CAC6
    LDA LD578,Y                 ; CAC8
    LDY #$66                    ; CACB
    JSR DrawSpriteAt            ; CACD
    LDA WorkIndex               ; CAD0
    CMP #$78                    ; CAD3
    BCC LCA9C                   ; CAD5
DriveLoop:
; per frame: pads, CountFrame, DrawCar, DrawScore; A held raises the speed $0606 by 10 (to $A0) and redraws the bar; CheckTakeoff, then MoveCar once launched
    JSR JmpClrACTFun            ; CAD7
    JSR JmpBiosKeyFun           ; CADA
    JSR CountFrame              ; CADD
    JSR DrawCar                 ; CAE0
    JSR DrawScore               ; CAE3
    LDA DriveState              ; CAE6
    CMP #$02                    ; CAE9
    BNE LCAF6                   ; CAEB
    JSR MoveCar                 ; CAED
    LDA RetryFlag               ; CAF0
    BEQ LCAF6                   ; CAF3
    RTS                         ; CAF5
LCAF6:
    LDA DriveState              ; CAF6
    CMP #$01                    ; CAF9
    BNE LCB00                   ; CAFB
    JSR CheckTakeoff            ; CAFD
LCB00:
    LDA PadHeld                 ; CB00
    AND #$80                    ; CB02
    BEQ LCB25                   ; CB04
    LDA DriveState              ; CB06
    CMP #$02                    ; CB09
    BEQ LCB25                   ; CB0B
    LDA #$01                    ; CB0D
    STA DriveState              ; CB0F
    LDA Speed                   ; CB12
    CMP #$A0                    ; CB15
    BCS LCB25                   ; CB17
    LDA Speed                   ; CB19
    CLC                         ; CB1C
    ADC #$0A                    ; CB1D
    STA Speed                   ; CB1F
    JSR DrawSpeedBar            ; CB22
LCB25:
    JSR EndFrame                ; CB25
    JMP DriveLoop               ; CB28
; data region $39CB2B-$39CB2F (unused): JSR ClearScreenFrame $E549, RTS, RTS after the JMP DriveLoop at $CB28 that ends the drive loop: never reached (no branch, operand, word or immediate pair for $CB2B in banks 1C8-1CF)
    .byte $20,$49,$E5,$60,$60
JudgeLanding:
; car X - 6 against the landing piece ($0624 * 8 + $61 to + $7A): inside is a win (wins $0630 + 1 up to 99, sound $12), else SetLoseResult
    LDA CarX                    ; CB30
    SEC                         ; CB33
    SBC #$06                    ; CB34
    STA TempA                   ; CB36
    ASL LandingOffset           ; CB39
    ASL LandingOffset           ; CB3C
    ASL LandingOffset           ; CB3F
    LDA LandingOffset           ; CB42
    CLC                         ; CB45
    ADC #$61                    ; CB46
    CMP TempA                   ; CB48
    BCC LCB50                   ; CB4B
    JMP SetLoseResult           ; CB4D
LCB50:
    LDA LandingOffset           ; CB50
    CLC                         ; CB53
    ADC #$7A                    ; CB54
    CMP TempA                   ; CB56
    BCS LCB5E                   ; CB59
    JMP SetLoseResult           ; CB5B
LCB5E:
    LDX #$0A                    ; CB5E
    LDA LD58D,X                 ; CB60
    STA ResultSprite            ; CB63
    LDX #$05                    ; CB66
    LDA LD578,X                 ; CB68
    STA ResultSprite2           ; CB6B
    LDA Wins                    ; CB6E
    CMP #$63                    ; CB71
    BEQ LCB7E                   ; CB73
    CLC                         ; CB75
    INC Wins                    ; CB76
    LDA #$12                    ; CB79
    STA SndRequest              ; CB7B
LCB7E:
    JMP ShowJumpResult          ; CB7E
; data region $39CB81-$39CB81 (unused): RTS after JMP ShowJumpResult at $CB7E: never reached (no branch or pointer to $CB81)
    .byte $60
SetLoseResult:
; result sprite for a loss, sound $10, then ShowJumpResult
    LDX #$09                    ; CB82
    LDA LD58D,X                 ; CB84
    STA ResultSprite            ; CB87
    LDX #$06                    ; CB8A
    LDA LD578,X                 ; CB8C
    STA ResultSprite2           ; CB8F
    LDA #$10                    ; CB92
    STA SndRequest              ; CB94
    JMP ShowJumpResult          ; CB97
ShowJumpResult:
; reset the frame counter, ClearPathEnd, attempts $062E + 1; loop drawing the car, the result and four sprites replaying the recorded path until B is pressed
    LDA #$00                    ; CB9A
    STA FrameCount              ; CB9C
    STA FrameCount+1            ; CB9F
    JSR ClearPathEnd            ; CBA2
    LDA Attempts                ; CBA5
    CMP #$63                    ; CBA8
    BNE LCBB4                   ; CBAA
    LDA #$00                    ; CBAC
    STA Attempts                ; CBAE
    STA Wins                    ; CBB1
LCBB4:
    CLC                         ; CBB4
    INC Attempts                ; CBB5
LCBB8:
    JSR EndFrame                ; CBB8
    JSR JmpClrACTFun            ; CBBB
    JSR JmpBiosKeyFun           ; CBBE
    JSR CountFrame              ; CBC1
    JSR DrawScore               ; CBC4
    LDA ResultSprite            ; CBC7
    LDX CarX                    ; CBCA
    LDY CarY                    ; CBCD
    JSR DrawSpriteAt            ; CBD0
    LDA FrameCount              ; CBD3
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
    LDA ResultSprite2           ; CBEC
    LDX #$8C                    ; CBEF
    LDY #$5A                    ; CBF1
    JSR DrawSpriteAt            ; CBF3
LCBF6:
    LDA FrameCount              ; CBF6
    LSR A                       ; CBF9
    TAX                         ; CBFA
    LDA PathY,X                 ; CBFB
    CMP #$FF                    ; CBFE
    BNE LCC05                   ; CC00
    JMP LCC24                   ; CC02
LCC05:
    SEC                         ; CC05
    SBC #$04                    ; CC06
    STA TempB                   ; CC08
    LDA FrameCount              ; CC0B
    LSR A                       ; CC0E
    TAX                         ; CC0F
    LDA PathX,X                 ; CC10
    STA TempA                   ; CC13
    LDX #$00                    ; CC16
    LDA LD589,X                 ; CC18
    LDX TempA                   ; CC1B
    LDY TempB                   ; CC1E
    JSR DrawSpriteAt            ; CC21
LCC24:
    LDA FrameCount              ; CC24
    CMP #$06                    ; CC27
    BCS LCC2E                   ; CC29
    JMP LCCD6                   ; CC2B
LCC2E:
    LDA FrameCount              ; CC2E
    SEC                         ; CC31
    SBC #$06                    ; CC32
    LSR A                       ; CC34
    STA TempA                   ; CC35
    TAX                         ; CC38
    LDA PathX,X                 ; CC39
    STA TempB                   ; CC3C
    CMP #$FF                    ; CC3F
    BNE LCC46                   ; CC41
    JMP LCC5B                   ; CC43
LCC46:
    LDX TempA                   ; CC46
    LDA PathY,X                 ; CC49
    SEC                         ; CC4C
    SBC #$04                    ; CC4D
    TAY                         ; CC4F
    LDX #$01                    ; CC50
    LDA LD589,X                 ; CC52
    LDX TempB                   ; CC55
    JSR DrawSpriteAt            ; CC58
LCC5B:
    LDA #$06                    ; CC5B
    ASL A                       ; CC5D
    CMP FrameCount              ; CC5E
    BCS LCCD6                   ; CC61
    LDA FrameCount              ; CC63
    SEC                         ; CC66
    SBC #$06                    ; CC67
    SBC #$06                    ; CC69
    LSR A                       ; CC6B
    STA TempA                   ; CC6C
    TAX                         ; CC6F
    LDA PathX,X                 ; CC70
    STA TempB                   ; CC73
    CMP #$FF                    ; CC76
    BNE LCC7D                   ; CC78
    JMP LCC92                   ; CC7A
LCC7D:
    LDX TempA                   ; CC7D
    LDA PathY,X                 ; CC80
    SEC                         ; CC83
    SBC #$04                    ; CC84
    TAY                         ; CC86
    LDX #$02                    ; CC87
    LDA LD589,X                 ; CC89
    LDX TempB                   ; CC8C
    JSR DrawSpriteAt            ; CC8F
LCC92:
    LDA #$06                    ; CC92
    ASL A                       ; CC94
    CLC                         ; CC95
    ADC #$06                    ; CC96
    CMP FrameCount              ; CC98
    BCS LCCD6                   ; CC9B
    LDA FrameCount              ; CC9D
    SEC                         ; CCA0
    SBC #$06                    ; CCA1
    SBC #$06                    ; CCA3
    SBC #$06                    ; CCA5
    LSR A                       ; CCA7
    STA TempA                   ; CCA8
    TAX                         ; CCAB
    LDA PathX,X                 ; CCAC
    STA TempB                   ; CCAF
    CMP #$FF                    ; CCB2
    BNE LCCC1                   ; CCB4
    LDA #$00                    ; CCB6
    STA FrameCount              ; CCB8
    STA FrameCount+1            ; CCBB
    JMP LCCD6                   ; CCBE
LCCC1:
    LDX TempA                   ; CCC1
    LDA PathY,X                 ; CCC4
    SEC                         ; CCC7
    SBC #$04                    ; CCC8
    TAY                         ; CCCA
    LDX #$03                    ; CCCB
    LDA LD589,X                 ; CCCD
    LDX TempB                   ; CCD0
    JSR DrawSpriteAt            ; CCD3
LCCD6:
    LDA PadPressed              ; CCD6
    AND #$40                    ; CCD8
    BEQ LCCE5                   ; CCDA
    JSR ClearObjectsAndPalette  ; CCDC
    LDA #$01                    ; CCDF
    STA RetryFlag               ; CCE1
    RTS                         ; CCE4
LCCE5:
    JMP LCBB8                   ; CCE5
DrawScore:
; wins $0630 and attempts $062E as two digits each (divide by 10) with DrawSpriteAt
    LDA Wins                    ; CCE8
    STA DivQuotient             ; CCEB
    LDA #$0A                    ; CCEE
    STA DivDivisor              ; CCF0
    LDA #$00                    ; CCF3
    STA DivRemainder            ; CCF5
    LDY #$10                    ; CCF8
    CLC                         ; CCFA
    ROL DivQuotient             ; CCFB
    ROL DivQuotient+1           ; CCFE
LCD01:
    ROL DivRemainder            ; CD01
    BCS LCD0E                   ; CD04
    LDA DivRemainder            ; CD06
    CMP DivDivisor              ; CD09
    BCC LCD18                   ; CD0C
LCD0E:
    LDA DivRemainder            ; CD0E
    SBC DivDivisor              ; CD11
    STA DivRemainder            ; CD14
    SEC                         ; CD17
LCD18:
    ROL DivQuotient             ; CD18
    ROL DivQuotient+1           ; CD1B
    DEY                         ; CD1E
    BNE LCD01                   ; CD1F
    LDX DivQuotient             ; CD21
    LDA LD57F,X                 ; CD24
    LDX #$D6                    ; CD27
    LDY #$D3                    ; CD29
    JSR DrawSpriteAt            ; CD2B
    LDX DivRemainder            ; CD2E
    LDA LD57F,X                 ; CD31
    LDX #$DE                    ; CD34
    LDY #$D3                    ; CD36
    JSR DrawSpriteAt            ; CD38
    LDA Attempts                ; CD3B
    STA DivQuotient             ; CD3E
    LDA #$0A                    ; CD41
    STA DivDivisor              ; CD43
    LDA #$00                    ; CD46
    STA DivRemainder            ; CD48
    LDY #$10                    ; CD4B
    CLC                         ; CD4D
    ROL DivQuotient             ; CD4E
    ROL DivQuotient+1           ; CD51
LCD54:
    ROL DivRemainder            ; CD54
    BCS LCD61                   ; CD57
    LDA DivRemainder            ; CD59
    CMP DivDivisor              ; CD5C
    BCC LCD6B                   ; CD5F
LCD61:
    LDA DivRemainder            ; CD61
    SBC DivDivisor              ; CD64
    STA DivRemainder            ; CD67
    SEC                         ; CD6A
LCD6B:
    ROL DivQuotient             ; CD6B
    ROL DivQuotient+1           ; CD6E
    DEY                         ; CD71
    BNE LCD54                   ; CD72
    LDX DivQuotient             ; CD74
    LDA LD57F,X                 ; CD77
    LDX #$EE                    ; CD7A
    LDY #$D3                    ; CD7C
    JSR DrawSpriteAt            ; CD7E
    LDX DivRemainder            ; CD81
    LDA LD57F,X                 ; CD84
    LDX #$F6                    ; CD87
    LDY #$D3                    ; CD89
    JSR DrawSpriteAt            ; CD8B
    RTS                         ; CD8E
ClearPathEnd:
; find the end of the path record $0638 and set the entries from 4 before it to 20 after it to $FF
    LDA #$FF                    ; CD8F
    STA WorkIndex               ; CD91
LCD94:
    CLC                         ; CD94
    INC WorkIndex               ; CD95
    LDA WorkIndex               ; CD98
    CMP #$FE                    ; CD9B
    BCS LCDA9                   ; CD9D
    LDX WorkIndex               ; CD9F
    LDA PathX,X                 ; CDA2
    CMP #$FF                    ; CDA5
    BNE LCD94                   ; CDA7
LCDA9:
    LDA WorkIndex               ; CDA9
    CMP #$04                    ; CDAC
    BCC LCDDA                   ; CDAE
    LDA WorkIndex               ; CDB0
    SEC                         ; CDB3
    SBC #$04                    ; CDB4
    STA ClearIndex              ; CDB6
    LDA WorkIndex               ; CDB9
    CLC                         ; CDBC
    ADC #$14                    ; CDBD
    STA WorkIndex               ; CDBF
LCDC2:
    LDA ClearIndex              ; CDC2
    TAX                         ; CDC5
    LDA #$FF                    ; CDC6
    STA PathX,X                 ; CDC8
    STA PathY,X                 ; CDCB
    CLC                         ; CDCE
    INC ClearIndex              ; CDCF
    LDA ClearIndex              ; CDD2
    CMP WorkIndex               ; CDD5
    BCC LCDC2                   ; CDD8
LCDDA:
    RTS                         ; CDDA
MoveCar:
; X < $40: along the road by SpeedToPixelStep of the speed; X < $56: up the ramp; then in the air by $0608/$060A until Y >= $AA (JudgeLanding) or X >= $FA (SetLoseResult)
    LDA Speed                   ; CDDB
    CMP #$00                    ; CDDE
    BNE LCDE5                   ; CDE0
    JMP LCF85                   ; CDE2
LCDE5:
    LDA CarX                    ; CDE5
    CMP #$40                    ; CDE8
    BCS LCE02                   ; CDEA
    LDA Speed                   ; CDEC
    JSR SpeedToPixelStep        ; CDEF
    STA TempA                   ; CDF2
    LDA CarX                    ; CDF5
    CLC                         ; CDF8
    ADC TempA                   ; CDF9
    STA CarX                    ; CDFC
    JMP LCF85                   ; CDFF
LCE02:
    LDA CarX                    ; CE02
    CMP #$56                    ; CE05
    BCS LCE26                   ; CE07
    LDA FlightSpeedX            ; CE09
    JSR SpeedToPixelStep        ; CE0C
    STA TempA                   ; CE0F
    CLC                         ; CE12
    ADC CarX                    ; CE13
    STA CarX                    ; CE16
    LDA CarY                    ; CE19
    SEC                         ; CE1C
    SBC TempA                   ; CE1D
    STA CarY                    ; CE20
    JMP LCF85                   ; CE23
LCE26:
    LDA RampLeft                ; CE26
    CMP #$00                    ; CE29
    BNE LCE35                   ; CE2B
    JSR RecordTakeoffFrame      ; CE2D
    LDA #$01                    ; CE30
    STA RampLeft                ; CE32
LCE35:
    LDA CarY                    ; CE35
    CMP #$AA                    ; CE38
    BCC LCE46                   ; CE3A
    LDX #$FF                    ; CE3C
    LDY #$FF                    ; CE3E
    JSR RecordCarPath           ; CE40
    JMP JudgeLanding            ; CE43
LCE46:
    LDA CarX                    ; CE46
    CMP #$FA                    ; CE49
    BCC LCE57                   ; CE4B
    LDX #$FF                    ; CE4D
    LDY #$FF                    ; CE4F
    JSR RecordCarPath           ; CE51
    JMP SetLoseResult           ; CE54
LCE57:
    LDA FlightSpeedX            ; CE57
    JSR SpeedToPixelStep        ; CE5A
    CLC                         ; CE5D
    ADC CarX                    ; CE5E
    STA CarX                    ; CE61
    JSR GetFramesSinceTakeoff   ; CE64
    STA DivQuotient             ; CE67
    LDA #$05                    ; CE6A
    STA DivDivisor              ; CE6C
    LDA #$00                    ; CE6F
    STA DivRemainder            ; CE71
    LDY #$10                    ; CE74
    CLC                         ; CE76
    ROL DivQuotient             ; CE77
    ROL DivQuotient+1           ; CE7A
LCE7D:
    ROL DivRemainder            ; CE7D
    BCS LCE8A                   ; CE80
    LDA DivRemainder            ; CE82
    CMP DivDivisor              ; CE85
    BCC LCE94                   ; CE88
LCE8A:
    LDA DivRemainder            ; CE8A
    SBC DivDivisor              ; CE8D
    STA DivRemainder            ; CE90
    SEC                         ; CE93
LCE94:
    ROL DivQuotient             ; CE94
    ROL DivQuotient+1           ; CE97
    DEY                         ; CE9A
    BNE LCE7D                   ; CE9B
    LDA DivRemainder            ; CE9D
    CMP #$00                    ; CEA0
    BNE LCEA7                   ; CEA2
    JMP LCEAA                   ; CEA4
LCEA7:
    JMP LCF5B                   ; CEA7
LCEAA:
    LDA Falling                 ; CEAA
    CMP #$00                    ; CEAD
    BNE LCF15                   ; CEAF
    LDA GetFramesSinceTakeoff   ; CEB1
    STA DivQuotient             ; CEB4
    LDA #$0C                    ; CEB7
    STA DivDivisor              ; CEB9
    LDA #$00                    ; CEBC
    STA DivRemainder            ; CEBE
    LDY #$10                    ; CEC1
    CLC                         ; CEC3
    ROL DivQuotient             ; CEC4
    ROL DivQuotient+1           ; CEC7
LCECA:
    ROL DivRemainder            ; CECA
    BCS LCED7                   ; CECD
    LDA DivRemainder            ; CECF
    CMP DivDivisor              ; CED2
    BCC LCEE1                   ; CED5
LCED7:
    LDA DivRemainder            ; CED7
    SBC DivDivisor              ; CEDA
    STA DivRemainder            ; CEDD
    SEC                         ; CEE0
LCEE1:
    ROL DivQuotient             ; CEE1
    ROL DivQuotient+1           ; CEE4
    DEY                         ; CEE7
    BNE LCECA                   ; CEE8
    CLC                         ; CEEA
    INC DivQuotient             ; CEEB
    LDA FlightSpeedY            ; CEEE
    CMP DivQuotient             ; CEF1
    BCS LCF08                   ; CEF4
    LDA #$01                    ; CEF6
    STA Falling                 ; CEF8
    LDA DivQuotient             ; CEFB
    SEC                         ; CEFE
    SBC FlightSpeedY            ; CEFF
    STA FlightSpeedY            ; CF02
    JMP LCF5B                   ; CF05
LCF08:
    LDA FlightSpeedY            ; CF08
    SEC                         ; CF0B
    SBC DivQuotient             ; CF0C
    STA FlightSpeedY            ; CF0F
    JMP LCF5B                   ; CF12
LCF15:
    LDA GetFramesSinceTakeoff   ; CF15
    STA DivQuotient             ; CF18
    LDA #$0C                    ; CF1B
    STA DivDivisor              ; CF1D
    LDA #$00                    ; CF20
    STA DivRemainder            ; CF22
    LDY #$10                    ; CF25
    CLC                         ; CF27
    ROL DivQuotient             ; CF28
    ROL DivQuotient+1           ; CF2B
LCF2E:
    ROL DivRemainder            ; CF2E
    BCS LCF3B                   ; CF31
    LDA DivRemainder            ; CF33
    CMP DivDivisor              ; CF36
    BCC LCF45                   ; CF39
LCF3B:
    LDA DivRemainder            ; CF3B
    SBC DivDivisor              ; CF3E
    STA DivRemainder            ; CF41
    SEC                         ; CF44
LCF45:
    ROL DivQuotient             ; CF45
    ROL DivQuotient+1           ; CF48
    DEY                         ; CF4B
    BNE LCF2E                   ; CF4C
    CLC                         ; CF4E
    INC DivQuotient             ; CF4F
    LDA FlightSpeedY            ; CF52
    ADC DivQuotient             ; CF55
    STA FlightSpeedY            ; CF58
LCF5B:
    LDA Falling                 ; CF5B
    CMP #$00                    ; CF5E
    BNE LCF78                   ; CF60
    LDA FlightSpeedY            ; CF62
    JSR SpeedToPixelStep        ; CF65
    STA TempA                   ; CF68
    LDA CarY                    ; CF6B
    SEC                         ; CF6E
    SBC TempA                   ; CF6F
    STA CarY                    ; CF72
    JMP LCF85                   ; CF75
LCF78:
    LDA FlightSpeedY            ; CF78
    JSR SpeedToPixelStep        ; CF7B
    CLC                         ; CF7E
    ADC CarY                    ; CF7F
    STA CarY                    ; CF82
LCF85:
    RTS                         ; CF85
GetFramesSinceTakeoff:
; A = frame counter $0600 - $0626
    LDA FrameCount              ; CF86
    STA DivQuotient             ; CF89
    LDA FrameCount+1            ; CF8C
    STA DivQuotient+1           ; CF8F
    LDA TakeoffFrame            ; CF92
    STA DivDivisor              ; CF95
    LDA FrameCount+1            ; CF98
    STA DivDivisor+1            ; CF9B
    LDA DivQuotient             ; CF9E
    SEC                         ; CFA1
    SBC DivDivisor              ; CFA2
    STA TempWord                ; CFA5
    LDA DivQuotient+1           ; CFA8
    SBC DivDivisor+1            ; CFAB
    STA TempWord+1              ; CFAE
    LDA TempWord                ; CFB1
    RTS                         ; CFB4
RecordTakeoffFrame:
; $0626/$0627 = frame counter $0600/$0601
    LDA FrameCount              ; CFB5
    STA TakeoffFrame            ; CFB8
    LDA FrameCount+1            ; CFBB
    STA TakeoffFrame+1          ; CFBE
    RTS                         ; CFC1
SpeedToPixelStep:
; A = speed: A / 40 pixels, plus 1 on some frames by the remainder and the frame counter
    STA DivQuotient             ; CFC2
    LDA #$A0                    ; CFC5
    LSR A                       ; CFC7
    LSR A                       ; CFC8
    STA DivDivisor              ; CFC9
    LDA #$00                    ; CFCC
    STA DivRemainder            ; CFCE
    LDY #$10                    ; CFD1
    CLC                         ; CFD3
    ROL DivQuotient             ; CFD4
    ROL DivQuotient+1           ; CFD7
LCFDA:
    ROL DivRemainder            ; CFDA
    BCS LCFE7                   ; CFDD
    LDA DivRemainder            ; CFDF
    CMP DivDivisor              ; CFE2
    BCC LCFF1                   ; CFE5
LCFE7:
    LDA DivRemainder            ; CFE7
    SBC DivDivisor              ; CFEA
    STA DivRemainder            ; CFED
    SEC                         ; CFF0
LCFF1:
    ROL DivQuotient             ; CFF1
    ROL DivQuotient+1           ; CFF4
    DEY                         ; CFF7
    BNE LCFDA                   ; CFF8
    LDA DivRemainder            ; CFFA
    CMP #$14                    ; CFFD
    BCC LD004                   ; CFFF
    JMP LD007                   ; D001
LD004:
    JMP LD090                   ; D004
LD007:
    LDA #$28                    ; D007
    CLC                         ; D009
    SBC DivRemainder            ; D00A
    STA DivDivisor              ; D00D
    LDA DivRemainder            ; D010
    STA TempA                   ; D013
    LDA #$00                    ; D016
    STA TempWord                ; D018
    LDY #$10                    ; D01B
    CLC                         ; D01D
    ROL TempA                   ; D01E
    ROL TempA+1                 ; D021
LD024:
    ROL TempWord                ; D024
    BCS LD031                   ; D027
    LDA TempWord                ; D029
    CMP DivDivisor              ; D02C
    BCC LD03B                   ; D02F
LD031:
    LDA TempWord                ; D031
    SBC DivDivisor              ; D034
    STA TempWord                ; D037
    SEC                         ; D03A
LD03B:
    ROL TempA                   ; D03B
    ROL TempA+1                 ; D03E
    DEY                         ; D041
    BNE LD024                   ; D042
    CLC                         ; D044
    INC TempA                   ; D045
    LDA FrameCount              ; D048
    STA TempWord                ; D04B
    LDA #$00                    ; D04E
    STA DivRemainder            ; D050
    LDY #$10                    ; D053
    CLC                         ; D055
    ROL TempWord                ; D056
    ROL TempWord+1              ; D059
LD05C:
    ROL DivRemainder            ; D05C
    BCS LD069                   ; D05F
    LDA DivRemainder            ; D061
    CMP TempA                   ; D064
    BCC LD073                   ; D067
LD069:
    LDA DivRemainder            ; D069
    SBC TempA                   ; D06C
    STA DivRemainder            ; D06F
    SEC                         ; D072
LD073:
    ROL TempWord                ; D073
    ROL TempWord+1              ; D076
    DEY                         ; D079
    BNE LD05C                   ; D07A
    LDA DivRemainder            ; D07C
    CMP #$00                    ; D07F
    BEQ LD086                   ; D081
    JMP LD089                   ; D083
LD086:
    JMP LD110                   ; D086
LD089:
    CLC                         ; D089
    INC DivQuotient             ; D08A
    JMP LD110                   ; D08D
LD090:
    LDA #$28                    ; D090
    CLC                         ; D092
    SBC DivRemainder            ; D093
    STA DivDivisor              ; D096
    LDA DivRemainder            ; D099
    STA TempA                   ; D09C
    LDA #$00                    ; D09F
    STA TempWord                ; D0A1
    LDY #$10                    ; D0A4
    CLC                         ; D0A6
    ROL DivDivisor              ; D0A7
    ROL DivDivisor+1            ; D0AA
LD0AD:
    ROL TempWord                ; D0AD
    BCS LD0BA                   ; D0B0
    LDA TempWord                ; D0B2
    CMP TempA                   ; D0B5
    BCC LD0C4                   ; D0B8
LD0BA:
    LDA TempWord                ; D0BA
    SBC TempA                   ; D0BD
    STA TempWord                ; D0C0
    SEC                         ; D0C3
LD0C4:
    ROL DivDivisor              ; D0C4
    ROL DivDivisor+1            ; D0C7
    DEY                         ; D0CA
    BNE LD0AD                   ; D0CB
    CLC                         ; D0CD
    INC TempA                   ; D0CE
    LDA FrameCount              ; D0D1
    STA TempWord                ; D0D4
    LDA #$00                    ; D0D7
    STA DivRemainder            ; D0D9
    LDY #$10                    ; D0DC
    CLC                         ; D0DE
    ROL TempWord                ; D0DF
    ROL TempWord+1              ; D0E2
LD0E5:
    ROL DivRemainder            ; D0E5
    BCS LD0F2                   ; D0E8
    LDA DivRemainder            ; D0EA
    CMP TempA                   ; D0ED
    BCC LD0FC                   ; D0F0
LD0F2:
    LDA DivRemainder            ; D0F2
    SBC TempA                   ; D0F5
    STA DivRemainder            ; D0F8
    SEC                         ; D0FB
LD0FC:
    ROL TempWord                ; D0FC
    ROL TempWord+1              ; D0FF
    DEY                         ; D102
    BNE LD0E5                   ; D103
    LDA DivRemainder            ; D105
    CMP #$00                    ; D108
    BNE LD110                   ; D10A
    CLC                         ; D10C
    INC DivQuotient             ; D10D
LD110:
    LDA DivQuotient             ; D110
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
    LDA FrameCount              ; D12E
    STA DivQuotient             ; D131
    LDA #$09                    ; D134
    STA DivDivisor              ; D136
    LDA #$00                    ; D139
    STA DivRemainder            ; D13B
    LDY #$10                    ; D13E
    CLC                         ; D140
    ROL DivQuotient             ; D141
    ROL DivQuotient+1           ; D144
LD147:
    ROL DivRemainder            ; D147
    BCS LD154                   ; D14A
    LDA DivRemainder            ; D14C
    CMP DivDivisor              ; D14F
    BCC LD15E                   ; D152
LD154:
    LDA DivRemainder            ; D154
    SBC DivDivisor              ; D157
    STA DivRemainder            ; D15A
    SEC                         ; D15D
LD15E:
    ROL DivQuotient             ; D15E
    ROL DivQuotient+1           ; D161
    DEY                         ; D164
    BNE LD147                   ; D165
    ASL DivRemainder            ; D167
    LDA DivRemainder            ; D16A
    STA LandingOffset           ; D16D
    LDA #$4C                    ; D170
    STA $04                     ; D172
    LDA #$03                    ; D174
    STA $05                     ; D176
    STA $03                     ; D178
    LDA DivRemainder            ; D17A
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
    LDA Speed                   ; D18C
    CMP LastSpeed               ; D18F
    BEQ LD19D                   ; D192
    LDA Speed                   ; D194
    STA LastSpeed               ; D197
    JMP LD214                   ; D19A
LD19D:
    LDA #$02                    ; D19D
    STA DriveState              ; D19F
    LDA Speed                   ; D1A2
    STA DivQuotient             ; D1A5
    LDA #$0A                    ; D1A8
    STA DivDivisor              ; D1AA
    LDA #$00                    ; D1AD
    STA DivRemainder            ; D1AF
    LDY #$10                    ; D1B2
    CLC                         ; D1B4
    ROL DivQuotient             ; D1B5
    ROL DivQuotient+1           ; D1B8
LD1BB:
    ROL DivRemainder            ; D1BB
    BCS LD1C8                   ; D1BE
    LDA DivRemainder            ; D1C0
    CMP DivDivisor              ; D1C3
    BCC LD1D2                   ; D1C6
LD1C8:
    LDA DivRemainder            ; D1C8
    SBC DivDivisor              ; D1CB
    STA DivRemainder            ; D1CE
    SEC                         ; D1D1
LD1D2:
    ROL DivQuotient             ; D1D2
    ROL DivQuotient+1           ; D1D5
    DEY                         ; D1D8
    BNE LD1BB                   ; D1D9
    LDA #$07                    ; D1DB
    STA DivDivisor              ; D1DD
    LDA #$00                    ; D1E0
    STA TempWord                ; D1E2
    LDY #$08                    ; D1E5
LD1E7:
    LSR DivQuotient             ; D1E7
    BCC LD1F0                   ; D1EA
    CLC                         ; D1EC
    ADC DivDivisor              ; D1ED
LD1F0:
    ROR A                       ; D1F0
    ROR TempWord                ; D1F1
    DEY                         ; D1F4
    BNE LD1E7                   ; D1F5
    STA TempWord+1              ; D1F7
    LDA TempWord                ; D1FA
    STA FlightSpeedX            ; D1FD
    STA FlightSpeedY            ; D200
    LDA FrameCount              ; D203
    STA LaunchFrame             ; D206
    LDA FrameCount+1            ; D209
    STA LaunchFrame+1           ; D20C
    LDA #$11                    ; D20F
    STA SndRequest              ; D211
LD214:
    RTS                         ; D214
RecordCarPath:
; X/Y into the path record $0638/$071C at index (frames since launch) / 2
    STX TempA                   ; D215
    STY TempB                   ; D218
    LDA FrameCount              ; D21B
    STA DivQuotient             ; D21E
    LDA LaunchFrame             ; D221
    STA DivDivisor              ; D224
    LDA DivQuotient             ; D227
    SEC                         ; D22A
    SBC DivDivisor              ; D22B
    STA TempWord                ; D22E
    LDA DivQuotient+1           ; D231
    SBC DivDivisor+1            ; D234
    STA TempWord+1              ; D237
    LDA TempWord                ; D23A
    LSR A                       ; D23D
    CMP #$E4                    ; D23E
    BCC LD244                   ; D240
    LDA #$00                    ; D242
LD244:
    TAX                         ; D244
    LDA TempA                   ; D245
    STA PathX,X                 ; D248
    LDA TempB                   ; D24B
    STA PathY,X                 ; D24E
    RTS                         ; D251
DrawCar:
; RecordCarPath, then pick the car frame from the table at $D58D by speed and position (road, ramp, air) and DrawCarFrame
    LDA Speed                   ; D252
    CMP #$00                    ; D255
    BNE LD264                   ; D257
    LDX #$00                    ; D259
    LDA LD58D,X                 ; D25B
    STA TempA                   ; D25E
    JMP DrawCarFrame            ; D261
LD264:
    LDY CarY                    ; D264
    LDX CarX                    ; D267
    JSR RecordCarPath           ; D26A
    LDA CarX                    ; D26D
    CMP #$40                    ; D270
    BCS LD29C                   ; D272
    LDA FrameCount              ; D274
    AND #$04                    ; D277
    STA TempB                   ; D279
    LDA FrameCount              ; D27C
    AND #$01                    ; D27F
    CMP TempB                   ; D281
    BEQ LD291                   ; D284
    LDX #$01                    ; D286
    LDA LD58D,X                 ; D288
    STA TempA                   ; D28B
    JMP DrawCarFrame            ; D28E
LD291:
    LDX #$02                    ; D291
    LDA LD58D,X                 ; D293
    STA TempA                   ; D296
    JMP DrawCarFrame            ; D299
LD29C:
    LDA CarX                    ; D29C
    CMP #$56                    ; D29F
    BCS LD2CC                   ; D2A1
    LDA CarX                    ; D2A3
    SEC                         ; D2A6
    SBC #$08                    ; D2A7
    CMP #$40                    ; D2A9
    BCC LD2B8                   ; D2AB
    LDX #$07                    ; D2AD
    LDA LD58D,X                 ; D2AF
    STA TempA                   ; D2B2
    JMP DrawCarFrame            ; D2B5
LD2B8:
    LDA CarX                    ; D2B8
    SEC                         ; D2BB
    SBC #$40                    ; D2BC
    LSR A                       ; D2BE
    CLC                         ; D2BF
    ADC #$03                    ; D2C0
    TAX                         ; D2C2
    LDA LD58D,X                 ; D2C3
    STA TempA                   ; D2C6
    JMP DrawCarFrame            ; D2C9
LD2CC:
    LDA Speed                   ; D2CC
    STA DivQuotient             ; D2CF
    LDA #$07                    ; D2D2
    STA DivDivisor              ; D2D4
    LDA #$00                    ; D2D7
    STA DivRemainder            ; D2D9
    LDY #$10                    ; D2DC
    CLC                         ; D2DE
    ROL DivQuotient             ; D2DF
    ROL DivQuotient+1           ; D2E2
LD2E5:
    ROL DivRemainder            ; D2E5
    BCS LD2F2                   ; D2E8
    LDA DivRemainder            ; D2EA
    CMP DivDivisor              ; D2ED
    BCC LD2FC                   ; D2F0
LD2F2:
    LDA DivRemainder            ; D2F2
    SBC DivDivisor              ; D2F5
    STA DivRemainder            ; D2F8
    SEC                         ; D2FB
LD2FC:
    ROL DivQuotient             ; D2FC
    ROL DivQuotient+1           ; D2FF
    DEY                         ; D302
    BNE LD2E5                   ; D303
    LDA CarX                    ; D305
    SEC                         ; D308
    SBC #$56                    ; D309
    STA TempB                   ; D30B
    LDA #$00                    ; D30E
    STA DivRemainder            ; D310
    LDY #$10                    ; D313
    CLC                         ; D315
    ROL TempB                   ; D316
    ROL TempB+1                 ; D319
LD31C:
    ROL DivRemainder            ; D31C
    BCS LD329                   ; D31F
    LDA DivRemainder            ; D321
    CMP DivQuotient             ; D324
    BCC LD333                   ; D327
LD329:
    LDA DivRemainder            ; D329
    SBC DivQuotient             ; D32C
    STA DivRemainder            ; D32F
    SEC                         ; D332
LD333:
    ROL TempB                   ; D333
    ROL TempB+1                 ; D336
    DEY                         ; D339
    BNE LD31C                   ; D33A
    LDA #$07                    ; D33C
    SEC                         ; D33E
    SBC TempB                   ; D33F
    TAX                         ; D342
    LDA LD58D,X                 ; D343
    STA TempA                   ; D346
DrawCarFrame:
; DrawSpriteAt frame $0618 at the car position $060C/$060E
    LDX CarX                    ; D349
    LDY CarY                    ; D34C
    LDA TempA                   ; D34F
    JSR DrawSpriteAt            ; D352
    RTS                         ; D355
DrawSpeedBar:
; speed $0606 / 40 full colour bands of 4 blocks, then the remainder / 10 blocks, with QueueScreenBlock
    LDA Speed                   ; D356
    STA DivQuotient             ; D359
    LDA #$28                    ; D35C
    STA TempA                   ; D35E
    LDA #$00                    ; D361
    STA DivRemainder            ; D363
    LDY #$10                    ; D366
    CLC                         ; D368
    ROL DivQuotient             ; D369
    ROL DivQuotient+1           ; D36C
LD36F:
    ROL DivRemainder            ; D36F
    BCS LD37C                   ; D372
    LDA DivRemainder            ; D374
    CMP TempA                   ; D377
    BCC LD386                   ; D37A
LD37C:
    LDA DivRemainder            ; D37C
    SBC TempA                   ; D37F
    STA DivRemainder            ; D382
    SEC                         ; D385
LD386:
    ROL DivQuotient             ; D386
    ROL DivQuotient+1           ; D389
    DEY                         ; D38C
    BNE LD36F                   ; D38D
    LDA #$0A                    ; D38F
    STA TempA                   ; D391
    LDA #$00                    ; D394
    STA DivDivisor              ; D396
    LDY #$10                    ; D399
    CLC                         ; D39B
    ROL DivRemainder            ; D39C
    ROL DivRemainder+1          ; D39F
LD3A2:
    ROL DivDivisor              ; D3A2
    BCS LD3AF                   ; D3A5
    LDA DivDivisor              ; D3A7
    CMP TempA                   ; D3AA
    BCC LD3B9                   ; D3AD
LD3AF:
    LDA DivDivisor              ; D3AF
    SBC TempA                   ; D3B2
    STA DivDivisor              ; D3B5
    SEC                         ; D3B8
LD3B9:
    ROL DivRemainder            ; D3B9
    ROL DivRemainder+1          ; D3BC
    DEY                         ; D3BF
    BNE LD3A2                   ; D3C0
    LDA #$00                    ; D3C2
    STA WorkIndex               ; D3C4
    LDA #$04                    ; D3C7
    STA SpeedBarLimit           ; D3C9
    LDA DivQuotient             ; D3CC
    CMP #$00                    ; D3CF
    BNE LD3D9                   ; D3D1
    LDA DivRemainder            ; D3D3
    STA SpeedBarLimit           ; D3D6
LD3D9:
    CLC                         ; D3D9
    INC WorkIndex               ; D3DA
    LDA #$25                    ; D3DD
    STA $04                     ; D3DF
    LDA #$00                    ; D3E1
    STA $05                     ; D3E3
    STA $03                     ; D3E5
    LDA WorkIndex               ; D3E7
    ADC #$24                    ; D3EA
    STA $02                     ; D3EC
    LDA #$01                    ; D3EE
    STA $06                     ; D3F0
    LDA #$02                    ; D3F2
    STA $07                     ; D3F4
    JSR QueueScreenBlock        ; D3F6
    LDA WorkIndex               ; D3F9
    CMP SpeedBarLimit           ; D3FC
    BNE LD3D9                   ; D3FF
    JSR EndFrame                ; D401
    LDA DivQuotient             ; D404
    CMP #$00                    ; D407
    BNE LD40E                   ; D409
    JMP LD4F1                   ; D40B
LD40E:
    LDA #$04                    ; D40E
    CLC                         ; D410
    ADC WorkIndex               ; D411
    STA SpeedBarLimit           ; D414
    LDA DivQuotient             ; D417
    CMP #$01                    ; D41A
    BNE LD428                   ; D41C
    LDA DivRemainder            ; D41E
    CLC                         ; D421
    ADC WorkIndex               ; D422
    STA SpeedBarLimit           ; D425
LD428:
    CLC                         ; D428
    INC WorkIndex               ; D429
    LDA #$26                    ; D42C
    STA $04                     ; D42E
    LDA #$00                    ; D430
    STA $05                     ; D432
    STA $03                     ; D434
    LDA WorkIndex               ; D436
    ADC #$24                    ; D439
    STA $02                     ; D43B
    LDA #$01                    ; D43D
    STA $06                     ; D43F
    LDA #$02                    ; D441
    STA $07                     ; D443
    JSR QueueScreenBlock        ; D445
    LDA WorkIndex               ; D448
    CMP SpeedBarLimit           ; D44B
    BNE LD428                   ; D44E
    JSR EndFrame                ; D450
    LDA DivQuotient             ; D453
    CMP #$01                    ; D456
    BNE LD45D                   ; D458
    JMP LD4F1                   ; D45A
LD45D:
    LDA #$04                    ; D45D
    CLC                         ; D45F
    ADC WorkIndex               ; D460
    STA SpeedBarLimit           ; D463
    LDA DivQuotient             ; D466
    CMP #$02                    ; D469
    BNE LD477                   ; D46B
    LDA DivRemainder            ; D46D
    CLC                         ; D470
    ADC WorkIndex               ; D471
    STA SpeedBarLimit           ; D474
LD477:
    CLC                         ; D477
    INC WorkIndex               ; D478
    LDA #$27                    ; D47B
    STA $04                     ; D47D
    LDA #$00                    ; D47F
    STA $05                     ; D481
    STA $03                     ; D483
    LDA WorkIndex               ; D485
    ADC #$24                    ; D488
    STA $02                     ; D48A
    LDA #$01                    ; D48C
    STA $06                     ; D48E
    LDA #$02                    ; D490
    STA $07                     ; D492
    JSR QueueScreenBlock        ; D494
    LDA WorkIndex               ; D497
    CMP SpeedBarLimit           ; D49A
    BNE LD477                   ; D49D
    JSR EndFrame                ; D49F
    LDA DivQuotient             ; D4A2
    CMP #$02                    ; D4A5
    BNE LD4AC                   ; D4A7
    JMP LD4F1                   ; D4A9
LD4AC:
    LDA #$04                    ; D4AC
    CLC                         ; D4AE
    ADC WorkIndex               ; D4AF
    STA SpeedBarLimit           ; D4B2
    LDA DivQuotient             ; D4B5
    CMP #$04                    ; D4B8
    BCS LD4C6                   ; D4BA
    LDA DivRemainder            ; D4BC
    CLC                         ; D4BF
    ADC WorkIndex               ; D4C0
    STA SpeedBarLimit           ; D4C3
LD4C6:
    CLC                         ; D4C6
    INC WorkIndex               ; D4C7
    LDA #$28                    ; D4CA
    STA $04                     ; D4CC
    LDA #$00                    ; D4CE
    STA $05                     ; D4D0
    STA $03                     ; D4D2
    LDA WorkIndex               ; D4D4
    ADC #$24                    ; D4D7
    STA $02                     ; D4D9
    LDA #$01                    ; D4DB
    STA $06                     ; D4DD
    LDA #$02                    ; D4DF
    STA $07                     ; D4E1
    JSR QueueScreenBlock        ; D4E3
    LDA WorkIndex               ; D4E6
    CMP SpeedBarLimit           ; D4E9
    BNE LD4C6                   ; D4EC
    JSR EndFrame                ; D4EE
LD4F1:
    LDA WorkIndex               ; D4F1
    CMP #$10                    ; D4F4
    BCC LD4F9                   ; D4F6
    RTS                         ; D4F8
LD4F9:
    CLC                         ; D4F9
    INC WorkIndex               ; D4FA
    LDA #$29                    ; D4FD
    STA $04                     ; D4FF
    LDA #$00                    ; D501
    STA $05                     ; D503
    STA $03                     ; D505
    LDA WorkIndex               ; D507
    ADC #$24                    ; D50A
    STA $02                     ; D50C
    LDA #$01                    ; D50E
    STA $06                     ; D510
    LDA #$02                    ; D512
    STA $07                     ; D514
    JSR QueueScreenBlock        ; D516
    LDA WorkIndex               ; D519
    AND #$04                    ; D51C
    LSR A                       ; D51E
    LSR A                       ; D51F
    STA TempA                   ; D520
    LDA WorkIndex               ; D523
    AND #$01                    ; D526
    CMP TempA                   ; D528
    BEQ LD530                   ; D52B
    JSR EndFrame                ; D52D
LD530:
    LDA WorkIndex               ; D530
    CMP #$10                    ; D533
    BNE LD4F9                   ; D535
    RTS                         ; D537
CountFrame:
; $0600/$0601 + 1
    LDA FrameCount              ; D538
    CLC                         ; D53B
    ADC #$01                    ; D53C
    STA FrameCount              ; D53E
    LDA #$00                    ; D541
    ADC FrameCount+1            ; D543
    STA FrameCount+1            ; D546
    RTS                         ; D549
SwapPaletteBytes:
; swap $0461 and $0462, EndFrame (title blink)
    LDA PaletteBytes+97         ; D54A
    STA PaletteSwapTemp         ; D54D
    LDA PaletteBytes+98         ; D550
    STA PaletteBytes+97         ; D553
    LDA PaletteSwapTemp         ; D556
    STA PaletteBytes+98         ; D559
    JSR EndFrame                ; D55C
    RTS                         ; D55F
WaitFrames:
; A = number of frames to wait with EndFrame
    STA TempA                   ; D560
    LDA #$00                    ; D563
    STA TempB                   ; D565
    CLC                         ; D568
LD569:
    JSR EndFrame                ; D569
    INC TempB                   ; D56C
    LDA TempB                   ; D56F
    CMP TempA                   ; D572
    BCC LD569                   ; D575
    RTS                         ; D577
LD578:
; data region $39D578-$39D578 (table): bank 1CE $D578: entry 0 ($0B) of the 7-byte sprite number table at $D578, read by LDA $D578,Y at $CA71 and $CAB7, each right after LDY #$00 ($CA6F, $CAB5), in the intro animation that runs before the first attempt ($062E = 0 at $CA51); the read flag in the log is no evidence by itself, since the discarded read after the RTS at $D577 sets it too (the entries from $D57B on have real read flags)
    .byte $0B
; data region $39D579-$39D57A (unused): bank 1CE $D579-$D57A: entries 1-2 ($0C, $1B) of the 7-byte sprite number table at $D578: all seven readers of the table load a constant index first: LDY #$00 before LDA $D578,Y at $CA71 and $CAB7, LDX/LDY #$04 before $CA83 and $CAC8, LDX #$05 before $CB68, LDX #$06 before $CB8C and LDX #$03 before $CBE2, so only entries 0 and 3-6 are read; no other operand, pointer word or lo/hi immediate pair in banks 1C8-1CF gives $D579 or $D57A, and neither byte has a read flag
    .byte $0C,$1B,$1C,$1D,$1E,$1F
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
LD5CF:
    .byte $00
LD5D0:
; data region $39D5D0-$39D5D4 (table): six launch bytes pushed before the return-to-menu stub (LDA $D5CF,Y ... with Y = $00 set at $D5D5)
    .byte $00
LD5D1:
    .byte $00
LD5D2:
    .byte $00
LD5D3:
    .byte $00
LD5D4:
    .byte $00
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
LD5F7:
; data region $39D5F7-$39D5F8 (code): code reachable from executed code but not decoded: STA fall-through at $D5F4, reached by BEQ fall-through at $915E
    LDA PPUSTATUS               ; D5F7
; data region $39D5FA-$39D642 (code): code reachable from executed code but not decoded: LDA fall-through at $D5F7, reached by BEQ fall-through at $915E
    BMI LD5F7                   ; D5FA
LD5FC:
    LDA PPUSTATUS               ; D5FC
    BPL LD5FC                   ; D5FF
    LDA #$3F                    ; D601
    STA PPUADDR                 ; D603
    LDA #$00                    ; D606
    STA PPUADDR                 ; D608
    LDX #$00                    ; D60B
LD60D:
    LDA #$0E                    ; D60D
    STA PPUDATA                 ; D60F
    INX                         ; D612
    BNE LD60D                   ; D613
    TYA                         ; D615
    PHA                         ; D616
    LDA LD5CF,Y                 ; D617
    PHA                         ; D61A
    LDA LD5D0,Y                 ; D61B
    PHA                         ; D61E
    LDA LD5D1,Y                 ; D61F
    PHA                         ; D622
    LDA LD5D2,Y                 ; D623
    PHA                         ; D626
    LDA LD5D3,Y                 ; D627
    PHA                         ; D62A
    LDA LD5D4,Y                 ; D62B
    PHA                         ; D62E
    LDX #$00                    ; D62F
LD631:
    LDA LD643,X                 ; D631
    STA MapRowStrip,X           ; D634
    INX                         ; D637
    TXA                         ; D638
    CLC                         ; D639
    ADC #$43                    ; D63A
    CMP #$6F                    ; D63C
    BNE LD631                   ; D63E
    JMP MapRowStrip             ; D640
LD643:
; data region $39D643-$39D66E (code): return-to-menu stub: 44 bytes copied to $0100 by the loop at $D62F (X = 0 to $2B, LDA $D643,X) and run there by JMP $0100
    PLA                         ; D643
    STA VT_OUTERBANK            ; D644
    PLA                         ; D647
    STA VT_PRG_SIZE             ; D648
    PLA                         ; D64B
    STA VT_PRG_MIDDLE           ; D64C
    SEC                         ; D64F
    SBC #$02                    ; D650
    STA VT_PRG_C000             ; D652
    SEC                         ; D655
    SBC #$01                    ; D656
    STA VT_PRG_A000             ; D658
    SEC                         ; D65B
    SBC #$01                    ; D65C
    STA VT_PRG_8000             ; D65E
    PLA                         ; D661
    STA VT_CHR_MASK             ; D662
    PLA                         ; D665
    STA VT_CHR_VA18             ; D666
    LDX #$FF                    ; D669
    TXS                         ; D66B
    JMP (LFFFC)                 ; D66C
    .incbin "baserom.bin", $39D66F, $0991   ; never accessed in recorded play
