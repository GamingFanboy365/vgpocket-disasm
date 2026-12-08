; Get it Right -- bank $11E, file $23C000-$23DFFF, CPU $C000-$DFFF
; code 2709 bytes, CPU data 519, graphics 0, untouched 5808
.segment "BANK_11E"

    .byte $0E
LC001:
    .byte $07
LC002:
    .byte $C0,$93,$C0,$1F,$C1,$03,$12,$20,$1E,$00,$02,$00,$00,$00,$00,$13
    .byte $C0,$2D,$00,$00,$00,$0E,$00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0A,$00,$1A,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$27,$00,$07,$00,$16,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$01,$00,$21,$00,$17,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$03,$12,$20,$1E,$00,$02,$08,$00,$04,$00,$9F,$C0,$2D,$00,$00
    .byte $00,$0E,$00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0A,$00,$1A
    .byte $00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$27,$00,$07
    .byte $00,$16,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$01,$00
LC101:
    .byte $21
LC102:
    .byte $00,$17,$00,$14,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$00,$12,$10
    .byte $0F,$04,$FF,$00,$00,$08,$00,$2B,$C1,$0E,$00,$2C,$00,$20,$00,$29
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$1A,$00,$37,$00,$2A,$00,$15
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$16,$00,$38,$00,$11,$00,$21
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$28,$00,$35,$00,$14,$00,$24
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC1AB:
    .byte $1D,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C
LC1B5:
    .byte $05,$06,$07,$08,$09
LC1BA:
    .byte $0A,$0B,$0C,$0D,$0E
LC1BF:
    .byte $2A
LC1C0:
    .byte $15
LC1C1:
    .byte $2A
LC1C2:
    .byte $15
LC1C3:
    .byte $2A
LC1C4:
    .byte $15,$FF,$FF,$30,$24,$0A,$24,$21,$1B,$FF,$FF,$0C,$30,$31,$21,$06
    .byte $0E,$FF,$FF,$38,$1C,$2A,$07,$23,$15,$FF,$FF,$2E,$1D,$1B,$17,$2E
    .byte $11,$FF,$FF,$3A,$1D,$0A,$17,$2B,$11,$FF,$FF,$1C,$38,$31,$23,$07
    .byte $0E,$FF,$FF,$32,$0D,$2A,$16,$29,$15,$FF,$FF,$0E,$31,$31,$31,$0E
    .byte $0E,$FF,$FF,$22,$0D,$2A,$16,$28,$15,$FF,$FF,$0E,$31,$11,$31,$0E
    .byte $0A,$FF,$FF,$26,$25,$1B,$34,$2C,$1B,$FF,$FF,$32,$25,$0A,$34,$29
    .byte $1B,$FF,$FF,$26,$05,$3B,$14,$2C,$15,$FF,$FF,$22,$2D,$0A,$36,$28
    .byte $1B,$FF,$FF,$24,$24,$1B,$24,$24,$1B,$FF,$FF,$16,$29,$31,$32,$0D
    .byte $0E,$FF,$FF,$36,$2D,$1B,$36,$2D,$1B,$FF,$FF,$1C,$38,$31,$23,$07
    .byte $0E,$FF,$FF,$2A,$15,$0A,$15,$2A,$11,$FF,$FF
LC25F:
    .byte $03
LC260:
    .byte $00
LC261:
    .byte $01
LC262:
    .byte $04
LC263:
    .incbin "baserom.bin", $23C263, $051C   ; 3% read by CPU
LC77F:
    .byte $48
LC780:
    .byte $01,$00,$04,$10,$04,$00,$06,$10,$06,$00,$08,$10,$08,$00,$0A,$10
    .byte $0A,$00,$0C,$10,$0C,$00,$0E,$10,$0E,$48,$01,$00,$04,$10,$04,$00
    .byte $06,$10,$06,$00,$08,$10,$08
RunGame:
; title screen, then PlayGame, forever (JMP to itself)
    LDA #$40                    ; C7A7
    STA Reg2010_Shadow          ; C7A9
    JSR ShowTitleScreen         ; C7AB
    JSR EmptyStub               ; C7AE
    JSR PlayGame                ; C7B1
    JMP RunGame                 ; C7B4
    .byte $A9,$FE,$8D,$CD,$05,$60
    LDA #$01                    ; C7BD
    STA $05CD                   ; C7BF
    LDA #$00                    ; C7C2
    STA $58                     ; C7C4
    LDA #$00                    ; C7C6
    STA $59                     ; C7C8
    LDA #$02                    ; C7CA
    JSR LoadStageNumber         ; C7CC
    JSR EndFrameWithPalette     ; C7CF
LC7D2:
    JSR JmpClrACTFun            ; C7D2
    JSR JmpBiosKeyFun           ; C7D5
    LDA #$0D                    ; C7D8
    STA Addr8000Bank            ; C7DA
    JSR MapRom8000              ; C7DC
    LDA PadPressed              ; C7DF
    AND #$80                    ; C7E1
    BNE LC7EB                   ; C7E3
    JSR EndFrame                ; C7E5
    JMP LC7D2                   ; C7E8
LC7EB:
    JSR ClearScreenFrame        ; C7EB
    RTS                         ; C7EE
ShowTitleScreen:
; stage 2, sound 2; waits for A, then ClearScreenFrame
    LDA #$02                    ; C7EF
    STA $05CD                   ; C7F1
    LDA #$00                    ; C7F4
    STA $58                     ; C7F6
    LDA #$00                    ; C7F8
    STA $59                     ; C7FA
    LDA #$02                    ; C7FC
    JSR LoadStageNumber         ; C7FE
    JSR EndFrameWithPalette     ; C801
LC804:
    JSR JmpClrACTFun            ; C804
    JSR JmpBiosKeyFun           ; C807
    LDA PadPressed              ; C80A
    AND #$80                    ; C80C
    BNE LC816                   ; C80E
    JSR EndFrame                ; C810
    JMP LC804                   ; C813
LC816:
    JSR ClearScreenFrame        ; C816
    RTS                         ; C819
EmptyStub:
; a lone RTS, called by RunGame between the title and the game
    RTS                         ; C81A
PlayGame:
; level $0618 = 0, lives $0615 = 3; per level: InitLevelState, stage 0, DrawBoard, DrawLifeIcons, then the frame loop dispatching on $0619 (1 level done, 2 time up, 3/4 all levels done, 5 game over)
    LDA #$00                    ; C81B
    STA $0618                   ; C81D
    LDA #$03                    ; C820
    STA $0615                   ; C822
LC825:
    JSR InitLevelState          ; C825
    LDA #$00                    ; C828
    STA $58                     ; C82A
    LDA #$00                    ; C82C
    STA $59                     ; C82E
    LDA $0618                   ; C830
    CMP #$0D                    ; C833
    BMI LC83C                   ; C835
    LDA #$01                    ; C837
    JMP LC83E                   ; C839
LC83C:
    LDA #$00                    ; C83C
