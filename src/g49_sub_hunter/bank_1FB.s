; Sub Hunter -- bank $1FB, file $3F6000-$3F7FFF, CPU $8000-$9FFF
; code 3433 bytes, CPU data 870, graphics 0, untouched 5396
.segment "BANK_1FB"

; data region $3F6000-$3F6000 (unused): bank 1FB $8000: bank ID byte, the bank's own number as the game stores it in Addr8000Bank ($06: LDA #$06 / STA Addr8000Bank at $F9EC maps this sound bank; bank 1FD starts with $0A, mapped by LDA #$0A at $C152, 1FC with $01, 1FE $0C, 1FF $0E); nothing reads it
    .incbin "baserom.bin", $3F6000, $0800   ; never accessed in recorded play
StopAllSounds:
; clear the six channel sound numbers $0C19-$0C1E and $0C7C, then SilenceApu
    LDA #$00                    ; 8800
    STX SndPtr                  ; 8802
    TAX                         ; 8804
B1FB_8805:
    STA SndChanSound,X          ; 8805
    INX                         ; 8808
    CPX #$06                    ; 8809
    BCC B1FB_8805               ; 880B
    STA SndFrameDivider         ; 880D
    LDX SndPtr                  ; 8810
SilenceApu:
; triangle off and on, square/noise volume $30, sweeps $7F (ApuWriteDelay after each write)
    LDA #$0B                    ; 8812
    STA SND_CHN                 ; 8814
    LDA #$00                    ; 8817
    STA TRI_LINEAR              ; 8819
    LDA #$0F                    ; 881C
    STA SND_CHN                 ; 881E
    LDA #$30                    ; 8821
    STA SQ1_VOL                 ; 8823
    JSR ApuWriteDelay           ; 8826
    STA SQ2_VOL                 ; 8829
    JSR ApuWriteDelay           ; 882C
    STA NOISE_VOL               ; 882F
    JSR ApuWriteDelay           ; 8832
    LDA #$7F                    ; 8835
    JSR ApuWriteDelay           ; 8837
    STA SQ1_SWEEP               ; 883A
    JSR ApuWriteDelay           ; 883D
    STA SQ2_SWEEP               ; 8840
    RTS                         ; 8843
PlaySound:
; A = sound: $0C70 = A; >= $37 goes elsewhere, >= $28 StopAllSounds first; then StartSoundTracks
    STA SndCurSound             ; 8844
    CMP #$37                    ; 8847
    BCC B1FB_884E               ; 8849
    JMP PlayDmcSample           ; 884B
B1FB_884E:
    CMP #$28                    ; 884E
    BCC B1FB_8855               ; 8850
    JSR StopAllSounds           ; 8852
B1FB_8855:
    JMP StartSoundTracks        ; 8855
StartSoundTracks:
; pointer table $98CB[sound]: for each track, if the sound outranks the channel's ($0C19,X), set its data pointer $0C37/$0C3D and reset its state
    STX SndScratch              ; 8858
    STY SndScratch+1            ; 885A
    LDA SndCurSound             ; 885C
    ASL A                       ; 885F
    TAY                         ; 8860
    LDA B1FB_98CB,Y             ; 8861
    STA SndHeaderPtr            ; 8864
    INY                         ; 8866
    LDA B1FB_98CB,Y             ; 8867
    STA SndHeaderPtr+1          ; 886A
    LDY #$00                    ; 886C
    LDA (SndHeaderPtr),Y        ; 886E
    STA SndTrackCount           ; 8870
B1FB_8872:
    INY                         ; 8872
    LDA (SndHeaderPtr),Y        ; 8873
    TAX                         ; 8875
    LDA SndCurSound             ; 8876
    CMP SndChanSound,X          ; 8879
    BCS B1FB_8883               ; 887C
    INY                         ; 887E
; data region $3F687F-$3F6882 (code): bank 1FB $887F-$8883: reached from the not-taken side of BCS $887C
    INY                         ; 887F
    JMP B1FB_88E9               ; 8880
B1FB_8883:
    INY                         ; 8883
    LDA (SndHeaderPtr),Y        ; 8884
    STA SndStreamLo,X           ; 8886
    STA SndTrackPtr             ; 8889
    INY                         ; 888B
    LDA (SndHeaderPtr),Y        ; 888C
    STA SndStreamHi,X           ; 888E
    STA SndTrackPtr+1           ; 8891
    LDA #$00                    ; 8893
    STA SndLoopCount,X          ; 8895
    LDA #$01                    ; 8898
    STA SndNoteTimer,X          ; 889A
    CPX #$03                    ; 889D
    BEQ B1FB_88CD               ; 889F
    LDA #$F8                    ; 88A1
    STA SndPeriodHiLast,X       ; 88A3
    CPX #$05                    ; 88A6
    BEQ B1FB_88CD               ; 88A8
    LDA #$00                    ; 88AA
    STA SndChanMode,X           ; 88AC
    STA SndVolumeLimit,X        ; 88AF
    STA SndPeriodOffset,X       ; 88B2
    CPX #$04                    ; 88B5
    BEQ B1FB_88CD               ; 88B7
    STA SndTranspose,X          ; 88B9
    CPX #$02                    ; 88BC
    BEQ B1FB_88CD               ; 88BE
    STA SndAltDuty,X            ; 88C0
    LDA #$01                    ; 88C3
    STA SndPitchEnvDelay,X      ; 88C5
    LDA #$80                    ; 88C8
    STA SndEchoMode,X           ; 88CA
B1FB_88CD:
    STY SndPtr                  ; 88CD
    LDY #$00                    ; 88CF
    LDA (SndTrackPtr),Y         ; 88D1
    INY                         ; 88D3
    CMP #$10                    ; 88D4
    BCC B1FB_88DD               ; 88D6
    CPX #$04                    ; 88D8
    BEQ B1FB_88DD               ; 88DA
    DEY                         ; 88DC
B1FB_88DD:
    TYA                         ; 88DD
    STA SndChanFlags,X          ; 88DE
    LDY SndPtr                  ; 88E1
    LDA SndCurSound             ; 88E3
    STA SndChanSound,X          ; 88E6
B1FB_88E9:
    DEC SndTrackCount           ; 88E9
    BMI B1FB_88F0               ; 88EB
    JMP B1FB_8872               ; 88ED
B1FB_88F0:
    LDX SndScratch              ; 88F0
    LDY SndScratch+1            ; 88F2
    RTS                         ; 88F4
; data region $3F68F5-$3F690B (unused): bank 1FB $88F5-$890B: the start of the sound-driver mute routine at $88F5 (ApplySoundMute in Fungi), decoded by hand as code up to the RTS at $8910: STA $0C6F / CMP #$00 / BEQ $88FF / JMP $8812 / LDA $0C1D / BNE $8910 / LDA $0C19 / BEQ $8910 / LDX #$00 / LDY opcode; the next line holds its last 5 bytes. Its only caller is JSR $88F5 at $895F in the routines $8941/$8957 that the line for $8941 identifies as called by nothing (no operand, word or immediate pair in banks 1F8-1FF gives $8941 or $8957); the word $88F5 occurs only as that operand. The read flags on $88F5 and $890B are dummy reads (byte after the RTS at $88F4; wrong-page read of the taken BNE $8A0B at $89EF)
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$12,$88,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0
; data region $3F690C-$3F6910 (unused): bank 1FB $890C-$8910: end of the sound-driver routine at $88F5 (... LDY #$00 / JSR RestoreChannelVolume / RTS); its only caller is the unused routine at $8957 (JSR $88F5 at $895F)
    .byte $00,$20,$1B,$89,$60
B1FB_8911:
; data region $3F6911-$3F6940 (code): bank 1FB $8911-$8941: reached from the not-taken side of BEQ $9478
    LDA #$30                    ; 8911
    STA SQ1_VOL,X               ; 8913
    JSR ApuWriteDelay           ; 8916
    BNE B1FB_892D               ; 8919
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0C25,X & $41, $0C7B), else $0C6D,X through $8A85; then the saved period $0CBB/$0C67 to SQ1_LO/HI,Y
    LDA SndChanFlags,X          ; 891B
    AND #$41                    ; 891E
    ORA SndMuteFlag             ; 8920
    BNE B1FB_8911               ; 8923
    LDA SndChanVolume,X         ; 8925
    JSR WriteChannelVolume      ; 8928
    LDX #$00                    ; 892B
B1FB_892D:
    LDA SndPeriodLoLast,X       ; 892D
    STA SQ1_LO,Y                ; 8930
    JSR ApuWriteDelay           ; 8933
    LDA SndPeriodHiLast,X       ; 8936
    ORA #$08                    ; 8939
    STA SQ1_HI,Y                ; 893B
    JMP ApuWriteDelay           ; 893E
; data region $3F6941-$3F6961 (unused): bank 1FB $8941-$8961: two sound-driver routines nothing calls: $8941 counts $0C82 up to $0C7C and wraps it to 0 (RTS); $8957 calls $88F5 when $0C12 != $0C7B and falls into UpdateSoundChannels; decode cleanly; the same bytes sit in Leap, Fun Moves, Free Throws, Egg Catcher, Bulls-eye, Grow and Mow, Surf's Up and Lawn Gems, never run in any of them
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$F5
    .byte $88
UpdateSoundChannels:
; X = 0-5: UpdateSoundChannel for each channel with a sound ($0C19,X)
    LDX #$00                    ; 8962
    LDY #$00                    ; 8964
B1FB_8966:
    STX SndCurChannel           ; 8966
    STY SndCurRegOffset         ; 8969
    LDA SndChanSound,X          ; 896C
    BEQ B1FB_8974               ; 896F
    JSR UpdateSoundChannel      ; 8971
B1FB_8974:
    INX                         ; 8974
    CPX #$06                    ; 8975
    BEQ B1FB_8980               ; 8977
    LDA B1FB_95C6,X             ; 8979
    TAY                         ; 897C
    JMP B1FB_8966               ; 897D
B1FB_8980:
    RTS                         ; 8980
UpdateSoundChannel:
; count down the note timer $0C13,X and read the next commands, or run the channel's envelope
    JSR SelectSoundStubY        ; 8981
    LDA SndMuteFlag             ; 8984
    BEQ B1FB_8990               ; 8987
    LDA SndChanSound,X          ; 8989
    CMP #$27                    ; 898C
    BNE B1FB_8980               ; 898E
B1FB_8990:
    DEC SndNoteTimer,X          ; 8990
    BNE B1FB_89A7               ; 8993
    LDY #$00                    ; 8995
    LDA SndStreamLo,X           ; 8997
    STA SndStreamPtr            ; 899A
    LDA SndStreamHi,X           ; 899C
    STA SndStreamPtr+1          ; 899F
    LDA SndChanFlags,X          ; 89A1
    JMP RunSoundStream          ; 89A4
B1FB_89A7:
    CPX #$02                    ; 89A7
    BEQ B1FB_8A1C               ; 89A9
    BCS B1FB_8980               ; 89AB
    LDA SndChanFlags,X          ; 89AD
    AND #$41                    ; 89B0
    BNE B1FB_8980               ; 89B2
    LDA SndEchoMode,X           ; 89B4
    BMI B1FB_89DD               ; 89B7
    LDA SndChanTempo,X          ; 89B9
    STA SndPtr                  ; 89BC
    LDA SndEchoMode,X           ; 89BE
    AND #$10                    ; 89C1
    BEQ B1FB_89CA               ; 89C3
    LDA SndPtr                  ; 89C5
    ASL A                       ; 89C7
    STA SndPtr                  ; 89C8
B1FB_89CA:
    LDA SndNoteTimer,X          ; 89CA
B1FB_89CD:
    SEC                         ; 89CD
    SBC SndPtr                  ; 89CE
    BEQ B1FB_8A0C               ; 89D0
    BCS B1FB_89CD               ; 89D2
B1FB_89D4:
    LDA SndChanFlags,X          ; 89D4
    AND #$06                    ; 89D7
    CMP #$06                    ; 89D9
    BEQ B1FB_89EC               ; 89DB
B1FB_89DD:
    LDA SndChanMode,X           ; 89DD
    AND #$10                    ; 89E0
    BEQ B1FB_89EC               ; 89E2
    DEC SndPitchEnvDelay,X      ; 89E4
    BNE B1FB_89EC               ; 89E7
    INC SndPitchEnvDelay,X      ; 89E9
B1FB_89EC:
    DEC SndVolEnvDelay,X        ; 89EC
    BNE B1FB_8A0B               ; 89EF
    INC SndVolEnvDelay,X        ; 89F1
    JSR CheckNoteRelease        ; 89F4
    LDA SndChanFlags,X          ; 89F7
    AND #$06                    ; 89FA
    TAY                         ; 89FC
    LDA B1FB_95CC,Y             ; 89FD
    STA SndPtr                  ; 8A00
    INY                         ; 8A02
    LDA B1FB_95CC,Y             ; 8A03
    STA SndPtr+1                ; 8A06
    JMP (SndPtr)                ; 8A08
B1FB_8A0B:
    RTS                         ; 8A0B
B1FB_8A0C:
    LDA SndNotePeriodLo,X       ; 8A0C
    STA SndPeriod               ; 8A0F
    LDA SndNotePeriodHi,X       ; 8A11
    STA SndPeriod+1             ; 8A14
    JSR RecordPeriodHistory     ; 8A16
    JMP B1FB_89D4               ; 8A19
B1FB_8A1C:
    INC SndTriangleTick         ; 8A1C
    LDA SndTriangleTick         ; 8A1F
    AND #$40                    ; 8A22
    BNE B1FB_8A47               ; 8A24
    LDA SndTriangleTick         ; 8A26
    AND #$0F                    ; 8A29
    BNE B1FB_8A47               ; 8A2B
    LDA SndNoteLevel,X          ; 8A2D
    BEQ B1FB_8A47               ; 8A30
    CMP #$80                    ; 8A32
    BCS B1FB_8A47               ; 8A34
    LDA SndTriLinear            ; 8A36
    SEC                         ; 8A39
    SBC #$40                    ; 8A3A
    BCC B1FB_8A47               ; 8A3C
    STA SndTriLinear            ; 8A3E
    STA TRI_LINEAR              ; 8A41
    JSR ApuWriteDelay           ; 8A44
B1FB_8A47:
    RTS                         ; 8A47
StepVolumeEnvelope:
; envelope $0CA9,X (table $9644) at position $0CAD,X: duration in the high nibble, volume in the low; $FE loops; volume | $0C79,X to the channel's volume register
    LDA SndVolEnvelope,X        ; 8A48
    ASL A                       ; 8A4B
    TAY                         ; 8A4C
    LDA B1FB_9644,Y             ; 8A4D
    STA SndPtr                  ; 8A50
    INY                         ; 8A52
    LDA B1FB_9644,Y             ; 8A53
    STA SndPtr+1                ; 8A56
B1FB_8A58:
    LDA SndVolEnvStep,X         ; 8A58
    TAY                         ; 8A5B
    LDA (SndPtr),Y              ; 8A5C
    CMP #$FB                    ; 8A5E
    BCS B1FB_8ABD               ; 8A60
    CMP #$10                    ; 8A62
    BCC B1FB_8A6D               ; 8A64
    LSR A                       ; 8A66
    LSR A                       ; 8A67
    LSR A                       ; 8A68
    LSR A                       ; 8A69
    STA SndVolEnvDelay,X        ; 8A6A
B1FB_8A6D:
    INC SndVolEnvStep,X         ; 8A6D
    LDA (SndPtr),Y              ; 8A70
    AND #$0F                    ; 8A72
    BEQ SetChannelVolume        ; 8A74
    SEC                         ; 8A76
    SBC SndVolumeDrop,X         ; 8A77
    BCC B1FB_8A80               ; 8A7A
    BEQ B1FB_8A80               ; 8A7C
    BNE SetChannelVolume        ; 8A7E
B1FB_8A80:
    LDA #$01                    ; 8A80
SetChannelVolume:
; stores A in the channel volume $0C6D,X, then WriteChannelVolume
    STA SndChanVolume,X         ; 8A82
WriteChannelVolume:
; volume $0C6D,X less the channel's limit, ORed with the duty, to the channel's volume register
    ORA SndChanVolume,X         ; 8A85
    BEQ B1FB_8A92               ; 8A88
    SEC                         ; 8A8A
    SBC SndVolumeLimit,X        ; 8A8B
    BCC B1FB_8AAF               ; 8A8E
    BEQ B1FB_8AAF               ; 8A90
B1FB_8A92:
    STA SndPtr                  ; 8A92
    LDA SndChanMode,X           ; 8A94
    AND #$20                    ; 8A97
    BNE B1FB_8AB3               ; 8A99
    LDA SndPtr                  ; 8A9B
    ORA SndChanDuty,X           ; 8A9D
B1FB_8AA0:
    JSR GetChannelRegOffset     ; 8AA0
    BCS B1FB_8AAB               ; 8AA3
    STA SQ1_VOL,X               ; 8AA5
    JSR ApuWriteDelay           ; 8AA8
B1FB_8AAB:
    LDX SndCurChannel           ; 8AAB
    RTS                         ; 8AAE
B1FB_8AAF:
    LDA #$01                    ; 8AAF
    BNE B1FB_8A92               ; 8AB1
B1FB_8AB3:
    LDA SndAltDuty,X            ; 8AB3
    AND #$F0                    ; 8AB6
    ORA SndPtr                  ; 8AB8
    JMP B1FB_8AA0               ; 8ABA
B1FB_8ABD:
    CMP #$FE                    ; 8ABD
    BEQ B1FB_8ACF               ; 8ABF
    BCS B1FB_8B42               ; 8AC1
    INC SndVolEnvStep,X         ; 8AC3
    LDA SndVolEnvStep,X         ; 8AC6
    STA SndVolEnvLoopStep,X     ; 8AC9
    JMP B1FB_8A58               ; 8ACC
B1FB_8ACF:
    INY                         ; 8ACF
    INC SndVolEnvLoopCount,X    ; 8AD0
    LDA (SndPtr),Y              ; 8AD3
    CMP SndVolEnvLoopCount,X    ; 8AD5
    BNE B1FB_8AEB               ; 8AD8
    LDA #$00                    ; 8ADA
    STA SndVolEnvLoopCount,X    ; 8ADC
    STA SndVolEnvLoopStep,X     ; 8ADF
    INC SndVolEnvStep,X         ; 8AE2
    INC SndVolEnvStep,X         ; 8AE5
    JMP B1FB_8A58               ; 8AE8
B1FB_8AEB:
    LDA SndVolEnvLoopStep,X     ; 8AEB
    STA SndVolEnvStep,X         ; 8AEE
    JMP B1FB_8A58               ; 8AF1
B1FB_8AF4:
; data region $3F6AF4-$3F6B07 (code): sound driver code, reached from the jump tables at $95CC, $95D4, $95E0, $91F2 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8AF4
    BMI B1FB_8B42               ; 8AF7
    DEC SndChanVolume,X         ; 8AF9
    BMI B1FB_8B04               ; 8AFC
    LDA SndChanVolume,X         ; 8AFE
    JMP SetChannelVolume        ; 8B01
B1FB_8B04:
    INC SndChanVolume,X         ; 8B04
    RTS                         ; 8B07
B1FB_8B08:
    LDA SndChanFlags,X          ; 8B08
    AND #$02                    ; 8B0B
    BNE B1FB_8B59               ; 8B0D
CheckNoteRelease:
; once the note time $0C13,X drops below the release point sets bits 1-2 of $0C25,X and may pick a release volume
    LDA SndChanFlags,X          ; 8B0F
    AND #$06                    ; 8B12
    CMP #$06                    ; 8B14
    BEQ B1FB_8B4C               ; 8B16
    LDA SndNoteTimer,X          ; 8B18
    CMP SndReleaseTime,X        ; 8B1B
    BCS B1FB_8B4C               ; 8B1E
    LDA SndChanFlags,X          ; 8B20
    ORA #$06                    ; 8B23
    STA SndChanFlags,X          ; 8B25
    LDA SndAltDuty,X            ; 8B28
    AND #$0C                    ; 8B2B
    BNE B1FB_8B4D               ; 8B2D
    JMP SelectReleaseVolumeFlags; 8B2F
SelectReleaseVolumeFlags:
; at the release: sets $0C84,X bit 5 if bit 1 of $0CCB,X is set
    LDA SndAltDuty,X            ; 8B32
    AND #$02                    ; 8B35
    BEQ B1FB_8B41               ; 8B37
    LDA SndChanMode,X           ; 8B39
    ORA #$20                    ; 8B3C
    STA SndChanMode,X           ; 8B3E
B1FB_8B41:
    RTS                         ; 8B41
B1FB_8B42:
    LDA SndChanFlags,X          ; 8B42
    ORA #$04                    ; 8B45
    AND #$FD                    ; 8B47
    STA SndChanFlags,X          ; 8B49
B1FB_8B4C:
    RTS                         ; 8B4C
B1FB_8B4D:
    LSR A                       ; 8B4D
    LSR A                       ; 8B4E
    STA SndPtr                  ; 8B4F
    JSR SelectReleaseVolumeFlags; 8B51
    LDA SndPtr                  ; 8B54
    JMP SetChannelVolume        ; 8B56
B1FB_8B59:
    LDA SndEchoMode,X           ; 8B59
    BMI B1FB_8B88               ; 8B5C
    STY SndPtr                  ; 8B5E
    LDA SndEchoMode,X           ; 8B60
    AND #$0F                    ; 8B63
    STA SndScratch              ; 8B65
    LDA SndPeriodHistIndex,X    ; 8B67
    SEC                         ; 8B6A
    SBC #$01                    ; 8B6B
    AND #$03                    ; 8B6D
    SEC                         ; 8B6F
    SBC SndScratch              ; 8B70
    AND #$03                    ; 8B72
    CPX #$01                    ; 8B74
    BNE B1FB_8B7A               ; 8B76
    ORA #$04                    ; 8B78
B1FB_8B7A:
    TAY                         ; 8B7A
    LDA SndPeriodHistLo,Y       ; 8B7B
    STA SndPeriod               ; 8B7E
    LDA SndPeriodHistHi,Y       ; 8B80
    STA SndPeriod+1             ; 8B83
    JSR WritePeriodRegisters    ; 8B85
B1FB_8B88:
    LDA SndAltDuty,X            ; 8B88
    AND #$0C                    ; 8B8B
    BNE B1FB_8B4C               ; 8B8D
    LDA SndVolEnvelope,X        ; 8B8F
    BMI B1FB_8BB9               ; 8B92
    LDA SndVolEnvStep,X         ; 8B94
    BMI B1FB_8BB9               ; 8B97
    DEC SndFadeTimer,X          ; 8B99
    BEQ B1FB_8BA1               ; 8B9C
    JMP StepVolumeEnvelope      ; 8B9E
B1FB_8BA1:
    INC SndVolumeDrop,X         ; 8BA1
    LDA SndVolumeDrop,X         ; 8BA4
    CMP #$10                    ; 8BA7
    BCC B1FB_8BB0               ; 8BA9
    LDA #$0F                    ; 8BAB
    STA SndVolumeDrop,X         ; 8BAD
B1FB_8BB0:
    LDA SndFadeRate,X           ; 8BB0
    STA SndFadeTimer,X          ; 8BB3
    JMP StepVolumeEnvelope      ; 8BB6
B1FB_8BB9:
    DEC SndFadeTimer,X          ; 8BB9
    BNE B1FB_8B4C               ; 8BBC
    LDA SndFadeRate,X           ; 8BBE
    STA SndFadeTimer,X          ; 8BC1
    DEC SndChanVolume,X         ; 8BC4
    BMI B1FB_8BD2               ; 8BC7
    LDA #$01                    ; 8BC9
    CMP SndChanVolume,X         ; 8BCB
    BEQ B1FB_8BD2               ; 8BCE
    BCS B1FB_8BD8               ; 8BD0
B1FB_8BD2:
    LDA SndChanVolume,X         ; 8BD2
    JMP WriteChannelVolume      ; 8BD5
B1FB_8BD8:
    INC SndChanVolume,X         ; 8BD8
    RTS                         ; 8BDB
StepPitchEnvelope:
; pitch-envelope table (index $0CC3,X): step scaled and added to or taken from the base period; $FB-$FF loop/end codes
; data region $3F6BDC-$3F6CA4 (code): bank 1FB $8BDC-$8CA5: reached from the not-taken side of BEQ $8FBF
    LDA SndPitchEnvelope,X      ; 8BDC
    ASL A                       ; 8BDF
    TAY                         ; 8BE0
    LDA B1FB_9644,Y             ; 8BE1
    STA SndPtr                  ; 8BE4
    INY                         ; 8BE6
    LDA B1FB_9644,Y             ; 8BE7
    STA SndPtr+1                ; 8BEA
    LDA SndPitchEnvStep,X       ; 8BEC
    TAY                         ; 8BEF
    LDA (SndPtr),Y              ; 8BF0
    CMP #$FB                    ; 8BF2
    BCS B1FB_8C68               ; 8BF4
    CMP #$10                    ; 8BF6
    BCC B1FB_8C01               ; 8BF8
    LSR A                       ; 8BFA
    LSR A                       ; 8BFB
    LSR A                       ; 8BFC
    LSR A                       ; 8BFD
    STA SndPitchEnvDelay,X      ; 8BFE
B1FB_8C01:
    INC SndPitchEnvStep,X       ; 8C01
    LDA (SndPtr),Y              ; 8C04
    AND #$0F                    ; 8C06
    STA SndPtr                  ; 8C08
    CMP #$08                    ; 8C0A
    BCS B1FB_8C15               ; 8C0C
    JSR ScalePitchStep          ; 8C0E
    JSR AddToBasePeriod         ; 8C11
    RTS                         ; 8C14
B1FB_8C15:
    LDA #$10                    ; 8C15
    SEC                         ; 8C17
    SBC SndPtr                  ; 8C18
    STA SndPtr                  ; 8C1A
    JSR ScalePitchStep          ; 8C1C
    JSR SubtractFromBasePeriod  ; 8C1F
    RTS                         ; 8C22