LC83E:
    JSR LoadStageNumber         ; C83E
    JSR DrawBoard               ; C841
    JSR DrawLifeIcons           ; C844
    LDA #$0D                    ; C847
    STA Addr8000Bank            ; C849
    JSR MapRom8000              ; C84B
    LDA #$00                    ; C84E
    STA $00                     ; C850
    LDA #$00                    ; C852
    STA $01                     ; C854
    LDA #$0C                    ; C856
    STA $B9                     ; C858
    JSR SetSpriteChrBanks       ; C85A
    LDA #$45                    ; C85D
    STA $04                     ; C85F
    LDA #$85                    ; C861
    STA $05                     ; C863
    JSR LoadPaletteBlocks       ; C865
    JSR EndFrameWithPalette     ; C868
LC86B:
    JSR JmpClrACTFun            ; C86B
    JSR JmpBiosKeyFun           ; C86E
    LDA #$0D                    ; C871
    STA Addr8000Bank            ; C873
    JSR MapRom8000              ; C875
    JSR CheckPuzzleSolved       ; C878
    LDA $0619                   ; C87B
    AND #$07                    ; C87E
    JSR JumpTableA              ; C880
    .word LC8C7                 ; C883
    .word LC893                 ; C885
    .word LC8A6                 ; C887
    .word LC8B9                 ; C889
    .word LC8B9                 ; C88B
    .word LC8C0                 ; C88D
    .word LC8C7                 ; C88F
    .word LC8C7                 ; C891
LC893:
    INC $0618                   ; C893
    LDA $0618                   ; C896
    CMP #$14                    ; C899
    BEQ LC8B9                   ; C89B
    JSR ShowLevelDone           ; C89D
    JSR ClearScreenFrame        ; C8A0
    JMP LC825                   ; C8A3
LC8A6:
    DEC $0615                   ; C8A6
    LDA $0615                   ; C8A9
    CMP #$00                    ; C8AC
    BEQ LC8C0                   ; C8AE
    JSR ShowTimeUp              ; C8B0
    JSR ClearScreenFrame        ; C8B3
    JMP LC825                   ; C8B6
LC8B9:
    JSR ShowAllLevelsDone       ; C8B9
    JSR ClearScreenFrame        ; C8BC
    RTS                         ; C8BF
LC8C0:
    JSR ShowGameOver            ; C8C0
    JSR ClearScreenFrame        ; C8C3
    RTS                         ; C8C6
LC8C7:
    JMP LC8CA                   ; C8C7
LC8CA:
    JSR DrawCursor              ; C8CA
    JSR DrawPieces              ; C8CD
    JSR UpdatePieceFlash        ; C8D0
    JSR AnimatePieceMove        ; C8D3
    JSR UpdateClock             ; C8D6
    JSR DrawLevelNumber         ; C8D9
    JSR ReadCursorPad           ; C8DC
    LDA PadPressed              ; C8DF
    AND #$10                    ; C8E1
    BEQ LC8E8                   ; C8E3
    JSR PauseGame               ; C8E5
LC8E8:
    JSR EndFrame                ; C8E8
    JMP LC86B                   ; C8EB
    .byte $20,$49,$E5,$60,$60,$60
InitLevelState:
; clock digits $064D/$064C/$064B = 1/5/0 (150), socket coordinates, piece sockets ($C25F) and socket links ($C1BF) of level $0618, cursor at ($80,$80)
    LDA #$00                    ; C8F4
    STA $0611                   ; C8F6
    LDA #$30                    ; C8F9
    STA $0612                   ; C8FB
    LDA #$05                    ; C8FE
    STA $0616                   ; C900
    STA $0617                   ; C903
    LDA #$00                    ; C906
    STA $0619                   ; C908
    LDA #$05                    ; C90B
    STA $0614                   ; C90D
    LDA #$0C                    ; C910
    STA $0613                   ; C912
    LDA #$00                    ; C915
    STA $0627                   ; C917
    LDA #$00                    ; C91A
    STA $061A                   ; C91C
    STA $061B                   ; C91F
    STA $061C                   ; C922
    STA $061D                   ; C925
    STA $061E                   ; C928
    LDA #$00                    ; C92B
    STA $064B                   ; C92D
    LDA #$05                    ; C930
    STA $064C                   ; C932
    LDA #$01                    ; C935
    STA $064D                   ; C937
    LDA #$00                    ; C93A
    STA $064A                   ; C93C
    LDA #$01                    ; C93F
    STA $064E                   ; C941
    LDA #$00                    ; C944
    STA $064F                   ; C946
    LDA #$57                    ; C949
    STA $0605                   ; C94B
    LDA #$96                    ; C94E
    STA $060B                   ; C950
    LDA #$57                    ; C953
    STA $0606                   ; C955
    LDA #$6D                    ; C958
    STA $060C                   ; C95A
    LDA #$7E                    ; C95D
    STA $0607                   ; C95F
    LDA #$5A                    ; C962
    STA $060D                   ; C964
    LDA #$A7                    ; C967
    STA $0608                   ; C969
    LDA #$6D                    ; C96C
    STA $060E                   ; C96E
    LDA #$A7                    ; C971
    STA $0609                   ; C973
    LDA #$96                    ; C976
    STA $060F                   ; C978
    LDA #$7E                    ; C97B
    STA $060A                   ; C97D
    LDA #$AB                    ; C980
    STA $0610                   ; C982
    LDA #$80                    ; C985
    STA $0620                   ; C987
    LDA #$80                    ; C98A
    STA $0621                   ; C98C
    LDA #$1E                    ; C98F
    STA $0622                   ; C991
    LDA $0618                   ; C994
    ASL A                       ; C997
    ASL A                       ; C998
    ASL A                       ; C999
    TAX                         ; C99A
    LDA LC25F,X                 ; C99B
    STA $0600                   ; C99E
    LDA LC260,X                 ; C9A1
    STA $0601                   ; C9A4
    LDA LC261,X                 ; C9A7
    STA $0602                   ; C9AA
    LDA LC262,X                 ; C9AD
    STA $0603                   ; C9B0
    LDA LC263,X                 ; C9B3
    STA $0604                   ; C9B6
    LDA LC1BF,X                 ; C9B9
    STA $0630                   ; C9BC
    LDA LC1C0,X                 ; C9BF
    STA $0631                   ; C9C2
    LDA LC1C1,X                 ; C9C5
    STA $0632                   ; C9C8
    LDA LC1C2,X                 ; C9CB
    STA $0633                   ; C9CE
    LDA LC1C3,X                 ; C9D1
    STA $0634                   ; C9D4
    LDA LC1C4,X                 ; C9D7
    STA $0635                   ; C9DA
    RTS                         ; C9DD