ScalePitchStep:
; $94 = $94 * the channel's pitch step multiplier by repeated addition
    LDA SndPitchEnvScale,X      ; 8C23
    TAX                         ; 8C26
    LDA SndPtr                  ; 8C27
B1FB_8C29:
    DEX                         ; 8C29
    BEQ B1FB_8C32               ; 8C2A
    CLC                         ; 8C2C
    ADC SndPtr                  ; 8C2D
    JMP B1FB_8C29               ; 8C2F
B1FB_8C32:
    LDX SndCurChannel           ; 8C32
    STA SndPtr                  ; 8C35
    RTS                         ; 8C37
AddToBasePeriod:
; $9E/$9F = the channel's base period + A
    CLC                         ; 8C38
    ADC SndNotePeriodLo,X       ; 8C39
    STA SndPeriod               ; 8C3C
    BCC B1FB_8C48               ; 8C3E
    LDA SndNotePeriodHi,X       ; 8C40
    STA SndPeriod+1             ; 8C43
    INC SndPeriod+1             ; 8C45
    RTS                         ; 8C47
B1FB_8C48:
    LDA SndNotePeriodHi,X       ; 8C48
    STA SndPeriod+1             ; 8C4B
    RTS                         ; 8C4D
SubtractFromBasePeriod:
; $9E/$9F = the channel's base period - $94
    LDA SndNotePeriodLo,X       ; 8C4E
    SEC                         ; 8C51
    SBC SndPtr                  ; 8C52
    BCS B1FB_8C60               ; 8C54
    STA SndPeriod               ; 8C56
    LDA SndNotePeriodHi,X       ; 8C58
    STA SndPeriod+1             ; 8C5B
    DEC SndPeriod+1             ; 8C5D
    RTS                         ; 8C5F
B1FB_8C60:
    STA SndPeriod               ; 8C60
    LDA SndNotePeriodHi,X       ; 8C62
    STA SndPeriod+1             ; 8C65
    RTS                         ; 8C67
B1FB_8C68:
    CMP #$FE                    ; 8C68
    BEQ B1FB_8C7A               ; 8C6A
    BCS B1FB_8C9F               ; 8C6C
    INC SndPitchEnvStep,X       ; 8C6E
    LDA SndPitchEnvStep,X       ; 8C71
    STA SndPitchEnvLoopStep,X   ; 8C74
    JMP StepPitchEnvelope       ; 8C77
B1FB_8C7A:
    INY                         ; 8C7A
    INC SndPitchEnvLoopCount,X  ; 8C7B
    LDA (SndPtr),Y              ; 8C7E
    CMP SndPitchEnvLoopCount,X  ; 8C80
    BNE B1FB_8C96               ; 8C83
    LDA #$00                    ; 8C85
    STA SndPitchEnvLoopCount,X  ; 8C87
    STA SndPitchEnvLoopStep,X   ; 8C8A
    INC SndPitchEnvStep,X       ; 8C8D
    INC SndPitchEnvStep,X       ; 8C90
    JMP StepPitchEnvelope       ; 8C93
B1FB_8C96:
    LDA SndPitchEnvLoopStep,X   ; 8C96
    STA SndPitchEnvStep,X       ; 8C99
    JMP StepPitchEnvelope       ; 8C9C
B1FB_8C9F:
    LDA #$FF                    ; 8C9F
    STA SndPitchEnvDelay,X      ; 8CA1
    RTS                         ; 8CA4
RunSoundStream:
; A = channel flags: bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0
    LSR A                       ; 8CA5
    BCC ParseCommandsFormat0    ; 8CA6
    JMP ParseCommandsFormat1    ; 8CA8
ParseCommandsFormat0:
; channel data with flags bit 0 clear: $C0-$FF commands through a pointer table, other bytes are notes (StartNote)
    LDA SndCurChannel           ; 8CAB
    CMP #$03                    ; 8CAE
    BEQ B1FB_8CD8               ; 8CB0
    LDA (SndStreamPtr),Y        ; 8CB2
    AND #$F0                    ; 8CB4
    CMP #$C0                    ; 8CB6
    BCS B1FB_8CBD               ; 8CB8
    JMP StartNote               ; 8CBA
B1FB_8CBD:
    AND #$30                    ; 8CBD
    LSR A                       ; 8CBF
    LSR A                       ; 8CC0
    LSR A                       ; 8CC1
    TAX                         ; 8CC2
    LDA B1FB_95E0,X             ; 8CC3
    STA SndPtr                  ; 8CC6
    INX                         ; 8CC8
    LDA B1FB_95E0,X             ; 8CC9
    STA SndPtr+1                ; 8CCC
    LDX SndCurChannel           ; 8CCE
    LDA (SndStreamPtr),Y        ; 8CD1
    AND #$0F                    ; 8CD3
    JMP (SndPtr)                ; 8CD5
B1FB_8CD8:
    LDA (SndStreamPtr),Y        ; 8CD8
    AND #$F0                    ; 8CDA
    CMP #$F0                    ; 8CDC
    BNE B1FB_8CEE               ; 8CDE
    LDA (SndStreamPtr),Y        ; 8CE0
    AND #$0F                    ; 8CE2
    CMP #$0B                    ; 8CE4
    BCS B1FB_8CEB               ; 8CE6
    JMP SetNoteLengthFromCommand; 8CE8
B1FB_8CEB:
    JMP RunStreamControl        ; 8CEB
B1FB_8CEE:
    CMP #$E0                    ; 8CEE
    BEQ B1FB_8D34               ; 8CF0
    CMP #$D0                    ; 8CF2
    BEQ B1FB_8CF9               ; 8CF4
    JMP SetNoteLengthFromCommand; 8CF6
B1FB_8CF9:
    LDA (SndStreamPtr),Y        ; 8CF9
    AND #$0F                    ; 8CFB
    STA SndChanTempo,X          ; 8CFD
    LDA SndChanFlags,X          ; 8D00
    AND #$7F                    ; 8D03
    STA SndChanFlags,X          ; 8D05
    INY                         ; 8D08
    JMP B1FB_8CD8               ; 8D09
PlayDrumNote:
; noise-channel note (channel 3, from SetNoteLength through a JMP): high nibble of the stream byte: $F writes $0F to SND_CHN, $C does nothing; otherwise a drum sound from a 16-entry table (or, with channel 3 flag bit 7 set, the DMC kit entry nibble + kit offset), $37 and up through PlayDmcSample
    LDA (SndStreamPtr),Y        ; 8D0C
    LSR A                       ; 8D0E
; data region $3F6D0F-$3F6D2C (code): sound driver: rest of the noise-channel note handler after LDA ($92),Y / LSR at $8D0C: rest ($0F: $4015), $0C, volume check, LDA $95BA,X / LDX $0C6A / CMP #$37 / BCS, then JMP $94F9 (PlayDrumSound)
    LSR A                       ; 8D0F
    LSR A                       ; 8D10
    LSR A                       ; 8D11
    CMP #$0F                    ; 8D12
    BNE B1FB_8D1C               ; 8D14
    LDA #$0F                    ; 8D16
    STA SND_CHN                 ; 8D18
    RTS                         ; 8D1B
B1FB_8D1C:
    CMP #$0C                    ; 8D1C
    BNE B1FB_8D21               ; 8D1E
    RTS                         ; 8D20
B1FB_8D21:
    TAX                         ; 8D21
    LDA SndChanFlags+3          ; 8D22
    BMI B1FB_8D5F               ; 8D25
    LDA B1FB_95BA,X             ; 8D27
    LDX SndCurChannel           ; 8D2A
; data region $3F6D2D-$3F6D33 (code): bank 1FB $8D2D-$8D34: reached from the fall-through of LDX $8D2A
    CMP #$37                    ; 8D2D
    BCS PlayDmcSample           ; 8D2F
    JMP PlayDrumSound           ; 8D31
B1FB_8D34:
    LDA SndChanFlags,X          ; 8D34
    ORA #$80                    ; 8D37
    STA SndChanFlags,X          ; 8D39
    LDA (SndStreamPtr),Y        ; 8D3C
    AND #$0F                    ; 8D3E
    CMP #$04                    ; 8D40
    BNE B1FB_8D4D               ; 8D42
    LDA #$03                    ; 8D44
    STA SndDrumKitOffset        ; 8D46
B1FB_8D49:
    INY                         ; 8D49
    JMP B1FB_8CD8               ; 8D4A
B1FB_8D4D:
    CMP #$03                    ; 8D4D
    BNE B1FB_8D56               ; 8D4F
    LDA #$0F                    ; 8D51
    STA SndDrumKitOffset        ; 8D53
B1FB_8D56:
    BNE B1FB_8D49               ; 8D56
    LDA #$1B                    ; 8D58
    STA SndDrumKitOffset        ; 8D5A
    BNE B1FB_8D49               ; 8D5D
B1FB_8D5F:
    TXA                         ; 8D5F
    CLC                         ; 8D60
    ADC SndDrumKitOffset        ; 8D61
    BNE B1FB_8D6F               ; 8D64
PlayDmcSample:
; A = sound $37 and up (from StartSound or PlayDrumNote): sound number = A - $35; DMC_FREQ/RAW/START/LEN from the 4-byte entry of that number, SND_CHN $0F then $1F (DMC restarted), X = 3
    SEC                         ; 8D66
    SBC #$35                    ; 8D67
    STA SndCurSound             ; 8D69
    LDA SndCurSound             ; 8D6C
B1FB_8D6F:
    ASL A                       ; 8D6F
    ASL A                       ; 8D70
    TAX                         ; 8D71
    LDA #$0F                    ; 8D72
    STA SND_CHN                 ; 8D74
    LDA B1FB_980E,X             ; 8D77
    STA DMC_FREQ                ; 8D7A
    LDA B1FB_980F,X             ; 8D7D
    STA DMC_RAW                 ; 8D80
    LDA B1FB_9810,X             ; 8D83
    STA DMC_START               ; 8D86
    LDA B1FB_9811,X             ; 8D89
    STA DMC_LEN                 ; 8D8C
    LDA #$1F                    ; 8D8F
    STA SND_CHN                 ; 8D91
    LDX #$03                    ; 8D94
    RTS                         ; 8D96
ParseCommandsFormat1:
; channel data with flags bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8D97
    CMP #$E6                    ; 8D99
    BCS B1FB_8DA0               ; 8D9B
    JMP B1FB_8DB5               ; 8D9D
B1FB_8DA0:
    CMP #$F0                    ; 8DA0
    BCC B1FB_8DB1               ; 8DA2
    AND #$0F                    ; 8DA4
    CMP #$0B                    ; 8DA6
    BCC B1FB_8DAD               ; 8DA8
    JMP RunStreamControl        ; 8DAA
B1FB_8DAD:
    LDA (SndStreamPtr),Y        ; 8DAD
    BNE B1FB_8DB5               ; 8DAF
B1FB_8DB1:
    CPX #$05                    ; 8DB1
    BEQ B1FB_8DB5               ; 8DB3
B1FB_8DB5:
    AND #$F0                    ; 8DB5
    CMP #$00                    ; 8DB7
    BNE B1FB_8E2E               ; 8DB9
    LDA (SndStreamPtr),Y        ; 8DBB
    AND #$0F                    ; 8DBD
    BNE B1FB_8DC4               ; 8DBF
    JMP B1FB_8E2E               ; 8DC1
B1FB_8DC4:
    STA SndChanTempo,X          ; 8DC4
    LDA SndChanFlags,X          ; 8DC7
    AND #$F9                    ; 8DCA
    STA SndChanFlags,X          ; 8DCC
    INY                         ; 8DCF
    LDA (SndStreamPtr),Y        ; 8DD0
    CPX #$02                    ; 8DD2
    BEQ B1FB_8E1C               ; 8DD4
    CPX #$05                    ; 8DD6
    BNE B1FB_8DE2               ; 8DD8
    LDA #$30                    ; 8DDA
    STA SndChanDuty,X           ; 8DDC
    JMP B1FB_8E26               ; 8DDF
B1FB_8DE2:
    STA SndChanDuty,X           ; 8DE2
    INY                         ; 8DE5
    LDA (SndStreamPtr),Y        ; 8DE6
    CMP #$88                    ; 8DE8
    BEQ B1FB_8E0F               ; 8DEA
    LDA SndChanFlags,X          ; 8DEC
    ORA #$80                    ; 8DEF
    STA SndChanFlags,X          ; 8DF1
    LDA (SndStreamPtr),Y        ; 8DF4
B1FB_8DF6:
    CPX #$04                    ; 8DF6
    BNE B1FB_8DFD               ; 8DF8
    STA SndSweepCh4             ; 8DFA
B1FB_8DFD:
    JSR GetChannelRegOffset     ; 8DFD
    BCS B1FB_8E08               ; 8E00
    STA SQ1_SWEEP,X             ; 8E02
    JSR ApuWriteDelay           ; 8E05
B1FB_8E08:
    LDX SndCurChannel           ; 8E08
    INY                         ; 8E0B
B1FB_8E0C:
    JMP ParseCommandsFormat1    ; 8E0C
B1FB_8E0F:
    LDA SndChanFlags,X          ; 8E0F
    AND #$7F                    ; 8E12
    STA SndChanFlags,X          ; 8E14
    LDA #$7F                    ; 8E17
    JMP B1FB_8DF6               ; 8E19
B1FB_8E1C:
    STA TRI_LINEAR              ; 8E1C
    JSR ApuWriteDelay           ; 8E1F
    INY                         ; 8E22
    JMP ParseCommandsFormat1    ; 8E23
B1FB_8E26:
; data region $3F6E26-$3F6E2D (code): bank 1FB $8E26-$8E2E: reached from the not-taken side of BNE $8DD8
    CMP #$00                    ; 8E26
    BNE B1FB_8E0C               ; 8E28
    INY                         ; 8E2A
    JMP ParseCommandsFormat1    ; 8E2B
B1FB_8E2E:
    CPX #$05                    ; 8E2E
    BNE B1FB_8E39               ; 8E30
    LDA (SndStreamPtr),Y        ; 8E32
    CMP #$10                    ; 8E34
    BNE B1FB_8E39               ; 8E36
    INY                         ; 8E38
B1FB_8E39:
    LDA SndChanTempo,X          ; 8E39
    STA SndNoteTimer,X          ; 8E3C
    LDA (SndStreamPtr),Y        ; 8E3F
    CPX #$02                    ; 8E41
    BEQ B1FB_8E68               ; 8E43
    LSR A                       ; 8E45
    LSR A                       ; 8E46
    LSR A                       ; 8E47
    LSR A                       ; 8E48
    STA SndNoteLevel,X          ; 8E49
    CPX #$05                    ; 8E4C
    BEQ B1FB_8E5A               ; 8E4E
    LDA SndChanDuty,X           ; 8E50
    AND #$10                    ; 8E53
    BEQ B1FB_8E84               ; 8E55
    LDA SndNoteLevel,X          ; 8E57
B1FB_8E5A:
    ORA SndChanDuty,X           ; 8E5A
B1FB_8E5D:
    JSR GetChannelRegOffset     ; 8E5D
    BCS B1FB_8E68               ; 8E60
    STA SQ1_VOL,X               ; 8E62
    JSR ApuWriteDelay           ; 8E65
B1FB_8E68:
    LDX SndCurChannel           ; 8E68
    LDA (SndStreamPtr),Y        ; 8E6B
    AND #$0F                    ; 8E6D
    CPX #$05                    ; 8E6F
    BEQ B1FB_8E7C               ; 8E71
    STA SndPeriod+1             ; 8E73
    LDA (SndStreamPtr),Y        ; 8E75
    BEQ B1FB_8E7C               ; 8E77
    INY                         ; 8E79
    LDA (SndStreamPtr),Y        ; 8E7A
B1FB_8E7C:
    STA SndPeriod               ; 8E7C
    JSR WriteChannelPeriod      ; 8E7E
    JMP SetTrackPointerAfterY   ; 8E81
B1FB_8E84:
    LDA SndChanDuty,X           ; 8E84
    JMP B1FB_8E5D               ; 8E87
B1FB_8E8A:
    LDA (SndStreamPtr),Y        ; 8E8A
    AND #$0F                    ; 8E8C
    TAX                         ; 8E8E
    INX                         ; 8E8F
    LDA #$00                    ; 8E90
    STA SndTriangleTick         ; 8E92
    LDA SndNoteLevel+2          ; 8E95
    STA SndPtr                  ; 8E98
    BEQ B1FB_8EB3               ; 8E9A
    CMP #$80                    ; 8E9C
    BCS B1FB_8ECA               ; 8E9E
    INC SndPtr                  ; 8EA0
    LDA SndPtr                  ; 8EA2
B1FB_8EA4:
    DEX                         ; 8EA4
    BEQ B1FB_8EAF               ; 8EA5
    CLC                         ; 8EA7
    ADC SndPtr                  ; 8EA8
    BCS B1FB_8EB3               ; 8EAA
    JMP B1FB_8EA4               ; 8EAC
B1FB_8EAF:
    CMP #$80                    ; 8EAF
    BCC B1FB_8EB5               ; 8EB1
B1FB_8EB3:
    LDA #$90                    ; 8EB3
B1FB_8EB5:
    STA TRI_LINEAR              ; 8EB5
    JSR ApuWriteDelay           ; 8EB8
    STA SndTriLinear            ; 8EBB
    LDX SndCurChannel           ; 8EBE
    LDA SndChanMode,X           ; 8EC1
    BPL B1FB_8EC7               ; 8EC4
    RTS                         ; 8EC6
B1FB_8EC7:
    JMP B1FB_8F68               ; 8EC7
B1FB_8ECA:
    SEC                         ; 8ECA
    SBC #$80                    ; 8ECB
    JMP B1FB_8EB5               ; 8ECD
B1FB_8ED0:
    LDA #$01                    ; 8ED0
    STA SndVolEnvDelay,X        ; 8ED2
    LDA SndNoteLevel,X          ; 8ED5
    JSR SetChannelVolume        ; 8ED8
    LDA SndVolEnvelope,X        ; 8EDB
    AND #$0F                    ; 8EDE
    STA SndVolEnvStep,X         ; 8EE0
    LDA SndChanFlags,X          ; 8EE3
    AND #$BB                    ; 8EE6
    ORA #$02                    ; 8EE8
    STA SndChanFlags,X          ; 8EEA
    LDA SndChanMode,X           ; 8EED
    AND #$DF                    ; 8EF0
    STA SndChanMode,X           ; 8EF2
    JMP B1FB_8F68               ; 8EF5
SelectNoteVolumeFlags:
; at a note start: $0C84,X bit 5 = bit 0 of $0CCB,X
    LDA SndChanMode,X           ; 8EF8
    AND #$DF                    ; 8EFB
    STA SndChanMode,X           ; 8EFD
    LDA SndAltDuty,X            ; 8F00
    LSR A                       ; 8F03
    BCC B1FB_8F0E               ; 8F04
    LDA SndChanMode,X           ; 8F06
    ORA #$20                    ; 8F09
    STA SndChanMode,X           ; 8F0B
B1FB_8F0E:
    RTS                         ; 8F0E
B1FB_8F0F:
    AND #$7F                    ; 8F0F
    STA SndScratch              ; 8F11
    TXA                         ; 8F13
    SEC                         ; 8F14
    SBC SndScratch              ; 8F15
    BCS B1FB_8F81               ; 8F17
    SEC                         ; 8F19
    SBC #$E8                    ; 8F1A
    TAX                         ; 8F1C
    LDA B1FB_95E8,X             ; 8F1D
    STA SndPeriod               ; 8F20
    INX                         ; 8F22
    LDA B1FB_95E8,X             ; 8F23
    STA SndPeriod+1             ; 8F26
    JMP B1FB_8F8D               ; 8F28
StartNote:
; note command: SetNoteLengthFromCommand, envelopes reset, then the period; channel 2 goes to the triangle path
    JSR SetNoteLengthFromCommand; 8F2B
    CPX #$02                    ; 8F2E
    BNE B1FB_8F35               ; 8F30
    JMP B1FB_8E8A               ; 8F32
B1FB_8F35:
    JSR SelectNoteVolumeFlags   ; 8F35
    LDA SndVolEnvelope,X        ; 8F38
    BMI B1FB_8ED0               ; 8F3B
    LDA #$00                    ; 8F3D
    STA SndVolumeDrop,X         ; 8F3F
    STA SndVolEnvStep,X         ; 8F42
    STA SndVolEnvLoopStep,X     ; 8F45
    STA SndVolEnvLoopCount,X    ; 8F48
    STA SndVolEnvDelay,X        ; 8F4B
    INC SndVolEnvDelay,X        ; 8F4E
    STY SndScratch              ; 8F51
    JSR StepVolumeEnvelope      ; 8F53
    LDY SndScratch              ; 8F56
    LDA SndChanFlags,X          ; 8F58
    AND #$B9                    ; 8F5B
    STA SndChanFlags,X          ; 8F5D
    LDA SndChanMode,X           ; 8F60
    AND #$DF                    ; 8F63
    STA SndChanMode,X           ; 8F65
B1FB_8F68:
    LDA (SndStreamPtr),Y        ; 8F68
    AND #$F0                    ; 8F6A
    LSR A                       ; 8F6C
    LSR A                       ; 8F6D
    LSR A                       ; 8F6E
    TAX                         ; 8F6F
    TYA                         ; 8F70
    PHA                         ; 8F71
    LDY SndCurChannel           ; 8F72
    LDA SndTranspose,Y          ; 8F75
    BEQ B1FB_8F82               ; 8F78
    BMI B1FB_8F0F               ; 8F7A
    TXA                         ; 8F7C
    CLC                         ; 8F7D
    ADC SndTranspose,Y          ; 8F7E
B1FB_8F81:
    TAX                         ; 8F81
B1FB_8F82:
    LDA B1FB_9600,X             ; 8F82
    STA SndPeriod               ; 8F85
    INX                         ; 8F87
    LDA B1FB_9600,X             ; 8F88
    STA SndPeriod+1             ; 8F8B
B1FB_8F8D:
    PLA                         ; 8F8D
    TAY                         ; 8F8E
    LDX SndCurChannel           ; 8F8F
    LDA SndOctave,X             ; 8F92
    TAX                         ; 8F95
B1FB_8F96:
    CPX #$05                    ; 8F96
    BEQ B1FB_8FA1               ; 8F98
    LSR SndPeriod+1             ; 8F9A
    ROR SndPeriod               ; 8F9C
    INX                         ; 8F9E
    BNE B1FB_8F96               ; 8F9F
B1FB_8FA1:
    LDX SndCurChannel           ; 8FA1
    LDA SndPeriod               ; 8FA4
    STA SndNotePeriodLo,X       ; 8FA6
    LDA SndPeriod+1             ; 8FA9
    STA SndNotePeriodHi,X       ; 8FAB
    CPX #$02                    ; 8FAE
    BEQ B1FB_8FCD               ; 8FB0
    LDA SndEchoMode,X           ; 8FB2
    BMI B1FB_8FBA               ; 8FB5
    JSR RecordPeriodHistory     ; 8FB7
B1FB_8FBA:
    LDA SndChanMode,X           ; 8FBA
    AND #$10                    ; 8FBD
    BEQ B1FB_8FCD               ; 8FBF
    LDA SndPitchEnvDelaySet,X   ; 8FC1
    BNE B1FB_8FCD               ; 8FC4
    TYA                         ; 8FC6
    PHA                         ; 8FC7
    JSR StepPitchEnvelope       ; 8FC8
    PLA                         ; 8FCB
    TAY                         ; 8FCC
B1FB_8FCD:
    JSR WriteChannelPeriod      ; 8FCD
    JMP SetTrackPointerAfterY   ; 8FD0
WriteChannelPeriod:
; ApplyPeriodOffset, then the period $9F (with length bit $08, only on a change) and $9E to the channel's SQ1_HI/LO
    CPX #$05                    ; 8FD3
    BEQ WritePeriodRegisters    ; 8FD5
    JSR ApplyPeriodOffset       ; 8FD7
    CPX #$02                    ; 8FDA
    BEQ WritePeriodRegisters    ; 8FDC
    LDA SndChanMode,X           ; 8FDE
    AND #$10                    ; 8FE1
    BEQ B1FB_8FED               ; 8FE3
    LDA SndPitchEnvDelay,X      ; 8FE5
    CMP #$FF                    ; 8FE8
    BNE B1FB_8FED               ; 8FEA
    RTS                         ; 8FEC
B1FB_8FED:
    LDA SndPeriod+1             ; 8FED
    CMP SndPeriodHiLast,X       ; 8FEF
    BNE B1FB_9006               ; 8FF2
    LDA SndChanFlags,X          ; 8FF4
    AND #$81                    ; 8FF7
    CMP #$81                    ; 8FF9
    BEQ WritePeriodRegisters    ; 8FFB
    LDA SndChanDuty,X           ; 8FFD
    AND #$10                    ; 9000
    BNE B1FB_9016               ; 9002
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $9F (| $08) to SQ1_HI ($0C67,X kept) and $9E to SQ1_LO
    LDA SndPeriod+1             ; 9004
B1FB_9006:
    STA SndPeriodHiLast,X       ; 9006
    ORA #$08                    ; 9009
    JSR GetChannelRegOffset     ; 900B
    BCS B1FB_9016               ; 900E
    STA SQ1_HI,X                ; 9010
    JSR ApuWriteDelay           ; 9013
B1FB_9016:
    LDA SndPeriod               ; 9016
    LDX SndCurChannel           ; 9018
    CPX #$02                    ; 901B
    BCS B1FB_9022               ; 901D
    STA SndPeriodLoLast,X       ; 901F
B1FB_9022:
    JSR GetChannelRegOffset     ; 9022
    BCS B1FB_902D               ; 9025
    STA SQ1_LO,X                ; 9027
    JSR ApuWriteDelay           ; 902A
B1FB_902D:
    LDX SndCurChannel           ; 902D
    RTS                         ; 9030