StartPieceMove:
; A pressed on piece $0616 while all pieces rest: if its socket is linked to empty socket $0617 (bit mask $0630+socket), records the move in $062E/$0625/$0626, advances its state, sound $13
    LDY $0616                   ; C9DE
    CPY #$05                    ; C9E1
    BCS LCA35                   ; C9E3
    LDA $061A                   ; C9E5
    CMP #$01                    ; C9E8
    BNE LCA35                   ; C9EA
    LDA $061B                   ; C9EC
    CMP #$01                    ; C9EF
    BNE LCA35                   ; C9F1
    LDA $061C                   ; C9F3
    CMP #$01                    ; C9F6
    BNE LCA35                   ; C9F8
    LDA $061D                   ; C9FA
    CMP #$01                    ; C9FD
    BNE LCA35                   ; C9FF
    LDA $061E                   ; CA01
    CMP #$01                    ; CA04
    BNE LCA35                   ; CA06
    LDX $0600,Y                 ; CA08
    LDA $0630,X                 ; CA0B
    LDX $0617                   ; CA0E
LCA11:
    DEX                         ; CA11
    BMI LCA18                   ; CA12
    LSR A                       ; CA14
    JMP LCA11                   ; CA15
LCA18:
    AND #$01                    ; CA18
    BEQ LCA35                   ; CA1A
    LDX $0600,Y                 ; CA1C
    LDA $0617                   ; CA1F
    STY $062E                   ; CA22
    STX $0625                   ; CA25
    STA $0626                   ; CA28
    TYA                         ; CA2B
    TAX                         ; CA2C
    INC $061A,X                 ; CA2D
    LDA #$13                    ; CA30
    STA $05CD                   ; CA32
LCA35:
    RTS                         ; CA35
FindPieceUnderCursor:
; cursor sprite $1E, or $1F and piece number in $0616 when the cursor is within a piece's box
    LDY #$00                    ; CA36
    LDA #$1E                    ; CA38
    STA $0622                   ; CA3A
    LDA #$05                    ; CA3D
    STA $0616                   ; CA3F
LCA42:
    LDX $0600,Y                 ; CA42
    LDA $0605,X                 ; CA45
    SEC                         ; CA48
    SBC #$0C                    ; CA49
    CMP $0620                   ; CA4B
    BCS LCA79                   ; CA4E
    CLC                         ; CA50
    ADC #$18                    ; CA51
    CMP $0620                   ; CA53
    BCC LCA79                   ; CA56
    LDX $0600,Y                 ; CA58
    LDA $060B,X                 ; CA5B
    SEC                         ; CA5E
    SBC #$08                    ; CA5F
    CMP $0621                   ; CA61
    BCS LCA79                   ; CA64
    CLC                         ; CA66
    ADC #$10                    ; CA67
    CMP $0621                   ; CA69
    BCC LCA79                   ; CA6C
    LDA #$1F                    ; CA6E
    STA $0622                   ; CA70
    STY $0616                   ; CA73
    JMP LCA7E                   ; CA76
LCA79:
    INY                         ; CA79
    CPY #$05                    ; CA7A
    BCC LCA42                   ; CA7C
LCA7E:
    RTS                         ; CA7E
DrawPieces:
; sprite n for each piece n whose state is 1, at its socket
    LDA $061A                   ; CA7F
    AND #$03                    ; CA82
    STA $061A                   ; CA84
    CMP #$01                    ; CA87
    BNE LCAAE                   ; CA89
    LDA #$00                    ; CA8B
    LDY $0600                   ; CA8D
    LDX $0605,Y                 ; CA90
    STX $062A                   ; CA93
    LDX $0600                   ; CA96
    LDY $060B,X                 ; CA99
    LDX $062A                   ; CA9C
    JSR DrawSpriteAt            ; CA9F
    LDA $061B                   ; CAA2
    AND #$03                    ; CAA5
    STA $061B                   ; CAA7
    CMP #$01                    ; CAAA
    BNE LCAD1                   ; CAAC
LCAAE:
    LDA #$01                    ; CAAE
    LDY $0601                   ; CAB0
    LDX $0605,Y                 ; CAB3
    STX $062A                   ; CAB6
    LDX $0601                   ; CAB9
    LDY $060B,X                 ; CABC
    LDX $062A                   ; CABF
    JSR DrawSpriteAt            ; CAC2
    LDA $061C                   ; CAC5
    AND #$03                    ; CAC8
    STA $061C                   ; CACA
    CMP #$01                    ; CACD
    BNE LCAF4                   ; CACF
LCAD1:
    LDA #$02                    ; CAD1
    LDY $0602                   ; CAD3
    LDX $0605,Y                 ; CAD6
    STX $062A                   ; CAD9
    LDX $0602                   ; CADC
    LDY $060B,X                 ; CADF
    LDX $062A                   ; CAE2
    JSR DrawSpriteAt            ; CAE5
    LDA $061D                   ; CAE8
    AND #$03                    ; CAEB
    STA $061D                   ; CAED
    CMP #$01                    ; CAF0
    BNE LCB17                   ; CAF2
LCAF4:
    LDA #$03                    ; CAF4
    LDY $0603                   ; CAF6
    LDX $0605,Y                 ; CAF9
    STX $062A                   ; CAFC
    LDX $0603                   ; CAFF
    LDY $060B,X                 ; CB02
    LDX $062A                   ; CB05
    JSR DrawSpriteAt            ; CB08
    LDA $061E                   ; CB0B
    AND #$03                    ; CB0E
    STA $061E                   ; CB10
    CMP #$01                    ; CB13
    BNE LCB2E                   ; CB15
LCB17:
    LDA #$04                    ; CB17
    LDY $0604                   ; CB19
    LDX $0605,Y                 ; CB1C
    STX $062A                   ; CB1F
    LDX $0604                   ; CB22
    LDY $060B,X                 ; CB25
    LDX $062A                   ; CB28
    JSR DrawSpriteAt            ; CB2B
LCB2E:
    RTS                         ; CB2E
UpdatePieceFlash:
; every 12 frames ($0613) sets bit 0 of every piece state; in between draws the pieces without it with frames from $C1B5/$C1BA
    LDX $0613                   ; CB2F
    CPX #$00                    ; CB32
    BNE LCB66                   ; CB34
    LDA #$0C                    ; CB36
    STA $0613                   ; CB38
    LDA $061A                   ; CB3B
    ORA #$01                    ; CB3E
    STA $061A                   ; CB40
    LDA $061B                   ; CB43
    ORA #$01                    ; CB46
    STA $061B                   ; CB48
    LDA $061C                   ; CB4B
    ORA #$01                    ; CB4E
    STA $061C                   ; CB50
    LDA $061D                   ; CB53
    ORA #$01                    ; CB56
    STA $061D                   ; CB58
    LDA $061E                   ; CB5B
    ORA #$01                    ; CB5E
    STA $061E                   ; CB60
    JMP LCBBA                   ; CB63
LCB66:
    DEC $0613                   ; CB66
    LDA #$00                    ; CB69
    STA $062C                   ; CB6B