RecordPeriodHistory:
; stores the period $9E/$9F in the channel's 4-entry history ring, index + 1 mod 4
    STY SndPtr                  ; 9031
    LDA SndPeriodHistIndex,X    ; 9033
    CPX #$01                    ; 9036
    BNE B1FB_903C               ; 9038
    ORA #$04                    ; 903A
B1FB_903C:
    TAY                         ; 903C
    LDA SndPeriod+1             ; 903D
    STA SndPeriodHistHi,Y       ; 903F
    LDA SndPeriod               ; 9042
    STA SndPeriodHistLo,Y       ; 9044
    LDA SndEchoMode,X           ; 9047
    AND #$40                    ; 904A
    BEQ B1FB_9069               ; 904C
    LDA SndEchoMode,X           ; 904E
    AND #$BF                    ; 9051
    STA SndEchoMode,X           ; 9053
    LDA #$03                    ; 9056
    STA SndScratch              ; 9058
B1FB_905A:
    INY                         ; 905A
    LDA SndPeriod+1             ; 905B
    STA SndPeriodHistHi,Y       ; 905D
    LDA SndPeriod               ; 9060
    STA SndPeriodHistLo,Y       ; 9062
    DEC SndScratch              ; 9065
    BNE B1FB_905A               ; 9067
B1FB_9069:
    LDY SndPtr                  ; 9069
    INC SndPeriodHistIndex,X    ; 906B
    LDA SndPeriodHistIndex,X    ; 906E
    AND #$03                    ; 9071
    STA SndPeriodHistIndex,X    ; 9073
    RTS                         ; 9076
ApplyPeriodOffset:
; period $9E/$9F plus or minus the channel's offset $0C98,X
    LDA SndPeriodOffset,X       ; 9077
    STA SndPtr                  ; 907A
    BEQ B1FB_908F               ; 907C
    BPL B1FB_9090               ; 907E
    AND #$7F                    ; 9080
    STA SndPtr                  ; 9082
    LDA SndPeriod               ; 9084
    CLC                         ; 9086
    ADC SndPtr                  ; 9087
    STA SndPeriod               ; 9089
    BCC B1FB_908F               ; 908B
    INC SndPeriod+1             ; 908D
B1FB_908F:
    RTS                         ; 908F
B1FB_9090:
    LDA SndPeriod               ; 9090
    SEC                         ; 9092
    SBC SndPtr                  ; 9093
    STA SndPeriod               ; 9095
    BCS B1FB_909B               ; 9097
    DEC SndPeriod+1             ; 9099
B1FB_909B:
    RTS                         ; 909B
B1FB_909C:
    JSR SetTrackPointerAfterY   ; 909C
    DEY                         ; 909F
    JMP PlayDrumNote            ; 90A0
SetNoteLengthFromCommand:
; low nibble of the command byte at ($92),Y, then SetNoteLength
    LDA (SndStreamPtr),Y        ; 90A3
    AND #$0F                    ; 90A5
SetNoteLength:
; note length $0C13,X = A times the channel tempo $0C1F,X (entry after SetNoteLengthFromCommand reads the nibble)
    STA SndPtr                  ; 90A7
    BEQ B1FB_90B8               ; 90A9
    LDA SndChanTempo,X          ; 90AB
B1FB_90AE:
    CLC                         ; 90AE
    ADC SndChanTempo,X          ; 90AF
    DEC SndPtr                  ; 90B2
    BNE B1FB_90AE               ; 90B4
    BEQ B1FB_90BB               ; 90B6
B1FB_90B8:
    LDA SndChanTempo,X          ; 90B8
B1FB_90BB:
    STA SndNoteTimer,X          ; 90BB
    CPX #$02                    ; 90BE
    BCS B1FB_90DD               ; 90C0
    LDA SndChanMode,X           ; 90C2
    AND #$10                    ; 90C5
    BEQ B1FB_90DD               ; 90C7
    LDA SndPitchEnvDelaySet,X   ; 90C9
    STA SndPitchEnvDelay,X      ; 90CC
    INC SndPitchEnvDelay,X      ; 90CF
    LDA #$00                    ; 90D2
    STA SndPitchEnvStep,X       ; 90D4
    STA SndPitchEnvLoopCount,X  ; 90D7
    STA SndPitchEnvLoopStep,X   ; 90DA
B1FB_90DD:
    CPX #$02                    ; 90DD
    BEQ B1FB_90F3               ; 90DF
    CPX #$03                    ; 90E1
    BEQ B1FB_909C               ; 90E3
    LDA SndReleaseFraction,X    ; 90E5
    JSR ScaleNoteLength         ; 90E8
    STA SndReleaseTime,X        ; 90EB
    LDA #$01                    ; 90EE
    STA SndFadeTimer,X          ; 90F0
B1FB_90F3:
    RTS                         ; 90F3
ScaleNoteLength:
; A & $0F times the note length $0C13,X, divided by 16
    AND #$0F                    ; 90F4
    STA SndPtr                  ; 90F6
    LDA #$00                    ; 90F8
    STA SndScratch              ; 90FA
    STA SndScratch+1            ; 90FC
B1FB_90FE:
    DEC SndPtr                  ; 90FE
    BMI B1FB_9110               ; 9100
    CLC                         ; 9102
    LDA SndNoteTimer,X          ; 9103
    ADC SndScratch              ; 9106
    STA SndScratch              ; 9108
    BCC B1FB_90FE               ; 910A
    INC SndScratch+1            ; 910C
    BNE B1FB_90FE               ; 910E
B1FB_9110:
    ASL A                       ; 9110
    ROL SndScratch+1            ; 9111
    ASL A                       ; 9113
    ROL SndScratch+1            ; 9114
    ASL A                       ; 9116
    ROL SndScratch+1            ; 9117
    ASL A                       ; 9119
    ROL SndScratch+1            ; 911A
    LDA SndScratch+1            ; 911C
    RTS                         ; 911E
GetChannelRegOffset:
; X = channel -> APU register offset from the table at $95C6 (0,4,8,C,0,C); carry clear
    PHA                         ; 911F
    CPX #$00                    ; 9120
    BEQ B1FB_912B               ; 9122
B1FB_9124:
    CLC                         ; 9124
B1FB_9125:
    LDA B1FB_95C6,X             ; 9125
    TAX                         ; 9128
    PLA                         ; 9129
    RTS                         ; 912A
B1FB_912B:
    LDA SndChanSound+4          ; 912B
    BEQ B1FB_9124               ; 912E
    SEC                         ; 9130
; data region $3F7131-$3F7132 (code): bank 1FB $9131-$9133: reached from the not-taken side of BEQ $912E
    BNE B1FB_9125               ; 9131
B1FB_9133:
    JSR SetNoteLength           ; 9133
    LDA #$00                    ; 9136
    CPX #$02                    ; 9138
    BNE B1FB_9142               ; 913A
    JSR SilenceTriangle         ; 913C
    JMP B1FB_914F               ; 913F
B1FB_9142:
    LDA #$30                    ; 9142
    JSR GetChannelRegOffset     ; 9144
    BCS B1FB_914F               ; 9147
    STA SQ1_VOL,X               ; 9149
    JSR ApuWriteDelay           ; 914C
B1FB_914F:
    LDX SndCurChannel           ; 914F
    LDA SndChanFlags,X          ; 9152
    ORA #$40                    ; 9155
    STA SndChanFlags,X          ; 9157
    JMP SetTrackPointerAfterY   ; 915A
B1FB_915D:
    STA SndChanTempo,X          ; 915D
    INY                         ; 9160
    LDA (SndStreamPtr),Y        ; 9161
    CPX #$02                    ; 9163
    BEQ B1FB_91BC               ; 9165
    AND #$F0                    ; 9167
    STA SndChanDuty,X           ; 9169
    LDA (SndStreamPtr),Y        ; 916C
    AND #$0F                    ; 916E
    STA SndNoteLevel,X          ; 9170
    INY                         ; 9173
    LDA (SndStreamPtr),Y        ; 9174
    AND #$40                    ; 9176
    BNE B1FB_917F               ; 9178
    LDA (SndStreamPtr),Y        ; 917A
    JMP B1FB_918B               ; 917C
B1FB_917F:
    LDA SndChanMode,X           ; 917F
    ORA #$80                    ; 9182
    STA SndChanMode,X           ; 9184
    LDA (SndStreamPtr),Y        ; 9187
    AND #$BF                    ; 9189
B1FB_918B:
    STA SndVolEnvelope,X        ; 918B
    BPL B1FB_9194               ; 918E
    LDA #$00                    ; 9190
    BEQ B1FB_9197               ; 9192
B1FB_9194:
    LDA SndNoteLevel,X          ; 9194
B1FB_9197:
    STA SndVolumeLimit,X        ; 9197
    INY                         ; 919A
B1FB_919B:
    LDA (SndStreamPtr),Y        ; 919B
    AND #$0F                    ; 919D
    STA SndReleaseFraction,X    ; 919F
    LDA (SndStreamPtr),Y        ; 91A2
    LSR A                       ; 91A4
    LSR A                       ; 91A5
    LSR A                       ; 91A6
    LSR A                       ; 91A7
    STA SndFadeRate,X           ; 91A8
    LDA SndFadeRate,X           ; 91AB
    BNE B1FB_91B5               ; 91AE
    LDA #$01                    ; 91B0
    STA SndFadeRate,X           ; 91B2
B1FB_91B5:
    STA SndFadeTimer,X          ; 91B5
    INY                         ; 91B8
    JMP ParseCommandsFormat0    ; 91B9
B1FB_91BC:
    STA SndNoteLevel+2          ; 91BC
    INY                         ; 91BF
    JMP ParseCommandsFormat0    ; 91C0
B1FB_91C3:
    STA SndPtr                  ; 91C3
    LDA SndChanMode,X           ; 91C5
    AND #$7F                    ; 91C8
    STA SndChanMode,X           ; 91CA
    LDA SndPtr                  ; 91CD
    CMP #$06                    ; 91CF
    BCS B1FB_91DA               ; 91D1
    STA SndOctave,X             ; 91D3
    INY                         ; 91D6
    JMP ParseCommandsFormat0    ; 91D7
B1FB_91DA:
    AND #$0F                    ; 91DA
    SEC                         ; 91DC
    SBC #$06                    ; 91DD
    ASL A                       ; 91DF
    TAX                         ; 91E0
    LDA B1FB_91F2,X             ; 91E1
    STA SndPtr                  ; 91E4
    INX                         ; 91E6
    LDA B1FB_91F2,X             ; 91E7
    STA SndPtr+1                ; 91EA
    LDX SndCurChannel           ; 91EC
    JMP (SndPtr)                ; 91EF
B1FB_91F2:
; data region $3F71F2-$3F7205 (table): bank 1FB: sound driver command handler table at $91F2: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $91DA subtracts 6 and doubles), 10 words, JMP ($00F2)
    .addr B1FB_9206             ; 91F2
    .addr B1FB_921D             ; 91F4
    .addr B1FB_922F             ; 91F6
    .addr B1FB_9233             ; 91F8
    .addr B1FB_9265             ; 91FA
    .addr B1FB_9278             ; 91FC
    .byte $C8,$92,$F8,$92,$05,$93,$F8,$92
B1FB_9206:
; data region $3F7206-$3F7264 (code): bank 1FB $9206-$9265: entries 0, 1, 2, 3 of sound driver command handler table at $91F2: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $91DA subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 9206
    LDA (SndStreamPtr),Y        ; 9207
    STA SndChanTempo,X          ; 9209
    LDA SndChanMode,X           ; 920C
    BPL B1FB_9219               ; 920F
    LDA SndChanTempo,X          ; 9211
    AND #$0F                    ; 9214
    STA SndChanTempo,X          ; 9216
B1FB_9219:
    INY                         ; 9219
    JMP ParseCommandsFormat0    ; 921A
B1FB_921D:
    INY                         ; 921D
    LDA (SndStreamPtr),Y        ; 921E
    STA SndVolEnvelope,X        ; 9220
    LDA SndChanMode,X           ; 9223
    AND #$7F                    ; 9226
    STA SndChanMode,X           ; 9228
    INY                         ; 922B
    JMP ParseCommandsFormat0    ; 922C
B1FB_922F:
    INY                         ; 922F
    JMP B1FB_919B               ; 9230
B1FB_9233:
    INY                         ; 9233
    LDA (SndStreamPtr),Y        ; 9234
    BEQ B1FB_924D               ; 9236
    AND #$0F                    ; 9238
    BEQ B1FB_925D               ; 923A
    LDA (SndStreamPtr),Y        ; 923C
    STA SndAltDuty,X            ; 923E
    LDA SndChanMode,X           ; 9241
    ORA #$20                    ; 9244
    STA SndChanMode,X           ; 9246
B1FB_9249:
    INY                         ; 9249
    JMP ParseCommandsFormat0    ; 924A
B1FB_924D:
    LDA SndChanMode,X           ; 924D
    AND #$DF                    ; 9250
    STA SndChanMode,X           ; 9252
    LDA #$00                    ; 9255
    STA SndAltDuty,X            ; 9257
    JMP B1FB_9249               ; 925A
B1FB_925D:
    LDA (SndStreamPtr),Y        ; 925D
    STA SndChanDuty,X           ; 925F
    JMP B1FB_9249               ; 9262
B1FB_9265:
    INY                         ; 9265
    LDA (SndStreamPtr),Y        ; 9266
    BMI B1FB_9272               ; 9268
    ASL A                       ; 926A
B1FB_926B:
    STA SndTranspose,X          ; 926B
    INY                         ; 926E
    JMP ParseCommandsFormat0    ; 926F
B1FB_9272:
    ASL A                       ; 9272
    ORA #$80                    ; 9273
    JMP B1FB_926B               ; 9275
B1FB_9278:
; data region $3F7278-$3F7313 (code): bank 1FB $9278-$9314: entries 5, 6, 8 of sound driver command handler table at $91F2: index ((command & $0F) - 6) * 2 for command low nibbles 6-15 (code at $91DA subtracts 6 and doubles), 10 words, JMP ($00F2)
    INY                         ; 9278
    LDA (SndStreamPtr),Y        ; 9279
    BEQ B1FB_92BC               ; 927B
    SEC                         ; 927D
    SBC #$50                    ; 927E
    STA SndPitchEnvelope,X      ; 9280
    LDA SndChanMode,X           ; 9283
    ORA #$10                    ; 9286
    STA SndChanMode,X           ; 9288
    INY                         ; 928B
    LDA (SndStreamPtr),Y        ; 928C
    AND #$F0                    ; 928E
    LSR A                       ; 9290
    LSR A                       ; 9291
    LSR A                       ; 9292
    LSR A                       ; 9293
    CMP #$00                    ; 9294
    BEQ B1FB_92AE               ; 9296
    STA SndPtr                  ; 9298
    DEC SndPtr                  ; 929A
    BEQ B1FB_92AB               ; 929C
    LDA SndChanTempo,X          ; 929E
    CLC                         ; 92A1
B1FB_92A2:
    ADC SndChanTempo,X          ; 92A2
    DEC SndPtr                  ; 92A5
    BNE B1FB_92A2               ; 92A7
    BEQ B1FB_92AE               ; 92A9
B1FB_92AB:
    LDA SndChanTempo,X          ; 92AB
B1FB_92AE:
    STA SndPitchEnvDelaySet,X   ; 92AE
    LDA (SndStreamPtr),Y        ; 92B1
    AND #$0F                    ; 92B3
    STA SndPitchEnvScale,X      ; 92B5
    INY                         ; 92B8
    JMP ParseCommandsFormat0    ; 92B9
B1FB_92BC:
    LDA SndChanMode,X           ; 92BC
    AND #$EF                    ; 92BF
    STA SndChanMode,X           ; 92C1
    INY                         ; 92C4
    JMP ParseCommandsFormat0    ; 92C5
    INY                         ; 92C8
    LDA SndChanMode,X           ; 92C9
    BPL B1FB_92D6               ; 92CC
    LDA (SndStreamPtr),Y        ; 92CE
    AND #$0F                    ; 92D0
    BEQ B1FB_92F1               ; 92D2
    BNE B1FB_92DA               ; 92D4
B1FB_92D6:
    LDA (SndStreamPtr),Y        ; 92D6
    BEQ B1FB_92F1               ; 92D8
B1FB_92DA:
    CMP #$04                    ; 92DA
    BCC B1FB_92E3               ; 92DC
    SEC                         ; 92DE
    SBC #$03                    ; 92DF
    ORA #$10                    ; 92E1
B1FB_92E3:
    ORA #$40                    ; 92E3
    STA SndEchoMode,X           ; 92E5
    LDA #$00                    ; 92E8
    STA SndPeriodHistIndex,X    ; 92EA
B1FB_92ED:
    INY                         ; 92ED
    JMP ParseCommandsFormat0    ; 92EE
B1FB_92F1:
    LDA #$80                    ; 92F1
    STA SndEchoMode,X           ; 92F3
    BNE B1FB_92ED               ; 92F6
    INY                         ; 92F8
    LDA (SndStreamPtr),Y        ; 92F9
    STA SndPeriodOffset,X       ; 92FB
    LDA SndChanFlags,X          ; 92FE
    INY                         ; 9301
    JMP ParseCommandsFormat0    ; 9302
    INY                         ; 9305
    LDA (SndStreamPtr),Y        ; 9306
    STA SndFrameDivider         ; 9308
    LDA #$00                    ; 930B
    STA SndFrameDivCount        ; 930D
    INY                         ; 9310
    JMP ParseCommandsFormat0    ; 9311
B1FB_9314:
    LDA SndLoopStartLo,X        ; 9314
    STA SndStreamLo,X           ; 9317
    LDA SndLoopStartHi,X        ; 931A
    STA SndStreamHi,X           ; 931D
    JMP B1FB_9356               ; 9320
B1FB_9323:
    INY                         ; 9323
    LDA (SndStreamPtr),Y        ; 9324
    CMP #$FF                    ; 9326
    BNE B1FB_934C               ; 9328
    INY                         ; 932A
    LDA (SndStreamPtr),Y        ; 932B
    STA SndStreamLo,X           ; 932D
    STA SndPtr                  ; 9330
    INY                         ; 9332
    LDA (SndStreamPtr),Y        ; 9333
    STA SndStreamHi,X           ; 9335
    STA SndStreamPtr+1          ; 9338
    LDA SndPtr                  ; 933A
    STA SndStreamPtr            ; 933C
    LDY #$00                    ; 933E
B1FB_9340:
    LDA SndChanFlags,X          ; 9340
    LSR A                       ; 9343
    BCS B1FB_9349               ; 9344
    JMP ParseCommandsFormat0    ; 9346
B1FB_9349:
    JMP ParseCommandsFormat1    ; 9349
B1FB_934C:
    INC SndLoopCount,X          ; 934C
    CMP SndLoopCount,X          ; 934F
    BEQ B1FB_9364               ; 9352
    BCS B1FB_9314               ; 9354
B1FB_9356:
    LDY #$00                    ; 9356
    LDA SndStreamLo,X           ; 9358
    STA SndStreamPtr            ; 935B
    LDA SndStreamHi,X           ; 935D
    STA SndStreamPtr+1          ; 9360
    BNE B1FB_9340               ; 9362
B1FB_9364:
    LDA #$00                    ; 9364
    STA SndLoopCount,X          ; 9366
    LDA SndChanFlags,X          ; 9369
    AND #$F7                    ; 936C
    STA SndChanFlags,X          ; 936E
    INY                         ; 9371
    TYA                         ; 9372
    CLC                         ; 9373
    ADC SndStreamPtr            ; 9374
    STA SndStreamPtr            ; 9376
    LDA #$00                    ; 9378
    TAY                         ; 937A
    ADC SndStreamPtr+1          ; 937B
    STA SndStreamPtr+1          ; 937D
    LDA SndChanFlags,X          ; 937F
    LSR A                       ; 9382
    BCS B1FB_9388               ; 9383
    JMP ParseCommandsFormat0    ; 9385
B1FB_9388:
    LDA SndChanFlags,X          ; 9388
    AND #$FB                    ; 938B
    STA SndChanFlags,X          ; 938D
    JMP ParseCommandsFormat1    ; 9390
RunStreamControl:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end (EndChannelTrack)
    CMP #$0E                    ; 9393
    BEQ B1FB_9323               ; 9395
    BCC B1FB_939C               ; 9397
    JMP EndChannelTrack         ; 9399
B1FB_939C:
    CMP #$0D                    ; 939C
    BEQ B1FB_93D9               ; 939E
    CMP #$0C                    ; 93A0
    BEQ B1FB_93CD               ; 93A2
    CMP #$0B                    ; 93A4
    BEQ B1FB_93B3               ; 93A6
    LDA (SndStreamPtr),Y        ; 93A8
    AND #$0F                    ; 93AA
    STA SndVolumeLimit,X        ; 93AC
    INY                         ; 93AF
    JMP ParseCommandsFormat0    ; 93B0
B1FB_93B3:
    INY                         ; 93B3
    TYA                         ; 93B4
    CLC                         ; 93B5
    ADC SndStreamPtr            ; 93B6
    STA SndLoopStartLo,X        ; 93B8
    LDA #$00                    ; 93BB
    ADC SndStreamPtr+1          ; 93BD
    STA SndLoopStartHi,X        ; 93BF
    LDA SndChanFlags,X          ; 93C2
    ORA #$08                    ; 93C5
    STA SndChanFlags,X          ; 93C7
    JMP RunSoundStream          ; 93CA
B1FB_93CD:
    INY                         ; 93CD
    LDA SndChanFlags,X          ; 93CE
    AND #$DF                    ; 93D1
    STA SndChanFlags,X          ; 93D3
    JMP RunSoundStream          ; 93D6
B1FB_93D9:
    LDA SndChanFlags,X          ; 93D9
    AND #$20                    ; 93DC
    BEQ B1FB_93E3               ; 93DE
    JMP B1FB_9401               ; 93E0
B1FB_93E3:
    JSR ReadTrackJumpPointer    ; 93E3
    INY                         ; 93E6
    TYA                         ; 93E7
    CLC                         ; 93E8
    ADC SndStreamPtr            ; 93E9
    STA SndReturnLo,X           ; 93EB
    LDA #$00                    ; 93EE
    TAY                         ; 93F0
    ADC SndStreamPtr+1          ; 93F1
    STA SndReturnHi,X           ; 93F3
    LDA SndChanFlags,X          ; 93F6
    ORA #$20                    ; 93F9
    STA SndChanFlags,X          ; 93FB
    JMP B1FB_9356               ; 93FE
B1FB_9401:
    LDA SndReturnLo,X           ; 9401
    STA SndStreamPtr            ; 9404
    LDA SndReturnHi,X           ; 9406
    STA SndStreamPtr+1          ; 9409
    LDA SndChanFlags,X          ; 940B
    AND #$DF                    ; 940E
    STA SndChanFlags,X          ; 9410
    LDY #$00                    ; 9413
    JMP RunSoundStream          ; 9415
EndChannelTrack:
; clear the channel's sound number and jump to its end routine from the table at $95D4
    LDA SndChanSound,X          ; 9418
    STA SndScratch              ; 941B
    LDA #$00                    ; 941D
    STA SndChanSound,X          ; 941F
    TXA                         ; 9422
    ASL A                       ; 9423
    TAX                         ; 9424
    LDA B1FB_95D4,X             ; 9425
    STA SndPtr                  ; 9428
    INX                         ; 942A
    LDA B1FB_95D4,X             ; 942B
    STA SndPtr+1                ; 942E
    LDX SndCurChannel           ; 9430
    JMP (SndPtr)                ; 9433
B1FB_9436:
    LDA #$30                    ; 9436
    JSR GetChannelRegOffset     ; 9438
    BCS B1FB_9443               ; 943B
    STA SQ1_VOL,X               ; 943D
    JSR ApuWriteDelay           ; 9440
B1FB_9443:
    LDX SndCurChannel           ; 9443
    RTS                         ; 9446
SilenceTriangle:
; $4015 = $0B, $4008 = 0, $4015 = $0F
    LDA #$0B                    ; 9447
    STA SND_CHN                 ; 9449
    LDA #$00                    ; 944C
    STA TRI_LINEAR              ; 944E
    LDA #$0F                    ; 9451
    STA SND_CHN                 ; 9453
    RTS                         ; 9456
B1FB_9457:
    LDX SndCurRegOffset         ; 9457
    LDA #$30                    ; 945A
    STA SQ1_VOL,X               ; 945C
    JSR ApuWriteDelay           ; 945F
    LDA #$7F                    ; 9462
    STA SQ1_SWEEP,X             ; 9464
    JSR ApuWriteDelay           ; 9467
    LDA SndChanFlags+4          ; 946A
    AND #$F9                    ; 946D
    STA SndChanFlags+4          ; 946F
    STX SndStoppedReg           ; 9472
    LDA SndChanSound,X          ; 9475
    BEQ B1FB_9480               ; 9478
    LDY SndCurRegOffset         ; 947A
    JSR RestoreChannelVolume    ; 947D
B1FB_9480:
    LDX SndCurChannel           ; 9480
    RTS                         ; 9483
B1FB_9484:
; data region $3F7484-$3F7484 (code): bank 1FB $9484: the opcode of LDA #$30 at $9484 (LDA #$30 / STA $400C / JSR $94AA / RTS, the rest is the next line): entry 3, the noise channel, of the per-channel end-of-sound jump table $95D4 (.word $9484 at $95DA), read by LDA $95D4,X at $9425/$942B with X = channel * 2. Its only read flag is the dummy read after the RTS at $9483
    LDA #$30                    ; 9484
    STA NOISE_VOL               ; 9486
    JSR ApuWriteDelay           ; 9489
    RTS                         ; 948C
SetTrackPointerAfterY:
; channel data pointer $0C37/$0C3D,X = ($92) + Y + 1
    INY                         ; 948D
    TYA                         ; 948E
    CLC                         ; 948F
    ADC SndStreamPtr            ; 9490
    STA SndStreamLo,X           ; 9492
    LDA #$00                    ; 9495
    ADC SndStreamPtr+1          ; 9497
    STA SndStreamHi,X           ; 9499
    RTS                         ; 949C