LCB6E:
    LDA $062C                   ; CB6E
    CMP #$05                    ; CB71
    BEQ LCBBA                   ; CB73
    TAX                         ; CB75
    LDA $061A,X                 ; CB76
    AND #$01                    ; CB79
    BNE LCBB4                   ; CB7B
    LDX $062C                   ; CB7D
    LDY $0600,X                 ; CB80
    LDX $0605,Y                 ; CB83
    STX $062A                   ; CB86
    LDY $062C                   ; CB89
    LDX $0600,Y                 ; CB8C
    LDY $060B,X                 ; CB8F
    STY $062B                   ; CB92
    LDX $0613                   ; CB95
    CPX #$06                    ; CB98
    BMI LCBA5                   ; CB9A
    LDX $062C                   ; CB9C
    LDA LC1B5,X                 ; CB9F
    JMP LCBAB                   ; CBA2
LCBA5:
    LDX $062C                   ; CBA5
    LDA LC1BA,X                 ; CBA8
LCBAB:
    LDX $062A                   ; CBAB
    LDY $062B                   ; CBAE
    JSR DrawSpriteAt            ; CBB1
LCBB4:
    INC $062C                   ; CBB4
    JMP LCB6E                   ; CBB7
LCBBA:
    RTS                         ; CBBA
AnimatePieceMove:
; for the piece in state 3: moves it to the target socket and draws sprite $13 along the path (GetMovePath), 15 steps; then advances its state, sound $11
    LDA #$00                    ; CBBB
    STA $062D                   ; CBBD
    LDA $061A                   ; CBC0
    CMP #$03                    ; CBC3
    BEQ LCBF5                   ; CBC5
    INC $062D                   ; CBC7
    LDA $061B                   ; CBCA
    CMP #$03                    ; CBCD
    BEQ LCBF5                   ; CBCF
    INC $062D                   ; CBD1
    LDA $061C                   ; CBD4
    CMP #$03                    ; CBD7
    BEQ LCBF5                   ; CBD9
    INC $062D                   ; CBDB
    LDA $061D                   ; CBDE
    CMP #$03                    ; CBE1
    BEQ LCBF5                   ; CBE3
    INC $062D                   ; CBE5
    LDA $061E                   ; CBE8
    CMP #$03                    ; CBEB
    BEQ LCBF5                   ; CBED
    INC $062D                   ; CBEF
    JMP LCC4E                   ; CBF2
LCBF5:
    LDY $062E                   ; CBF5
    LDX $0625                   ; CBF8
    LDA $0626                   ; CBFB
    STX $0617                   ; CBFE
    STA $0600,Y                 ; CC01
    JSR GetMovePath             ; CC04
    LDA $0626                   ; CC07
    ASL A                       ; CC0A
    ASL A                       ; CC0B
    ASL A                       ; CC0C
    ASL A                       ; CC0D
    CLC                         ; CC0E
    ADC $0627                   ; CC0F
    TAY                         ; CC12
    LDA ($00),Y                 ; CC13
    STA $062A                   ; CC15
    LDA ($04),Y                 ; CC18
    STA $062B                   ; CC1A
    LDX $062A                   ; CC1D
    LDY $062B                   ; CC20
    LDA #$13                    ; CC23
    JSR DrawSpriteAt            ; CC25
    LDA $0611                   ; CC28
    EOR #$01                    ; CC2B
    STA $0611                   ; CC2D
    LDA $0627                   ; CC30
    CLC                         ; CC33
    ADC $0611                   ; CC34
    STA $0627                   ; CC37
    CMP #$0F                    ; CC3A
    BNE LCC4E                   ; CC3C
    LDA #$00                    ; CC3E
    STA $0627                   ; CC40
    LDX $062D                   ; CC43
    INC $061A,X                 ; CC46
    LDA #$11                    ; CC49
    STA $05CD                   ; CC4B
LCC4E:
    RTS                         ; CC4E
GetMovePath:
; from socket $0625: X table pointer in $00/$01 and Y table pointer in $04/$05
    LDA $0625                   ; CC4F
    AND #$07                    ; CC52
    JSR JumpTableA              ; CC54
    .word LCC67                 ; CC57
    .word LCC78                 ; CC59
    .word LCC89                 ; CC5B
    .word LCC9A                 ; CC5D
    .word LCCAB                 ; CC5F
    .word LCCBC                 ; CC61
    .word LCCCD                 ; CC63
    .word LCCCD                 ; CC65
LCC67:
    LDA #$FF                    ; CC67
    STA $00                     ; CC69
    LDA #$C2                    ; CC6B
    STA $01                     ; CC6D
    LDA #$3F                    ; CC6F
    STA $04                     ; CC71
    LDA #$C5                    ; CC73
    STA $05                     ; CC75
    RTS                         ; CC77
LCC78:
    LDA #$5F                    ; CC78
    STA $00                     ; CC7A
    LDA #$C3                    ; CC7C
    STA $01                     ; CC7E
    LDA #$9F                    ; CC80
    STA $04                     ; CC82
    LDA #$C5                    ; CC84
    STA $05                     ; CC86
    RTS                         ; CC88
LCC89:
    LDA #$BF                    ; CC89
    STA $00                     ; CC8B
    LDA #$C3                    ; CC8D
    STA $01                     ; CC8F
    LDA #$FF                    ; CC91
    STA $04                     ; CC93
    LDA #$C5                    ; CC95
    STA $05                     ; CC97
    RTS                         ; CC99
LCC9A:
    LDA #$1F                    ; CC9A
    STA $00                     ; CC9C
    LDA #$C4                    ; CC9E
    STA $01                     ; CCA0
    LDA #$5F                    ; CCA2
    STA $04                     ; CCA4
    LDA #$C6                    ; CCA6
    STA $05                     ; CCA8
    RTS                         ; CCAA
LCCAB:
    LDA #$7F                    ; CCAB
    STA $00                     ; CCAD
    LDA #$C4                    ; CCAF
    STA $01                     ; CCB1
    LDA #$BF                    ; CCB3
    STA $04                     ; CCB5
    LDA #$C6                    ; CCB7
    STA $05                     ; CCB9
    RTS                         ; CCBB
LCCBC:
    LDA #$DF                    ; CCBC
    STA $00                     ; CCBE
    LDA #$C4                    ; CCC0
    STA $01                     ; CCC2
    LDA #$1F                    ; CCC4
    STA $04                     ; CCC6
    LDA #$C7                    ; CCC8
    STA $05                     ; CCCA
    RTS                         ; CCCC
LCCCD:
    LDA #$FF                    ; CCCD
    STA $00                     ; CCCF
    LDA #$C2                    ; CCD1
    STA $01                     ; CCD3
    LDA #$3F                    ; CCD5
    STA $04                     ; CCD7
    LDA #$C5                    ; CCD9
    STA $05                     ; CCDB
    RTS                         ; CCDD