ReadTrackJumpPointer:
; channel data pointer $0C37/$0C3D,X = the word at ($92) + Y + 1
    INY                         ; 949D
    LDA (SndStreamPtr),Y        ; 949E
    STA SndStreamLo,X           ; 94A0
    INY                         ; 94A3
    LDA (SndStreamPtr),Y        ; 94A4
    STA SndStreamHi,X           ; 94A6
    RTS                         ; 94A9
ApuWriteDelay:
; ten NOPs; called after APU register writes
    NOP                         ; 94AA
    NOP                         ; 94AB
    NOP                         ; 94AC
    NOP                         ; 94AD
    NOP                         ; 94AE
    NOP                         ; 94AF
    NOP                         ; 94B0
    NOP                         ; 94B1
    NOP                         ; 94B2
    NOP                         ; 94B3
    RTS                         ; 94B4
UpdateSound:
; NMI entry: UpdatePowerControls; sound request $0CDF ($FF none, $FE stop all, else PlayRequestedSound); UpdateSoundChannels
    JSR UpdatePowerControls     ; 94B5
    LDA SndRequest              ; 94B8
    CMP #$FF                    ; 94BB
    BEQ B1FB_94CB               ; 94BD
    CMP #$FE                    ; 94BF
    BEQ B1FB_94CF               ; 94C1
    JSR PlayRequestedSound      ; 94C3
    LDA #$FF                    ; 94C6
    STA SndRequest              ; 94C8
B1FB_94CB:
    JSR UpdateSoundChannels     ; 94CB
    RTS                         ; 94CE
B1FB_94CF:
    LDA #$00                    ; 94CF
    STA SndChanSound            ; 94D1
    STA SndChanSound+1          ; 94D4
    STA SndChanSound+2          ; 94D7
    STA SndChanSound+3          ; 94DA
    STA SndChanSound+4          ; 94DD
    STA SndChanSound+5          ; 94E0
    JSR SilenceApu              ; 94E3
    JSR UpdateSoundChannels     ; 94E6
    LDA #$FF                    ; 94E9
    STA SndRequest              ; 94EB
    RTS                         ; 94EE