UpdateClock:
; draws the 3 clock digits and counts them down once every $3C frames; at 000 sets $0619 = 2
    LDX $064B                   ; CCDE
    LDA LC1AB,X                 ; CCE1
    LDX #$E0                    ; CCE4
    LDY #$14                    ; CCE6
    JSR DrawSpriteAt            ; CCE8
    LDX $064C                   ; CCEB
    LDA LC1AB,X                 ; CCEE
    LDX #$D8                    ; CCF1
    LDY #$14                    ; CCF3
    JSR DrawSpriteAt            ; CCF5
    LDX $064D                   ; CCF8
    LDA LC1AB,X                 ; CCFB
    LDX #$D0                    ; CCFE
    LDY #$14                    ; CD00
    JSR DrawSpriteAt            ; CD02
    INC $064A                   ; CD05
    LDA $064A                   ; CD08
    CMP #$3C                    ; CD0B
    BNE LCD32                   ; CD0D
    LDA #$00                    ; CD0F
    STA $064A                   ; CD11
    DEC $064B                   ; CD14
    BPL LCD32                   ; CD17
    LDA #$09                    ; CD19
    STA $064B                   ; CD1B
    DEC $064C                   ; CD1E
    BPL LCD32                   ; CD21
    LDA #$09                    ; CD23
    STA $064C                   ; CD25
    DEC $064D                   ; CD28
    BPL LCD32                   ; CD2B
    LDA #$02                    ; CD2D
    STA $0619                   ; CD2F
LCD32:
    RTS                         ; CD32
DrawLifeIcons:
; a 2x2 stage block per life beyond the current one; with no lives left sets $0619 = 5
    LDX $0615                   ; CD33
    CPX #$00                    ; CD36
    BEQ LCD89                   ; CD38
    DEX                         ; CD3A
    STX $062A                   ; CD3B
    LDA #$48                    ; CD3E
    STA $062B                   ; CD40
LCD43:
    CPX #$00                    ; CD43
    BEQ LCD8E                   ; CD45
    LDA #$C0                    ; CD47
    STA $04                     ; CD49
    LDA #$05                    ; CD4B
    STA $05                     ; CD4D
    LDA $062B                   ; CD4F
    STA $02                     ; CD52
    LDA #$00                    ; CD54
    STA $03                     ; CD56
    LDA #$02                    ; CD58
    STA $06                     ; CD5A
    LDA #$02                    ; CD5C
    STA $07                     ; CD5E
    JSR QueueScreenBlock        ; CD60
    LDA #$C0                    ; CD63
    STA $04                     ; CD65
    LDA #$05                    ; CD67
    STA $05                     ; CD69
    LDA $062B                   ; CD6B
    STA $02                     ; CD6E
    LDA #$00                    ; CD70
    STA $03                     ; CD72
    LDA #$02                    ; CD74
    STA $06                     ; CD76
    LDA #$02                    ; CD78
    STA $07                     ; CD7A
    JSR QueueScreenBlock_2      ; CD7C
    DEX                         ; CD7F
    DEC $062B                   ; CD80
    DEC $062B                   ; CD83
    JMP LCD43                   ; CD86
LCD89:
    LDA #$05                    ; CD89
    STA $0619                   ; CD8B
LCD8E:
    RTS                         ; CD8E
DrawLevelNumber:
; two digit sprites for level $0618 + 1 at ($80/$88,$14)
    LDA #$00                    ; CD8F
    STA $064F                   ; CD91
    LDX $0618                   ; CD94
    INX                         ; CD97
    TXA                         ; CD98
LCD99:
    CMP #$0A                    ; CD99
    BMI LCDA6                   ; CD9B
    SEC                         ; CD9D
    SBC #$0A                    ; CD9E
    INC $064F                   ; CDA0
    JMP LCD99                   ; CDA3
LCDA6:
    STA $064E                   ; CDA6
    LDX $064E                   ; CDA9
    LDA LC1AB,X                 ; CDAC
    LDX #$88                    ; CDAF
    LDY #$14                    ; CDB1
    JSR DrawSpriteAt            ; CDB3
    LDX $064F                   ; CDB6
    LDA LC1AB,X                 ; CDB9
    LDX #$80                    ; CDBC
    LDY #$14                    ; CDBE
    JSR DrawSpriteAt            ; CDC0
    RTS                         ; CDC3
DrawCursor:
; sprite $0622 at $0620/$0621
    LDA $0622                   ; CDC4
    LDX $0620                   ; CDC7
    LDY $0621                   ; CDCA
    JSR DrawSpriteAt            ; CDCD
    RTS                         ; CDD0
ShowLevelDone:
; sound $12, queues an 8x2 stage block at PPU $01CC, waits $0612 frames
    LDA #$12                    ; CDD1
    STA $05CD                   ; CDD3
    LDA #$D2                    ; CDD6
    STA $04                     ; CDD8
    LDA #$09                    ; CDDA
    STA $05                     ; CDDC
    LDA #$CC                    ; CDDE
    STA $02                     ; CDE0
    LDA #$01                    ; CDE2
    STA $03                     ; CDE4
    LDA #$08                    ; CDE6
    STA $06                     ; CDE8
    LDA #$02                    ; CDEA
    STA $07                     ; CDEC
    JSR QueueScreenBlock        ; CDEE
    LDA #$D2                    ; CDF1
    STA $04                     ; CDF3
    LDA #$09                    ; CDF5
    STA $05                     ; CDF7
    LDA #$CC                    ; CDF9
    STA $02                     ; CDFB
    LDA #$01                    ; CDFD
    STA $03                     ; CDFF
    LDA #$08                    ; CE01
    STA $06                     ; CE03
    LDA #$02                    ; CE05
    STA $07                     ; CE07
    JSR QueueScreenBlock_2      ; CE09
LCE0C:
    JSR EndFrame                ; CE0C
    LDA $0612                   ; CE0F
    CMP #$00                    ; CE12
    BEQ LCE1C                   ; CE14
    DEC $0612                   ; CE16
    JMP LCE0C                   ; CE19
LCE1C:
    LDA #$30                    ; CE1C
    STA $0612                   ; CE1E
    RTS                         ; CE21
ShowTimeUp:
; queues another 8x2 stage block at PPU $01CC, waits $0612 frames
    LDA #$C0                    ; CE22
    STA $04                     ; CE24
    LDA #$09                    ; CE26
    STA $05                     ; CE28
    LDA #$CC                    ; CE2A
    STA $02                     ; CE2C
    LDA #$01                    ; CE2E
    STA $03                     ; CE30
    LDA #$08                    ; CE32
    STA $06                     ; CE34
    LDA #$02                    ; CE36
    STA $07                     ; CE38
    JSR QueueScreenBlock        ; CE3A
    LDA #$C0                    ; CE3D
    STA $04                     ; CE3F
    LDA #$09                    ; CE41
    STA $05                     ; CE43
    LDA #$CC                    ; CE45
    STA $02                     ; CE47
    LDA #$01                    ; CE49
    STA $03                     ; CE4B
    LDA #$08                    ; CE4D
    STA $06                     ; CE4F
    LDA #$02                    ; CE51
    STA $07                     ; CE53
    JSR QueueScreenBlock_2      ; CE55
LCE58:
    JSR EndFrame                ; CE58
    LDA $0612                   ; CE5B
    CMP #$00                    ; CE5E
    BEQ LCE68                   ; CE60
    DEC $0612                   ; CE62
    JMP LCE58                   ; CE65
LCE68:
    LDA #$30                    ; CE68
    STA $0612                   ; CE6A
    RTS                         ; CE6D
DrawPauseText:
; queues an 8x2 stage block at PPU $01CC and ends the frame
    LDA #$C8                    ; CE6E
    STA $04                     ; CE70
    LDA #$09                    ; CE72
    STA $05                     ; CE74
    LDA #$CC                    ; CE76
    STA $02                     ; CE78
    LDA #$01                    ; CE7A
    STA $03                     ; CE7C
    LDA #$08                    ; CE7E
    STA $06                     ; CE80
    LDA #$02                    ; CE82
    STA $07                     ; CE84
    JSR QueueScreenBlock        ; CE86
    LDA #$C8                    ; CE89
    STA $04                     ; CE8B
    LDA #$09                    ; CE8D
    STA $05                     ; CE8F
    LDA #$CC                    ; CE91
    STA $02                     ; CE93
    LDA #$01                    ; CE95
    STA $03                     ; CE97
    LDA #$08                    ; CE99
    STA $06                     ; CE9B
    LDA #$02                    ; CE9D
    STA $07                     ; CE9F
    JSR QueueScreenBlock_2      ; CEA1
    JSR EndFrame                ; CEA4
    RTS                         ; CEA7
ShowAllLevelsDone:
; queues stage blocks, then waits for A
    LDA #$C0                    ; CEA8
    STA $04                     ; CEAA
    LDA #$0D                    ; CEAC
    STA $05                     ; CEAE
    LDA #$CA                    ; CEB0
    STA $02                     ; CEB2
    LDA #$01                    ; CEB4
    STA $03                     ; CEB6
    LDA #$08                    ; CEB8
    STA $06                     ; CEBA
    LDA #$02                    ; CEBC
    STA $07                     ; CEBE
    JSR QueueScreenBlock        ; CEC0
    LDA #$C0                    ; CEC3
    STA $04                     ; CEC5
    LDA #$0D                    ; CEC7
    STA $05                     ; CEC9
    LDA #$CA                    ; CECB
    STA $02                     ; CECD
    LDA #$01                    ; CECF
    STA $03                     ; CED1
    LDA #$08                    ; CED3
    STA $06                     ; CED5
    LDA #$02                    ; CED7
    STA $07                     ; CED9
    JSR QueueScreenBlock_2      ; CEDB
    LDA #$C0                    ; CEDE
    CLC                         ; CEE0
    ADC #$08                    ; CEE1
    STA $04                     ; CEE3
    LDA #$0D                    ; CEE5
    STA $05                     ; CEE7
    LDA #$CA                    ; CEE9
    CLC                         ; CEEB
    ADC #$08                    ; CEEC
    STA $02                     ; CEEE
    LDA #$01                    ; CEF0
    STA $03                     ; CEF2
    LDA #$04                    ; CEF4
    STA $06                     ; CEF6
    LDA #$02                    ; CEF8
    STA $07                     ; CEFA
    JSR QueueScreenBlock        ; CEFC
    LDA #$C0                    ; CEFF
    CLC                         ; CF01
    ADC #$08                    ; CF02
    STA $04                     ; CF04
    LDA #$0D                    ; CF06
    STA $05                     ; CF08
    LDA #$CA                    ; CF0A
    CLC                         ; CF0C
    ADC #$08                    ; CF0D
    STA $02                     ; CF0F
    LDA #$01                    ; CF11
    STA $03                     ; CF13
    LDA #$04                    ; CF15
    STA $06                     ; CF17
    LDA #$02                    ; CF19
    STA $07                     ; CF1B
    JSR QueueScreenBlock_2      ; CF1D
LCF20:
    JSR JmpBiosKeyFun           ; CF20
    LDA PadPressed              ; CF23
    AND #$80                    ; CF25
    BNE LCF2F                   ; CF27
    JSR EndFrame                ; CF29
    JMP LCF20                   ; CF2C
LCF2F:
    RTS                         ; CF2F
ShowGameOver:
; queues stage blocks, then waits for A
    LDA #$C4                    ; CF30
    STA $04                     ; CF32
    LDA #$05                    ; CF34
    STA $05                     ; CF36
    LDA #$C6                    ; CF38
    STA $02                     ; CF3A
    LDA #$01                    ; CF3C
    STA $03                     ; CF3E
    LDA #$08                    ; CF40
    STA $06                     ; CF42
    LDA #$02                    ; CF44
    STA $07                     ; CF46
    JSR QueueScreenBlock        ; CF48
    LDA #$C4                    ; CF4B
    STA $04                     ; CF4D
    LDA #$05                    ; CF4F
    STA $05                     ; CF51
    LDA #$C6                    ; CF53
    STA $02                     ; CF55
    LDA #$01                    ; CF57
    STA $03                     ; CF59
    LDA #$08                    ; CF5B
    STA $06                     ; CF5D
    LDA #$02                    ; CF5F
    STA $07                     ; CF61
    JSR QueueScreenBlock_2      ; CF63
    LDA #$C4                    ; CF66
    CLC                         ; CF68
    ADC #$0A                    ; CF69
    STA $04                     ; CF6B
    LDA #$05                    ; CF6D
    STA $05                     ; CF6F
    LDA #$C6                    ; CF71
    CLC                         ; CF73
    ADC #$0C                    ; CF74
    STA $02                     ; CF76
    LDA #$01                    ; CF78
    STA $03                     ; CF7A
    LDA #$08                    ; CF7C
    STA $06                     ; CF7E
    LDA #$02                    ; CF80
    STA $07                     ; CF82
    JSR QueueScreenBlock        ; CF84
    LDA #$C4                    ; CF87
    CLC                         ; CF89
    ADC #$0A                    ; CF8A
    STA $04                     ; CF8C
    LDA #$05                    ; CF8E
    STA $05                     ; CF90
    LDA #$C6                    ; CF92
    CLC                         ; CF94
    ADC #$0C                    ; CF95
    STA $02                     ; CF97
    LDA #$01                    ; CF99
    STA $03                     ; CF9B
    LDA #$08                    ; CF9D
    STA $06                     ; CF9F
    LDA #$02                    ; CFA1
    STA $07                     ; CFA3
    JSR QueueScreenBlock_2      ; CFA5
LCFA8:
    JSR JmpBiosKeyFun           ; CFA8
    LDA PadPressed              ; CFAB
    AND #$80                    ; CFAD
    BNE LCFB7                   ; CFAF
    JSR EndFrame                ; CFB1
    JMP LCFA8                   ; CFB4