PlayRequestedSound:
; sound number from the table at $989B indexed by $0CDF, then PlaySound
    LDY SndRequest              ; 94EF
    LDA B1FB_989B,Y             ; 94F2
    JSR PlaySound               ; 94F5
    RTS                         ; 94F8
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote, JMP at $8D31): number kept in a work byte, SelectSoundStubY with $3D, then PlaySound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3F74F9-$3F74F9 (code): bank 1FB $94F9: the opcode of STA $0CDD at $94F9 (STA $0CDD / LDA #$3D / JSR $950B / LDA $0CDD / JSR $8844 / TAY / LDA #$07 / RTS, the rest is the next line): the target of JMP $94F9 at $8D31 in the drum-note code, taken for a drum sound number below $37. Its only read flag is the dummy read after the RTS at $94F8
    STA SndPeriodHistHi+2       ; 94F9
    LDA #$3D                    ; 94FC
    JSR SelectSoundStubY        ; 94FE
    LDA SndPeriodHistHi+2       ; 9501
    JSR PlaySound               ; 9504
    TAY                         ; 9507
    LDA #$07                    ; 9508
    RTS                         ; 950A
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by UpdateSoundChannel, which reloads A
    LDY #$31                    ; 950B
    CMP #$32                    ; 950D
    BEQ B1FB_9517               ; 950F
    CMP #$36                    ; 9511
    BEQ B1FB_9517               ; 9513
    LDY #$3D                    ; 9515
B1FB_9517:
    LDA #$07                    ; 9517
    RTS                         ; 9519
UpdatePowerControls:
; CheckPowerSwitch, UpdateAutoPowerOff (called from the NMI sound update)
    JSR CheckPowerSwitch        ; 951A
    JSR UpdateAutoPowerOff      ; 951D
    RTS                         ; 9520
CheckPowerSwitch:
; when $412C bit 7 changes: a short press (counter $0FF1 < $0FF4) jumps to ReturnToMenu, a long one writes $04 to $411C and clears the warm-boot signature
    LDA PowerSwitchState        ; 9521
    EOR VT_412C                 ; 9524
    AND #$80                    ; 9527
    BEQ B1FB_955F               ; 9529
    LDA VT_412C                 ; 952B
    AND #$80                    ; 952E
    STA PowerSwitchState        ; 9530
    LDA PowerSwitchState        ; 9533
    AND #$80                    ; 9536
    BNE B1FB_9559               ; 9538
    LDA PowerPressTime          ; 953A
    CMP PowerShortPress         ; 953D
    BCS B1FB_9545               ; 9540
    JMP ReturnToMenu            ; 9542
B1FB_9545:
    LDA #$04                    ; 9545
    STA VT_411C                 ; 9547
    LDA #$00                    ; 954A
    STA WarmBootSignature       ; 954C
    STA WarmBootSignature+1     ; 954F
    STA WarmBootSignature+2     ; 9552
    STA WarmBootSignature+3     ; 9555
    RTS                         ; 9558
B1FB_9559:
    LDA #$00                    ; 9559
    STA PowerPressTime          ; 955B
    RTS                         ; 955E
B1FB_955F:
    LDA PowerSwitchState        ; 955F
    BEQ B1FB_956E               ; 9562
    LDA PowerPressTime          ; 9564
    CMP #$FF                    ; 9567
    BEQ B1FB_956E               ; 9569
    INC PowerPressTime          ; 956B
B1FB_956E:
    RTS                         ; 956E
UpdateAutoPowerOff:
; idle counter $0FF2/$0FF3: reset by any held button, else +1; past $0FF6/$0FF7 write $04 to $411C and clear the warm-boot signature
    LDA VT_412C                 ; 956F
    AND #$80                    ; 9572
    BNE B1FB_95B9               ; 9574
    LDA PadHeld                 ; 9576
    BEQ B1FB_9583               ; 9578
    LDA #$00                    ; 957A
    STA IdleTimer               ; 957C
    STA IdleTimer+1             ; 957F
    RTS                         ; 9582
B1FB_9583:
    LDA IdleTimer               ; 9583
    CLC                         ; 9586
    ADC #$01                    ; 9587
    STA IdleTimer               ; 9589
    LDA IdleTimer+1             ; 958C
    ADC #$00                    ; 958F
    STA IdleTimer+1             ; 9591
    LDA IdleTimer+1             ; 9594
    CMP IdleLimit+1             ; 9597
    BCC B1FB_95B9               ; 959A
    BNE B1FB_95A6               ; 959C
    LDA IdleTimer               ; 959E
    CMP IdleLimit               ; 95A1
    BCC B1FB_95B9               ; 95A4
B1FB_95A6:
    LDA #$04                    ; 95A6
    STA VT_411C                 ; 95A8
    LDA #$00                    ; 95AB
    STA WarmBootSignature       ; 95AD
    STA WarmBootSignature+1     ; 95B0
    STA WarmBootSignature+2     ; 95B3
    STA WarmBootSignature+3     ; 95B6
B1FB_95B9:
    RTS                         ; 95B9
B1FB_95BA:
; data region $3F75BA-$3F75BA (table): bank 1FB $95BA: entry 0 ($01) of the drum sound table read by LDA $95BA,X at $8D28 in the drum-note code, X = the high nibble of the noise-channel stream byte (0-$B; $C and $F leave before the read); the next line holds entries 1-$B. No recording played a drum note (the reader has no execution flag): the byte's read flag is the dummy read after the RTS at $95B9
    .byte $01
; data region $3F75BB-$3F75C5 (table): bank 1FB: byte table read at $8D28 with X = command >> 4 (values $F and $C branch away before), entries 0-11 here (13-14 fall in the next table)
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1FB_95C6:
    .byte $00,$04,$08,$0C,$00,$0C
B1FB_95CC:
    .addr StepVolumeEnvelope    ; 95CC
; data region $3F75CE-$3F75CF (table): jump table, 4 words, read at $89FD with $0C65-flags & 6
    .addr B1FB_8AF4             ; 95CE
    .addr B1FB_8B08             ; 95D0
    .addr B1FB_8B59             ; 95D2
B1FB_95D4:
    .addr B1FB_9436             ; 95D4
; data region $3F75D6-$3F75DB (table): per-channel end-of-sound jump table, 6 words, read at $9425 with channel*2
    .addr B1FB_9436             ; 95D6
    .addr SilenceTriangle       ; 95D8
    .addr B1FB_9484             ; 95DA
    .addr B1FB_9457             ; 95DC
    .addr B1FB_9436             ; 95DE
B1FB_95E0:
    .addr B1FB_9133             ; 95E0
    .addr B1FB_915D             ; 95E2
    .addr B1FB_91C3             ; 95E4
    .addr RunStreamControl      ; 95E6
B1FB_95E8:
; data region $3F75E8-$3F762F (table): bank 1FB: note period words, 36 decreasing values ($95E8-$962F); read at $8F1D (base $95E8, notes transposed down) and $8F82 (base $9600: note number * 2 + transposition)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1FB_9600:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1FB_9630:
; data region $3F7630-$3F7643 (sound): sound data of the drum sounds 1-5 (the driver's drum table maps noise-channel notes to them), read by the sound driver; found by running the driver's own code (StartSound, then UpdateSoundChannels once per frame) on each
    .byte $00,$05
    .addr B1FB_987E             ; 9632
B1FB_9634:
    .byte $00,$05
    .addr B1FB_987E             ; 9636
B1FB_9638:
    .byte $00,$05
    .addr B1FB_9884             ; 963A
B1FB_963C:
    .byte $00,$05
    .addr B1FB_9891             ; 963E
B1FB_9640:
    .byte $00,$05
    .addr B1FB_9891             ; 9642
B1FB_9644:
; data region $3F7644-$3F76A5 (table): bank 1FB: envelope pointer table read by StepVolumeEnvelope at $8A48 (envelope number * 2), 49 words, ending where the first record ($96A6) starts
    .addr B1FB_96A6             ; 9644
    .addr B1FB_96AC             ; 9646
    .addr B1FB_96B2             ; 9648
    .addr B1FB_96B8             ; 964A
    .addr B1FB_96BE             ; 964C
    .addr B1FB_96C5             ; 964E
    .addr B1FB_96CB             ; 9650
    .addr B1FB_96D1             ; 9652
    .addr B1FB_96D7             ; 9654
    .addr B1FB_96DE             ; 9656
    .addr B1FB_96E2             ; 9658
    .addr B1FB_96E8             ; 965A
    .addr B1FB_96EE             ; 965C
    .addr B1FB_96F8             ; 965E
    .addr B1FB_96FE             ; 9660
    .addr B1FB_9704             ; 9662
    .addr B1FB_9709             ; 9664
    .addr B1FB_9710             ; 9666
    .addr B1FB_9717             ; 9668
    .addr B1FB_971D             ; 966A
    .addr B1FB_9722             ; 966C
    .addr B1FB_9728             ; 966E
    .addr B1FB_972F             ; 9670
    .addr B1FB_9735             ; 9672
    .addr B1FB_973C             ; 9674
    .addr B1FB_9742             ; 9676
    .addr B1FB_974B             ; 9678
    .addr B1FB_9750             ; 967A
    .addr B1FB_9757             ; 967C
    .addr B1FB_975D             ; 967E
    .addr B1FB_9764             ; 9680
    .addr B1FB_976A             ; 9682
    .addr B1FB_9770             ; 9684
    .addr B1FB_9779             ; 9686
    .addr B1FB_9781             ; 9688
    .addr B1FB_9787             ; 968A
    .addr B1FB_978C             ; 968C
    .addr B1FB_9792             ; 968E
    .addr B1FB_9799             ; 9690
    .addr B1FB_97A0             ; 9692
    .addr B1FB_97A6             ; 9694
    .addr B1FB_97AD             ; 9696
    .addr B1FB_97BC             ; 9698
    .addr B1FB_97CB             ; 969A
    .addr B1FB_97DA             ; 969C
    .addr B1FB_97E9             ; 969E
    .addr B1FB_97EE             ; 96A0
    .addr B1FB_97EF             ; 96A2
    .addr B1FB_97FF             ; 96A4
B1FB_96A6:
; data region $3F76A6-$3F780D (sound): bank 1FB: envelope records pointed to by the envelope pointer table at $9644 (bytes read through ($F2),Y by StepVolumeEnvelope; each record ends with $FF or with $FE and its loop-count byte)
    .byte $14,$25,$34,$30,$11,$FF
B1FB_96AC:
    .byte $16,$25,$34,$30,$11,$FF
B1FB_96B2:
    .byte $15,$16,$15,$14,$13,$FF
B1FB_96B8:
    .byte $14,$25,$34,$43,$52,$FF
B1FB_96BE:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1FB_96C5:
    .byte $14,$25,$36,$35,$34,$FF
B1FB_96CB:
    .byte $17,$28,$37,$30,$12,$FF
B1FB_96D1:
    .byte $17,$16,$15,$14,$13,$FF
B1FB_96D7:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1FB_96DE:
    .byte $16,$25,$34,$FF
B1FB_96E2:
    .byte $16,$15,$34,$43,$52,$FF
B1FB_96E8:
    .byte $14,$14,$34,$43,$52,$FF
B1FB_96EE:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1FB_96F8:
    .byte $16,$15,$34,$43,$52,$FF
B1FB_96FE:
    .byte $1A,$24,$23,$12,$11,$FF
B1FB_9704:
    .byte $19,$25,$34,$43,$FF
B1FB_9709:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1FB_9710:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1FB_9717:
    .byte $16,$15,$24,$33,$43,$FF
B1FB_971D:
    .byte $17,$15,$14,$43,$FF
B1FB_9722:
    .byte $1B,$16,$25,$34,$43,$FF
B1FB_9728:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1FB_972F:
    .byte $19,$16,$25,$34,$43,$FF
B1FB_9735:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1FB_973C:
    .byte $16,$16,$15,$14,$13,$FF
B1FB_9742:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1FB_974B:
    .byte $18,$35,$24,$13,$FF
B1FB_9750:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1FB_9757:
    .byte $15,$16,$15,$14,$13,$FF
B1FB_975D:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1FB_9764:
    .byte $1A,$18,$17,$16,$15,$FF
B1FB_976A:
    .byte $18,$16,$25,$34,$43,$FF
B1FB_9770:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1FB_9779:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1FB_9781:
    .byte $16,$15,$24,$33,$42,$FF
B1FB_9787:
    .byte $14,$25,$34,$43,$FF
B1FB_978C:
    .byte $15,$27,$16,$15,$14,$FF
B1FB_9792:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1FB_9799:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1FB_97A0:
    .byte $14,$16,$15,$14,$13,$FF
B1FB_97A6:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1FB_97AD:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1FB_97BC:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1FB_97CB:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1FB_97DA:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1FB_97E9:
    .byte $FB,$10,$17,$FE,$FF
B1FB_97EE:
    .byte $FF
B1FB_97EF:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1FB_97FF:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1FB_980E:
; data region $3F780E-$3F781A (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8D77; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B1FB_980F:
    .byte $00
B1FB_9810:
    .byte $05
B1FB_9811:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1FB_987E:
    .byte $01,$45,$24,$21,$11,$FF
B1FB_9884:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1FB_9891:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1FB_989B:
    .byte $28
; data region $3F789C-$3F78CA (table): sound request table, 48 bytes up to the pointer table, read at $94F2 with the request number ($0CDF)
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1FB_98CB:
; data region $3F78CB-$3F7938 (table): sound pointer table, $37 words (CMP #$37 at $8847), read at $8861
    .byte $00,$00
    .addr B1FB_9630             ; 98CD
    .addr B1FB_9634             ; 98CF
    .addr B1FB_9638             ; 98D1
    .addr B1FB_963C             ; 98D3
    .addr B1FB_9640             ; 98D5
    .byte $00,$00
    .addr B1FB_9B6A             ; 98D9
    .addr B1FB_9B82             ; 98DB
    .addr B1FB_9BAB             ; 98DD
    .addr B1FB_9BD0             ; 98DF
    .addr B1FB_9BE6             ; 98E1
    .addr B1FB_9C20             ; 98E3
    .addr B1FB_9C96             ; 98E5
    .addr B1FB_9CB3             ; 98E7
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00
    .addr B1FB_9925             ; 991B
    .addr B1FB_9925             ; 991D
    .addr B1FB_9925             ; 991F
    .addr B1FB_9925             ; 9921
    .addr B1FB_9925             ; 9923
B1FB_9925:
    .byte $02,$00
    .addr B1FB_992F             ; 9927
    .byte $01
    .addr B1FB_99F7             ; 992A
    .byte $02
    .addr B1FB_9AC0             ; 992D
B1FB_992F:
    .byte $FF
B1FB_9930:
    .byte $E9,$30,$EA,$04,$D5,$70,$02,$12,$E3
; data region $3F7939-$3F79F6 (unused): bank 1FB $9939-$99F6: rest of a square-1 music stream at $9930 in the driver's format (octave/note bytes, ending with the loop command $FE $FF $9930 and the $FD that closes every stream); the header of sounds $28-$2C ($9925) points channel 0 at $992F, the $FF just before it, so the stream never plays; with that pointer patched to $9930 the driver (run in tools/musiclist.py's interpreter) reads exactly $9930-$99F5 and loops
    .byte $01,$C1,$C1,$01,$E4,$41,$71,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41
    .byte $81,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$71,$91,$C1,$E3,$01,$C1
    .byte $C1,$01,$E4,$41,$81,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$71,$91
    .byte $C1,$E3,$01,$C1,$C1,$01,$E4,$41,$81,$91,$C1,$E3,$01,$C1,$C1,$01
    .byte $E4,$41,$71,$91,$C1,$E3,$01,$C1,$C1,$01,$E4,$41,$81,$91,$C1,$E3
    .byte $21,$C1,$C1,$21,$E4,$51,$91,$E3,$21,$C1,$21,$C1,$C1,$21,$E4,$51
    .byte $91,$E3,$21,$C1,$21,$C1,$C1,$21,$E4,$51,$91,$E3,$21,$C1,$21,$C1
    .byte $C1,$21,$E4,$51,$91,$E3,$21,$C1,$E4,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$FE,$FF
    .addr B1FB_9930             ; 99F4
    .byte $FD
B1FB_99F7:
    .byte $EA,$04,$D5,$B1,$17,$72,$E3,$01,$21,$41,$01,$41,$C1,$C1,$41,$01
    .byte $E4,$93,$E3,$01,$41,$43,$41,$01,$E2,$03,$E3,$41,$41,$41,$41,$41
    .byte $41,$03,$E4,$71,$41,$41,$91,$91,$41,$21,$E3,$43,$71,$91,$41,$E2
    .byte $01,$E3,$41,$43,$41,$41,$43,$41,$01,$41,$41,$E2,$01,$E3,$41,$41
    .byte $51,$71,$91,$E2,$01,$41,$01,$E3,$41,$C1,$41,$C1,$21,$93,$51,$91
    .byte $51,$21,$E4,$91,$E3,$21,$93,$E2,$21,$51,$53,$51,$51,$53,$51,$51
    .byte $53,$51,$21,$E3,$91,$51,$21,$53,$93,$E4,$B1,$E3,$21,$E4,$20,$52
    .byte $E3,$21,$E4,$71,$C1,$71,$B1,$E3,$70,$50,$E4,$20,$51,$21,$71,$E3
    .byte $21,$E4,$71,$B1,$E3,$00,$20,$E4,$20,$52,$E3,$20,$20,$E4,$71,$C1
    .byte $71,$71,$71,$20,$51,$71,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$B1,$E3,$21,$E4,$20,$52,$C1
    .byte $71,$E3,$21,$E4,$71,$B1,$E3,$01,$E4,$20,$51,$E3,$20,$00,$E4,$71
    .byte $E3,$21,$E4,$71,$FE,$FF
    .addr B1FB_99F7             ; 9ABD
; data region $3F7ABF-$3F7ABF (unused): bank 1FB $9ABF: $FD after the loop command ($FE $FF $99F7) of the square-2 stream at $99F7; every stream in this bank ends with $FD after its $FF or $FE $FF jump, which the driver never reaches
    .byte $FD
B1FB_9AC0:
    .byte $EA,$04,$D5,$02,$E3,$01,$C1,$01,$C1,$41,$C1,$C1,$41,$01,$01,$C1
    .byte $01,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$41,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$41,$C1,$01,$01,$01,$01,$01,$C1,$C1,$41,$01,$C1,$01
    .byte $C1,$41,$41,$41,$41,$01,$C1,$C1,$01,$01,$01,$01,$C1,$41,$C1,$41
    .byte $C1,$41,$41,$41,$C1,$21,$C1,$21,$C1,$21,$21,$C1,$21,$21,$C1,$C1
    .byte $21,$21,$C1,$21,$C1,$21,$C1,$21,$C1,$21,$21,$C1,$21,$21,$C1,$21
    .byte $C1,$21,$C1,$C1,$21,$71,$C1,$21,$C1,$21,$C1,$21,$C1,$71,$C1,$21
    .byte $21,$71,$C1,$C1,$21,$71,$C1,$21,$C1,$71,$C1,$21,$C1,$71,$C1,$21
    .byte $C1,$71,$C1,$21,$C1,$21,$C1,$71,$C1,$21,$C1,$C1,$21,$21,$C1,$71
    .byte $C1,$21,$C1,$C1,$71,$21,$C1,$21,$C1,$71,$C1,$21,$C1,$21,$C1,$C1
    .byte $21,$21,$C1,$C1,$21,$FE,$FF
    .addr B1FB_9AC0             ; 9B67
; data region $3F7B69-$3F7B69 (unused): bank 1FB $9B69: $FD after the loop command ($FE $FF $9AC0) of the triangle stream at $9AC0; the driver never reaches it
    .byte $FD
B1FB_9B6A:
    .byte $00,$04
    .addr B1FB_9B6E             ; 9B6C
B1FB_9B6E:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1FB_9B82:
    .byte $01,$04
    .addr B1FB_9B89             ; 9B84
    .byte $05
    .addr B1FB_9B94             ; 9B87
B1FB_9B89:
    .byte $02,$B0,$84,$50,$0A,$02,$30,$84,$50,$00,$FF
B1FB_9B94:
    .byte $01,$EC,$02,$CF,$B9,$AF,$01,$99,$BF,$02,$79,$6F,$03,$59,$4F,$39
    .byte $2F,$03,$29,$1F,$19,$1F,$FF
B1FB_9BAB:
    .byte $00,$05
    .addr B1FB_9BAF             ; 9BAD
B1FB_9BAF:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF
B1FB_9BD0:
    .byte $00,$05
    .addr B1FB_9BD4             ; 9BD2
B1FB_9BD4:
    .byte $01,$EC,$ED,$ED,$7C,$EE,$EE,$EF,$EE,$BB,$BF,$BD,$BC,$EF,$EF,$EE
    .byte $EF,$FF
B1FB_9BE6:
    .byte $00,$04
    .addr B1FB_9BEA             ; 9BE8
B1FB_9BEA:
    .byte $01,$30,$F8,$FB,$53,$C0,$63,$8A,$73,$57,$73,$27,$72,$FA,$72,$CF
    .byte $72,$A7,$72,$81,$72,$5D,$72,$3B,$72,$1B,$71,$FD,$0F,$30,$88,$81
    .byte $E0,$81,$E0,$0A,$30,$88,$11,$E0,$21,$E0,$09,$30,$88,$00,$11,$E0
    .byte $01,$30,$F8,$FE,$04,$FF
B1FB_9C20:
    .byte $01,$04
    .addr B1FB_9C27             ; 9C22
    .byte $05
    .addr B1FB_9C57             ; 9C25
B1FB_9C27:
    .byte $01,$70,$A2,$FB,$F3,$BA,$83,$97,$53,$37,$23,$17,$FE,$18,$FB,$B3
    .byte $8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FB,$73,$8A,$33,$37,$23,$27
    .byte $13,$27,$FE,$03,$FB,$43,$8A,$33,$37,$23,$27,$13,$27,$FE,$03,$FF
B1FB_9C57:
    .byte $02,$FB,$6E,$5E,$FE,$03,$02,$FB,$EA,$EF,$FE,$02,$0A,$EE,$01,$EF
    .byte $02,$FB,$EA,$EF,$FE,$04,$0A,$ED,$01,$EF,$0A,$ED,$ED,$03,$FB,$E9
    .byte $EF,$FE,$04,$0A,$ED,$01,$EF,$03,$EA,$EF,$0A,$ED,$01,$EF,$07,$EC
    .byte $EB,$DB,$CB,$BB,$AB,$9B,$8B,$7B,$6B,$5C,$4B,$3B,$2C,$1C,$FF
B1FB_9C96:
    .byte $00,$05
    .addr B1FB_9C9A             ; 9C98
B1FB_9C9A:
    .byte $09,$4E,$6E,$9E,$CE,$EE,$EE,$DE,$CE,$BE,$AE,$9E,$8E,$7E,$7E,$6E
    .byte $5E,$4E,$3E,$2E,$2E,$2E,$0E,$FF
; data region $3F7CB2-$3F7CB2 (unused): bank 1FB $9CB2: $FD after the $FF that ends the stream at $9C9A; the driver never reaches it
    .byte $FD
B1FB_9CB3:
    .byte $00,$05
    .addr B1FB_9CB7             ; 9CB5
B1FB_9CB7:
    .byte $08,$43,$63,$93,$C3,$E3,$E3,$D3,$C3,$B3,$A3,$93,$83,$73,$73,$63
    .byte $53,$43,$33,$23,$23,$23,$03,$FF
; data region $3F7CCF-$3F7CCF (unused): bank 1FB $9CCF: $FD after the $FF that ends the stream at $9CB7; the driver never reaches it
    .byte $FD,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00