LCFB7:
    RTS                         ; CFB7
CheckPuzzleSolved:
; when every piece n sits on socket n and all states are 1, sets $0619 = 1
    LDA #$00                    ; CFB8
    STA $062A                   ; CFBA
LCFBD:
    LDX $062A                   ; CFBD
    LDA $0600,X                 ; CFC0
    CMP $062A                   ; CFC3
    BNE LCFFD                   ; CFC6
    INC $062A                   ; CFC8
    LDA $062A                   ; CFCB
    CMP #$05                    ; CFCE
    BEQ LCFD5                   ; CFD0
    JMP LCFBD                   ; CFD2
LCFD5:
    LDA $061A                   ; CFD5
    CMP #$01                    ; CFD8
    BNE LCFFD                   ; CFDA
    LDA $061B                   ; CFDC
    CMP #$01                    ; CFDF
    BNE LCFFD                   ; CFE1
    LDA $061C                   ; CFE3
    CMP #$01                    ; CFE6
    BNE LCFFD                   ; CFE8
    LDA $061D                   ; CFEA
    CMP #$01                    ; CFED
    BNE LCFFD                   ; CFEF
    LDA $061E                   ; CFF1
    CMP #$01                    ; CFF4
    BNE LCFFD                   ; CFF6
    LDA #$01                    ; CFF8
    STA $0619                   ; CFFA
LCFFD:
    RTS                         ; CFFD
ReadCursorPad:
; Up/Down/Left/Right move the cursor one pixel; FindPieceUnderCursor; A pressed: StartPieceMove
    LDA PadHeld                 ; CFFE
    AND #$08                    ; D000
    BEQ LD00E                   ; D002
    LDA $0621                   ; D004
    CMP #$00                    ; D007
    BEQ LD00E                   ; D009
    DEC $0621                   ; D00B
LD00E:
    LDA PadHeld                 ; D00E
    AND #$04                    ; D010
    BEQ LD01E                   ; D012
    LDA $0621                   ; D014
    CMP #$F0                    ; D017
    BEQ LD01E                   ; D019
    INC $0621                   ; D01B
LD01E:
    LDA PadHeld                 ; D01E
    AND #$02                    ; D020
    BEQ LD02E                   ; D022
    LDA $0620                   ; D024
    CMP #$00                    ; D027
    BEQ LD02E                   ; D029
    DEC $0620                   ; D02B
LD02E:
    LDA PadHeld                 ; D02E
    AND #$01                    ; D030
    BEQ LD03E                   ; D032
    LDA $0620                   ; D034
    CMP #$FF                    ; D037
    BEQ LD03E                   ; D039
    INC $0620                   ; D03B
LD03E:
    JSR FindPieceUnderCursor    ; D03E
    LDA PadPressed              ; D041
    AND #$80                    ; D043
    BEQ LD04A                   ; D045
    JSR StartPieceMove          ; D047
LD04A:
    RTS                         ; D04A
PauseGame:
; sound $10; until Start is pressed again draws the pause text each frame; then DrawBoard
    LDA #$10                    ; D04B
    STA $05CD                   ; D04D
LD050:
    JSR JmpBiosKeyFun           ; D050
    LDA PadPressed              ; D053
    AND #$10                    ; D055
    BNE LD062                   ; D057
    JSR DrawPauseText           ; D059
    JSR EndFrame                ; D05C
    JMP LD050                   ; D05F
LD062:
    JSR DrawBoard               ; D062
    RTS                         ; D065
DrawBoard:
; SetBoardGraphics, then queues the level's picture ($C77F) block by block, columns 0-12 in steps of 4 over rows 0-6, one block per frame
    JSR SetBoardGraphics        ; D066
    JSR GetBoardSource          ; D069
    LDA #$48                    ; D06C
    STA $0642                   ; D06E
    LDA #$01                    ; D071
    STA $0643                   ; D073
    LDA $5000                   ; D076
    LDA #$00                    ; D079
    TAY                         ; D07B
LD07C:
    LDA #$00                    ; D07C
    TAX                         ; D07E
LD07F:
    TXA                         ; D07F
    STA $0644                   ; D080
    TYA                         ; D083
    STA $0645                   ; D084
    JSR GetBoardBlockSource     ; D087
    JSR GetBoardBlockTarget     ; D08A
    JSR QueueBoardBlock         ; D08D
    TXA                         ; D090
    CLC                         ; D091
    ADC #$04                    ; D092
    TAX                         ; D094
    SEC                         ; D095
    SBC #$10                    ; D096
    BCS LD09D                   ; D098
    JMP LD07F                   ; D09A
LD09D:
    INY                         ; D09D
    TYA                         ; D09E
    SEC                         ; D09F
    SBC #$07                    ; D0A0
    BCC LD07C                   ; D0A2
    RTS                         ; D0A4
SetBoardGraphics:
; at level 0 and level 13 (tracked in $0648) loads a stage and the sprite CHR banks and palettes
    LDA $0618                   ; D0A5
    BNE LD0E5                   ; D0A8
    LDA $0648                   ; D0AA
    BEQ LD124                   ; D0AD
    LDA #$00                    ; D0AF
    STA $0648                   ; D0B1
    LDA #$00                    ; D0B4
    STA $58                     ; D0B6
    LDA #$00                    ; D0B8
    STA $59                     ; D0BA
    LDA #$00                    ; D0BC
    JSR LoadStageNumber         ; D0BE
    LDA #$0D                    ; D0C1
    STA Addr8000Bank            ; D0C3
    JSR MapRom8000              ; D0C5
    LDA #$00                    ; D0C8
    STA $00                     ; D0CA
    LDA #$00                    ; D0CC
    STA $01                     ; D0CE
    LDA #$0C                    ; D0D0
    STA $B9                     ; D0D2
    JSR SetSpriteChrBanks       ; D0D4
    LDA #$45                    ; D0D7
    STA $04                     ; D0D9
    LDA #$85                    ; D0DB
    STA $05                     ; D0DD
    JSR LoadPaletteBlocks       ; D0DF
    JMP LD124                   ; D0E2
LD0E5:
    LDA $0618                   ; D0E5
    CMP #$0D                    ; D0E8
    BNE LD124                   ; D0EA
    LDA $0648                   ; D0EC
    BNE LD124                   ; D0EF
    LDA #$01                    ; D0F1
    STA $0648                   ; D0F3
    LDA #$00                    ; D0F6
    STA $58                     ; D0F8
    LDA #$00                    ; D0FA
    STA $59                     ; D0FC
    LDA #$01                    ; D0FE
    JSR LoadStageNumber         ; D100
    LDA #$0D                    ; D103
    STA Addr8000Bank            ; D105
    JSR MapRom8000              ; D107
    LDA #$00                    ; D10A
    STA $00                     ; D10C
    LDA #$00                    ; D10E
    STA $01                     ; D110
    LDA #$0C                    ; D112
    STA $B9                     ; D114
    JSR SetSpriteChrBanks       ; D116
    LDA #$45                    ; D119
    STA $04                     ; D11B
    LDA #$85                    ; D11D
    STA $05                     ; D11F
    JSR LoadPaletteBlocks       ; D121
LD124:
    RTS                         ; D124
GetBoardSource:
; level $0618 -> screen-block offset $0640/$0641 from $C77F
    TXA                         ; D125
    PHA                         ; D126
    TYA                         ; D127
    PHA                         ; D128
    LDA $0618                   ; D129
    ASL A                       ; D12C
    TAX                         ; D12D
    LDA LC77F,X                 ; D12E
    STA $0640                   ; D131
    LDA LC780,X                 ; D134
    STA $0641                   ; D137
    PLA                         ; D13A
    TAY                         ; D13B
    PLA                         ; D13C
    TAX                         ; D13D
    RTS                         ; D13E
QueueBoardBlock:
; QueueScreenBlock and QueueScreenBlock_2 from $0640/$0641 to $0642/$0643, then EndFrame
    LDA $0640                   ; D13F
    STA $04                     ; D142
    LDA $0641                   ; D144
    STA $05                     ; D147
    LDA $0642                   ; D149
    STA $02                     ; D14C
    LDA $0643                   ; D14E
    STA $03                     ; D151
    LDA #$04                    ; D153
    STA $06                     ; D155
    LDA #$02                    ; D157
    STA $07                     ; D159
    JSR QueueScreenBlock        ; D15B
    LDA $0640                   ; D15E
    STA $04                     ; D161
    LDA $0641                   ; D163
    STA $05                     ; D166
    LDA $0642                   ; D168
    STA $02                     ; D16B
    LDA $0643                   ; D16D
    STA $03                     ; D170
    LDA #$04                    ; D172
    STA $06                     ; D174
    LDA #$02                    ; D176
    STA $07                     ; D178
    JSR QueueScreenBlock_2      ; D17A
    JSR EndFrame                ; D17D
    RTS                         ; D180
GetBoardBlockSource:
; $0640/$0641 = level offset + row $0645 * $40 + column $0644
    TXA                         ; D181
    PHA                         ; D182
    TYA                         ; D183
    PHA                         ; D184
    JSR GetBoardSource          ; D185
    LDA $0645                   ; D188
    BEQ LD1A3                   ; D18B
    TAY                         ; D18D
LD18E:
    LDA $0640                   ; D18E
    CLC                         ; D191
    ADC #$40                    ; D192
    STA $0640                   ; D194
    LDA $0641                   ; D197
    ADC #$00                    ; D19A
    STA $0641                   ; D19C
    DEY                         ; D19F
    TYA                         ; D1A0
    BNE LD18E                   ; D1A1
LD1A3:
    LDA $0640                   ; D1A3
    CLC                         ; D1A6
    ADC $0644                   ; D1A7
    STA $0640                   ; D1AA
    LDA $0641                   ; D1AD
    ADC #$00                    ; D1B0
    STA $0641                   ; D1B2
    PLA                         ; D1B5
    TAY                         ; D1B6
    PLA                         ; D1B7
    TAX                         ; D1B8
    RTS                         ; D1B9
GetBoardBlockTarget:
; $0642/$0643 = base + row $0645 * $40 + column $0644
    TXA                         ; D1BA
    PHA                         ; D1BB
    TYA                         ; D1BC
    PHA                         ; D1BD
    LDA #$48                    ; D1BE
    STA $0642                   ; D1C0
    LDA #$01                    ; D1C3
    STA $0643                   ; D1C5
    LDA $0645                   ; D1C8
    BEQ LD1E3                   ; D1CB
    TAY                         ; D1CD
LD1CE:
    LDA $0642                   ; D1CE
    CLC                         ; D1D1
    ADC #$40                    ; D1D2
    STA $0642                   ; D1D4
    LDA $0643                   ; D1D7
    ADC #$00                    ; D1DA
    STA $0643                   ; D1DC
    DEY                         ; D1DF
    TYA                         ; D1E0
    BNE LD1CE                   ; D1E1
LD1E3:
    LDA $0642                   ; D1E3
    CLC                         ; D1E6
    ADC $0644                   ; D1E7
    STA $0642                   ; D1EA
    LDA $0643                   ; D1ED
    ADC #$00                    ; D1F0
    STA $0643                   ; D1F2
    PLA                         ; D1F5
    TAY                         ; D1F6
    PLA                         ; D1F7
    TAX                         ; D1F8
    RTS                         ; D1F9
    .incbin "baserom.bin", $23D1FA, $0501   ; 0% read by CPU
LD6FB:
    .byte $00
LD6FC:
    .byte $00
LD6FD:
    .byte $00
LD6FE:
    .byte $00
LD6FF:
    .byte $00
LD700:
    .byte $00
ReturnToMenu:
    LDY #$00                    ; D701
    CLD                         ; D703
    SEI                         ; D704
    LDX #$FF                    ; D705
    TXS                         ; D707
    LDA #$00                    ; D708
    STA PPUCTRL                 ; D70A
    STA PPUMASK                 ; D70D
    STA PPUSCROLL               ; D710
    STA PPUSCROLL               ; D713
    STA VT_TIMER_IRQOFF         ; D716
    LDA #$00                    ; D719
    STA SND_CHN                 ; D71B
    LDA #$C0                    ; D71E
    STA JOY2                    ; D720
LD723:
    LDA PPUSTATUS               ; D723
    BMI LD723                   ; D726
LD728:
    LDA PPUSTATUS               ; D728
    BPL LD728                   ; D72B
    LDA #$3F                    ; D72D
    STA PPUADDR                 ; D72F
    LDA #$00                    ; D732
    STA PPUADDR                 ; D734
    LDX #$00                    ; D737
LD739:
    LDA #$0E                    ; D739
    STA PPUDATA                 ; D73B
    INX                         ; D73E
    BNE LD739                   ; D73F
    TYA                         ; D741
    PHA                         ; D742
    LDA LD6FB,Y                 ; D743
    PHA                         ; D746
    LDA LD6FC,Y                 ; D747
    PHA                         ; D74A
    LDA LD6FD,Y                 ; D74B
    PHA                         ; D74E
    LDA LD6FE,Y                 ; D74F
    PHA                         ; D752
    LDA LD6FF,Y                 ; D753
    PHA                         ; D756
    LDA LD700,Y                 ; D757
    PHA                         ; D75A
    LDX #$00                    ; D75B
LD75D:
    LDA LD76F,X                 ; D75D
    STA $0100,X                 ; D760
    INX                         ; D763
    TXA                         ; D764
    CLC                         ; D765
    ADC #$6F                    ; D766
    CMP #$9B                    ; D768
    BNE LD75D                   ; D76A
    JMP $0100                   ; D76C
LD76F:
    .incbin "baserom.bin", $23D76F, $0891   ; never accessed in recorded play
