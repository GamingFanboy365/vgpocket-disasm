; Lawn Gems -- bank $1EB, file $3D6000-$3D7FFF, CPU $8000-$9FFF
; code 3432 bytes, CPU data 594, graphics 1792, untouched 3787
.segment "BANK_1EB"

    .byte $33,$08,$37,$10,$27,$00,$1F,$10,$3F,$08,$13,$00,$0C,$00,$07,$00
    .byte $0C,$00,$08,$00,$18,$18,$20,$20,$00,$00,$0C,$00,$13,$00,$00,$00
    .byte $FF,$27,$E3,$01,$EF,$00,$FB,$10,$F8,$20,$F0,$60,$E0,$80,$C0,$00
    .byte $27,$27,$1C,$0C,$10,$00,$00,$00,$00,$00,$00,$00,$10,$00,$00,$00
    .byte $9F,$80,$9F,$41,$FB,$01,$F3,$01,$03,$00,$01,$00,$03,$03,$00,$00
    .byte $E0,$E0,$60,$20,$00,$00,$00,$00,$00,$00,$00,$00,$03,$03,$00,$00
    .byte $3D,$80,$7E,$00,$7E,$00,$FF,$01,$CF,$C2,$FF,$C6,$CE,$0C,$7C,$00
    .byte $C2,$00,$81,$00,$81,$00,$00,$00,$70,$70,$C0,$C0,$3D,$0C,$00,$00
    .byte $8B,$00,$82,$01,$87,$00,$80,$01,$BF,$00,$00,$00,$08,$08,$00,$00
    .byte $04,$00,$01,$00,$10,$10,$03,$00,$00,$00,$02,$02,$0C,$0C,$00,$00
    .byte $F3,$03,$C1,$01,$80,$00,$C0,$00,$CA,$0C,$00,$00,$20,$20,$00,$00
    .byte $03,$03,$01,$01,$02,$02,$00,$00,$34,$00,$00,$00,$20,$20,$00,$00
    .byte $0F,$00,$13,$0F,$2F,$1F,$2F,$1F,$5F,$3F,$7F,$3C,$7F,$3C,$7E,$3D
    .byte $00,$00,$0C,$03,$10,$0F,$10,$0F,$20,$1F,$00,$3C,$00,$3C,$01,$3C
    .byte $80,$00,$C0,$80,$E1,$C0,$F2,$E1,$F7,$E3,$F7,$E3,$F7,$E3,$F7,$E3
    .byte $00,$00,$00,$80,$00,$C0,$01,$E0,$00,$E3,$00,$E3,$00,$E3,$00,$E3
    .byte $70,$00,$98,$70,$7C,$F8,$FE,$FC,$FF,$FE,$FF,$DE,$FF,$8E,$FF,$8E
    .byte $00,$00,$60,$10,$80,$78,$00,$FC,$00,$FE,$00,$DE,$00,$8E,$00,$8E
; data region $3D6120-$3D615F (unused): bank 1EB $8120-$815F: two 4bpp 16-colour tiles (32 bytes each) inside the 2 KB title-lettering CHR block $3D6000-$3D67FF; rendered with the neighbouring tiles they are pieces of the same yellow outlined title letters; the tiles on both sides are fetched by the PPU in the recordings, these two never are; their bytes occur nowhere else in the ROM
    .byte $01,$00,$02,$01,$05,$03,$0F,$03,$0F,$07,$0F,$07,$0F,$07,$0F,$07
    .byte $00,$00,$01,$00,$02,$01,$00,$03,$00,$07,$00,$07,$00,$07,$00,$07
    .byte $F0,$00,$70,$E0,$F0,$E0,$F1,$E0,$F1,$E0,$F1,$C0,$E1,$C0,$E1,$C0
    .byte $00,$00,$80,$60,$00,$E0,$00,$E0,$00,$E0,$00,$C0,$00,$C0,$00,$C0
    .byte $3E,$00,$4E,$3C,$BE,$7C,$FE,$7C,$FE,$FC,$FE,$F8,$FC,$F8,$FC,$F8
    .byte $00,$00,$30,$0C,$40,$3C,$00,$7C,$00,$FC,$00,$F8,$00,$F8,$00,$F8
    .byte $7F,$3D,$7F,$3D,$7F,$3C,$7E,$3C,$7E,$3C,$7E,$3C,$7E,$3C,$7E,$00
    .byte $00,$3D,$00,$3D,$00,$3C,$00,$3C,$00,$3C,$00,$3C,$00,$3C,$00,$00
    .byte $F7,$E3,$E7,$C3,$C7,$03,$07,$03,$07,$03,$07,$03,$07,$03,$07,$00
    .byte $00,$E3,$00,$C3,$00,$03,$00,$03,$00,$03,$00,$03,$00,$03,$00,$00
    .byte $9F,$EE,$FF,$EE,$FF,$EE,$FF,$EE,$FF,$8E,$FF,$8E,$FF,$8E,$FF,$00
    .byte $60,$8E,$00,$EE,$00,$EE,$00,$EE,$00,$8E,$00,$8E,$00,$8E,$00,$00
; data region $3D61E0-$3D621F (unused): bank 1EB $81E0-$821F: two more never-fetched 4bpp 16-colour title-letter tiles in the same CHR block (see $3D6120), between fetched tiles
    .incbin "baserom.bin", $3D61E0, $0620   ; 83% drawn as graphics
StopAllSoundChannels:
; clears the six channel flags, then SilenceApu
    LDA #$00                    ; 8800
    STX SndPtr                  ; 8802
    TAX                         ; 8804
B1EB_8805:
    STA SndChanSound,X          ; 8805
    INX                         ; 8808
    CPX #$06                    ; 8809
    BCC B1EB_8805               ; 880B
    STA SndFrameDivider         ; 880D
    LDX SndPtr                  ; 8810
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 8812
    STA SND_CHN                 ; 8814
    LDA #$00                    ; 8817
    STA TRI_LINEAR              ; 8819
    LDA #$0F                    ; 881C
    STA SND_CHN                 ; 881E
    LDA #$30                    ; 8821
    STA SQ1_VOL                 ; 8823
    JSR SoundDelay              ; 8826
    STA SQ2_VOL                 ; 8829
    JSR SoundDelay              ; 882C
    STA NOISE_VOL               ; 882F
    JSR SoundDelay              ; 8832
    LDA #$7F                    ; 8835
    JSR SoundDelay              ; 8837
    STA SQ1_SWEEP               ; 883A
    JSR SoundDelay              ; 883D
    STA SQ2_SWEEP               ; 8840
    RTS                         ; 8843
PlaySound:
; A = sound number; numbers from $37 take another path
    STA SndCurSound             ; 8844
    CMP #$37                    ; 8847
    BCC B1EB_884E               ; 8849
    JMP PlayDmcSample           ; 884B
B1EB_884E:
    CMP #$28                    ; 884E
    BCC B1EB_8855               ; 8850
    JSR StopAllSoundChannels    ; 8852
B1EB_8855:
    JMP StartSoundTracks        ; 8855
StartSoundTracks:
; sound $0C70 through the table at $98CB: for each channel in its header that the sound outranks ($0C19,X), sets the data pointer $0C37/$0C3D and resets the channel (StartSound runs into it through a JMP to the next address, $8855)
    STX SndScratch              ; 8858
    STY SndScratch+1            ; 885A
    LDA SndCurSound             ; 885C
    ASL A                       ; 885F
    TAY                         ; 8860
    LDA B1EB_98CB,Y             ; 8861
    STA SndHeaderPtr            ; 8864
    INY                         ; 8866
    LDA B1EB_98CB,Y             ; 8867
    STA SndHeaderPtr+1          ; 886A
    LDY #$00                    ; 886C
    LDA (SndHeaderPtr),Y        ; 886E
    STA SndTrackCount           ; 8870
B1EB_8872:
    INY                         ; 8872
    LDA (SndHeaderPtr),Y        ; 8873
    TAX                         ; 8875
    LDA SndCurSound             ; 8876
    CMP SndChanSound,X          ; 8879
    BCS B1EB_8883               ; 887C
    INY                         ; 887E
    INY                         ; 887F
    JMP B1EB_88E9               ; 8880
B1EB_8883:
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
    BEQ B1EB_88CD               ; 889F
    LDA #$F8                    ; 88A1
    STA SndPeriodHiLast,X       ; 88A3
    CPX #$05                    ; 88A6
    BEQ B1EB_88CD               ; 88A8
    LDA #$00                    ; 88AA
    STA SndChanMode,X           ; 88AC
    STA SndVolumeLimit,X        ; 88AF
    STA SndPeriodOffset,X       ; 88B2
    CPX #$04                    ; 88B5
    BEQ B1EB_88CD               ; 88B7
    STA SndTranspose,X          ; 88B9
    CPX #$02                    ; 88BC
    BEQ B1EB_88CD               ; 88BE
    STA SndAltDuty,X            ; 88C0
    LDA #$01                    ; 88C3
    STA SndPitchEnvDelay,X      ; 88C5
    LDA #$80                    ; 88C8
    STA SndEchoMode,X           ; 88CA
B1EB_88CD:
    STY SndPtr                  ; 88CD
    LDY #$00                    ; 88CF
    LDA (SndTrackPtr),Y         ; 88D1
    INY                         ; 88D3
    CMP #$10                    ; 88D4
    BCC B1EB_88DD               ; 88D6
    CPX #$04                    ; 88D8
    BEQ B1EB_88DD               ; 88DA
    DEY                         ; 88DC
B1EB_88DD:
    TYA                         ; 88DD
    STA SndChanFlags,X          ; 88DE
    LDY SndPtr                  ; 88E1
    LDA SndCurSound             ; 88E3
    STA SndChanSound,X          ; 88E6
B1EB_88E9:
    DEC SndTrackCount           ; 88E9
    BMI B1EB_88F0               ; 88EB
    JMP B1EB_8872               ; 88ED
B1EB_88F0:
    LDX SndScratch              ; 88F0
    LDY SndScratch+1            ; 88F2
    RTS                         ; 88F4
; data region $3D68F5-$3D690B (unused): bank 1EB $88F5-$890B: never-run sound driver routine $88F5 (the mute/unmute step: STA $0C6F, CMP #$00, BEQ $88FF, JMP $8812, LDA $0C1D, BNE $8910, LDA $0C19, BEQ $8910, LDX #$00, LDY #$00 (opcode byte only)); its end, JSR $891B / RTS, is noted at $890C; its only caller is JSR $88F5 at $895F, inside the sound driver entry $8941-$8961 that nothing calls (noted at $8941): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $88F5 anywhere else and no branch targets it (the pair at $8960 is that JSR operand); the flags are discarded reads only: $88F5 after the RTS at $88F4, $890B of the page-crossing branch at $89EF
    .byte $8D,$6F,$0C,$C9,$00,$F0,$03,$4C,$12,$88,$AD,$1D,$0C,$D0,$0C,$AD
    .byte $19,$0C,$F0,$07,$A2,$00,$A0
; data region $3D690C-$3D6910 (unused): bank 1EB $890C-$8910: the end of the sound driver routine at $88F5 (STA $0C6F, CMP #0, BEQ, JMP $8812, else unless channel 0 is busy JSR RestoreChannelVolume $891B for channel 0, RTS), the same code as ApplySoundMute in Fun Moves ($0FD:$80F6); its only caller is the JSR $88F5 at $895F inside the uncalled entry at $8941; the bytes before it are identified
    .byte $00,$20,$1B,$89,$60
B1EB_8911:
    LDA #$30                    ; 8911
    STA SQ1_VOL,X               ; 8913
    JSR SoundDelay              ; 8916
    BNE B1EB_892D               ; 8919
RestoreChannelVolume:
; volume $30 if the channel is resting or muted ($0C25,X & $41, $0C7B), else RefreshChannelVolume, then rewrites the square-1 period from $0CBB/$0C67
    LDA SndChanFlags,X          ; 891B
    AND #$41                    ; 891E
    ORA SndMuteFlag             ; 8920
    BNE B1EB_8911               ; 8923
    LDA SndChanVolume,X         ; 8925
    JSR RefreshChannelVolume    ; 8928
    LDX #$00                    ; 892B
B1EB_892D:
    LDA SndPeriodLoLast,X       ; 892D
    STA SQ1_LO,Y                ; 8930
    JSR SoundDelay              ; 8933
    LDA SndPeriodHiLast,X       ; 8936
    ORA #$08                    ; 8939
    STA SQ1_HI,Y                ; 893B
    JMP SoundDelay              ; 893E
; data region $3D6941-$3D6961 (unused): bank 1EB $8941-$8961: sound driver entry that nothing calls: frame divider ($0C7C, counter $0C82), then the mute check with JSR $88F5 when $0C12 differs from $0C7B, then runs into UpdateSoundChannels $8962; the same library code as the never-run entry at $8142 in Fun Moves; no JSR/JMP operand, word or immediate pair for $8941 in banks 1E8-1EF
    .byte $AD,$7C,$0C,$F0,$11,$EE,$82,$0C,$AD,$82,$0C,$CD,$7C,$0C,$D0,$06
    .byte $A9,$00,$8D,$82,$0C,$60,$AD,$12,$0C,$CD,$7B,$0C,$F0,$03,$20,$F5
    .byte $88
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 8962
    LDY #$00                    ; 8964
B1EB_8966:
    STX SndCurChannel           ; 8966
    STY SndCurRegOffset         ; 8969
    LDA SndChanSound,X          ; 896C
    BEQ B1EB_8974               ; 896F
    JSR UpdateSoundChannel      ; 8971
B1EB_8974:
    INX                         ; 8974
    CPX #$06                    ; 8975
    BEQ B1EB_8980               ; 8977
    LDA B1EB_95C6,X             ; 8979
    TAY                         ; 897C
    JMP B1EB_8966               ; 897D
B1EB_8980:
    RTS                         ; 8980
UpdateSoundChannel:
; one channel of the sound driver
    JSR SelectSoundStubY        ; 8981
    LDA SndMuteFlag             ; 8984
    BEQ B1EB_8990               ; 8987
    LDA SndChanSound,X          ; 8989
    CMP #$27                    ; 898C
    BNE B1EB_8980               ; 898E
B1EB_8990:
    DEC SndNoteTimer,X          ; 8990
    BNE B1EB_89A7               ; 8993
    LDY #$00                    ; 8995
    LDA SndStreamLo,X           ; 8997
    STA SndStreamPtr            ; 899A
    LDA SndStreamHi,X           ; 899C
    STA SndStreamPtr+1          ; 899F
    LDA SndChanFlags,X          ; 89A1
    JMP ReadChannelCommands     ; 89A4
B1EB_89A7:
    CPX #$02                    ; 89A7
    BEQ B1EB_8A1C               ; 89A9
    BCS B1EB_8980               ; 89AB
    LDA SndChanFlags,X          ; 89AD
    AND #$41                    ; 89B0
    BNE B1EB_8980               ; 89B2
    LDA SndEchoMode,X           ; 89B4
    BMI B1EB_89DD               ; 89B7
    LDA SndChanTempo,X          ; 89B9
    STA SndPtr                  ; 89BC
    LDA SndEchoMode,X           ; 89BE
    AND #$10                    ; 89C1
    BEQ B1EB_89CA               ; 89C3
    LDA SndPtr                  ; 89C5
    ASL A                       ; 89C7
    STA SndPtr                  ; 89C8
B1EB_89CA:
    LDA SndNoteTimer,X          ; 89CA
B1EB_89CD:
    SEC                         ; 89CD
    SBC SndPtr                  ; 89CE
    BEQ B1EB_8A0C               ; 89D0
    BCS B1EB_89CD               ; 89D2
B1EB_89D4:
    LDA SndChanFlags,X          ; 89D4
    AND #$06                    ; 89D7
    CMP #$06                    ; 89D9
    BEQ B1EB_89EC               ; 89DB
B1EB_89DD:
    LDA SndChanMode,X           ; 89DD
    AND #$10                    ; 89E0
    BEQ B1EB_89EC               ; 89E2
    DEC SndPitchEnvDelay,X      ; 89E4
    BNE B1EB_89EC               ; 89E7
    INC SndPitchEnvDelay,X      ; 89E9
B1EB_89EC:
    DEC SndVolEnvDelay,X        ; 89EC
    BNE B1EB_8A0B               ; 89EF
    INC SndVolEnvDelay,X        ; 89F1
    JSR CheckNoteRelease        ; 89F4
    LDA SndChanFlags,X          ; 89F7
    AND #$06                    ; 89FA
    TAY                         ; 89FC
    LDA B1EB_95CC,Y             ; 89FD
    STA SndPtr                  ; 8A00
    INY                         ; 8A02
    LDA B1EB_95CC,Y             ; 8A03
    STA SndPtr+1                ; 8A06
    JMP (SndPtr)                ; 8A08
B1EB_8A0B:
    RTS                         ; 8A0B
B1EB_8A0C:
    LDA SndNotePeriodLo,X       ; 8A0C
    STA SndPeriod               ; 8A0F
    LDA SndNotePeriodHi,X       ; 8A11
    STA SndPeriod+1             ; 8A14
    JSR StorePeriodHistory      ; 8A16
    JMP B1EB_89D4               ; 8A19
B1EB_8A1C:
    INC SndTriangleTick         ; 8A1C
    LDA SndTriangleTick         ; 8A1F
    AND #$40                    ; 8A22
    BNE B1EB_8A47               ; 8A24
    LDA SndTriangleTick         ; 8A26
    AND #$0F                    ; 8A29
    BNE B1EB_8A47               ; 8A2B
    LDA SndNoteLevel,X          ; 8A2D
    BEQ B1EB_8A47               ; 8A30
    CMP #$80                    ; 8A32
    BCS B1EB_8A47               ; 8A34
    LDA SndTriLinear            ; 8A36
    SEC                         ; 8A39
    SBC #$40                    ; 8A3A
    BCC B1EB_8A47               ; 8A3C
    STA SndTriLinear            ; 8A3E
; data region $3D6A41-$3D6A46 (code): code that decoded code at $8A3E (bank 1EB) branches, falls or calls into; not decoded by disasm.py
    STA TRI_LINEAR              ; 8A41
    JSR SoundDelay              ; 8A44
B1EB_8A47:
    RTS                         ; 8A47
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA SndVolEnvelope,X        ; 8A48
    ASL A                       ; 8A4B
    TAY                         ; 8A4C
    LDA B1EB_9644,Y             ; 8A4D
    STA SndPtr                  ; 8A50
    INY                         ; 8A52
    LDA B1EB_9644,Y             ; 8A53
    STA SndPtr+1                ; 8A56
B1EB_8A58:
    LDA SndVolEnvStep,X         ; 8A58
    TAY                         ; 8A5B
    LDA (SndPtr),Y              ; 8A5C
    CMP #$FB                    ; 8A5E
    BCS B1EB_8ABD               ; 8A60
    CMP #$10                    ; 8A62
    BCC B1EB_8A6D               ; 8A64
    LSR A                       ; 8A66
    LSR A                       ; 8A67
    LSR A                       ; 8A68
    LSR A                       ; 8A69
    STA SndVolEnvDelay,X        ; 8A6A
B1EB_8A6D:
    INC SndVolEnvStep,X         ; 8A6D
    LDA (SndPtr),Y              ; 8A70
    AND #$0F                    ; 8A72
    BEQ SetChannelVolume        ; 8A74
    SEC                         ; 8A76
    SBC SndVolumeDrop,X         ; 8A77
    BCC B1EB_8A80               ; 8A7A
    BEQ B1EB_8A80               ; 8A7C
    BNE SetChannelVolume        ; 8A7E
B1EB_8A80:
    LDA #$01                    ; 8A80
SetChannelVolume:
; A to the channel volume $0C6D,X, then RefreshChannelVolume
    STA SndChanVolume,X         ; 8A82
RefreshChannelVolume:
; volume $0C6D,X limited by $0C7F,X, ORed with the duty $0C79,X and written to SQ1_VOL+X
    ORA SndChanVolume,X         ; 8A85
    BEQ B1EB_8A92               ; 8A88
    SEC                         ; 8A8A
    SBC SndVolumeLimit,X        ; 8A8B
    BCC B1EB_8AAF               ; 8A8E
    BEQ B1EB_8AAF               ; 8A90
B1EB_8A92:
    STA SndPtr                  ; 8A92
    LDA SndChanMode,X           ; 8A94
    AND #$20                    ; 8A97
    BNE B1EB_8AB3               ; 8A99
    LDA SndPtr                  ; 8A9B
    ORA SndChanDuty,X           ; 8A9D
B1EB_8AA0:
    JSR GetChannelApuOffset     ; 8AA0
    BCS B1EB_8AAB               ; 8AA3
    STA SQ1_VOL,X               ; 8AA5
    JSR SoundDelay              ; 8AA8
B1EB_8AAB:
    LDX SndCurChannel           ; 8AAB
    RTS                         ; 8AAE
B1EB_8AAF:
    LDA #$01                    ; 8AAF
    BNE B1EB_8A92               ; 8AB1
B1EB_8AB3:
    LDA SndAltDuty,X            ; 8AB3
    AND #$F0                    ; 8AB6
    ORA SndPtr                  ; 8AB8
    JMP B1EB_8AA0               ; 8ABA
B1EB_8ABD:
    CMP #$FE                    ; 8ABD
    BEQ B1EB_8ACF               ; 8ABF
    BCS B1EB_8B42               ; 8AC1
    INC SndVolEnvStep,X         ; 8AC3
    LDA SndVolEnvStep,X         ; 8AC6
    STA SndVolEnvLoopStep,X     ; 8AC9
    JMP B1EB_8A58               ; 8ACC
B1EB_8ACF:
    INY                         ; 8ACF
    INC SndVolEnvLoopCount,X    ; 8AD0
    LDA (SndPtr),Y              ; 8AD3
    CMP SndVolEnvLoopCount,X    ; 8AD5
    BNE B1EB_8AEB               ; 8AD8
    LDA #$00                    ; 8ADA
    STA SndVolEnvLoopCount,X    ; 8ADC
    STA SndVolEnvLoopStep,X     ; 8ADF
    INC SndVolEnvStep,X         ; 8AE2
    INC SndVolEnvStep,X         ; 8AE5
    JMP B1EB_8A58               ; 8AE8
B1EB_8AEB:
    LDA SndVolEnvLoopStep,X     ; 8AEB
    STA SndVolEnvStep,X         ; 8AEE
    JMP B1EB_8A58               ; 8AF1
B1EB_8AF4:
; data region $3D6AF4-$3D6B07 (code): sound driver code, reached from the jump tables at $95CC, $95D4, $95E0, $91F2 or from decoded driver code by branches and calls
    DEC SndVolEnvStep,X         ; 8AF4
    BMI B1EB_8B42               ; 8AF7
    DEC SndChanVolume,X         ; 8AF9
    BMI B1EB_8B04               ; 8AFC
    LDA SndChanVolume,X         ; 8AFE
    JMP SetChannelVolume        ; 8B01
B1EB_8B04:
    INC SndChanVolume,X         ; 8B04
    RTS                         ; 8B07
B1EB_8B08:
    LDA SndChanFlags,X          ; 8B08
    AND #$02                    ; 8B0B
    BNE B1EB_8B59               ; 8B0D
CheckNoteRelease:
; once the time left $0C13,X falls below $0CB3,X, sets the release bits in $0C25,X
    LDA SndChanFlags,X          ; 8B0F
    AND #$06                    ; 8B12
    CMP #$06                    ; 8B14
    BEQ B1EB_8B4C               ; 8B16
    LDA SndNoteTimer,X          ; 8B18
    CMP SndReleaseTime,X        ; 8B1B
    BCS B1EB_8B4C               ; 8B1E
    LDA SndChanFlags,X          ; 8B20
    ORA #$06                    ; 8B23
    STA SndChanFlags,X          ; 8B25
    LDA SndAltDuty,X            ; 8B28
    AND #$0C                    ; 8B2B
    BNE B1EB_8B4D               ; 8B2D
    JMP SetAltDutyFlagFromBit1  ; 8B2F
SetAltDutyFlagFromBit1:
; sets $0C84,X bit 5 when bit 1 of $0CCB,X is set
    LDA SndAltDuty,X            ; 8B32
    AND #$02                    ; 8B35
    BEQ B1EB_8B41               ; 8B37
    LDA SndChanMode,X           ; 8B39
    ORA #$20                    ; 8B3C
    STA SndChanMode,X           ; 8B3E
B1EB_8B41:
    RTS                         ; 8B41
B1EB_8B42:
    LDA SndChanFlags,X          ; 8B42
    ORA #$04                    ; 8B45
    AND #$FD                    ; 8B47
    STA SndChanFlags,X          ; 8B49
B1EB_8B4C:
    RTS                         ; 8B4C
B1EB_8B4D:
    LSR A                       ; 8B4D
    LSR A                       ; 8B4E
    STA SndPtr                  ; 8B4F
    JSR SetAltDutyFlagFromBit1  ; 8B51
    LDA SndPtr                  ; 8B54
    JMP SetChannelVolume        ; 8B56
B1EB_8B59:
    LDA SndEchoMode,X           ; 8B59
    BMI B1EB_8B88               ; 8B5C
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
    BNE B1EB_8B7A               ; 8B76
    ORA #$04                    ; 8B78
B1EB_8B7A:
    TAY                         ; 8B7A
    LDA SndPeriodHistLo,Y       ; 8B7B
    STA SndPeriod               ; 8B7E
    LDA SndPeriodHistHi,Y       ; 8B80
    STA SndPeriod+1             ; 8B83
    JSR WriteChannelPeriodRegs  ; 8B85
B1EB_8B88:
    LDA SndAltDuty,X            ; 8B88
    AND #$0C                    ; 8B8B
    BNE B1EB_8B4C               ; 8B8D
    LDA SndVolEnvelope,X        ; 8B8F
    BMI B1EB_8BB9               ; 8B92
    LDA SndVolEnvStep,X         ; 8B94
    BMI B1EB_8BB9               ; 8B97
    DEC SndFadeTimer,X          ; 8B99
    BEQ B1EB_8BA1               ; 8B9C
    JMP StartVolumeEnvelope     ; 8B9E
B1EB_8BA1:
    INC SndVolumeDrop,X         ; 8BA1
    LDA SndVolumeDrop,X         ; 8BA4
    CMP #$10                    ; 8BA7
    BCC B1EB_8BB0               ; 8BA9
    LDA #$0F                    ; 8BAB
    STA SndVolumeDrop,X         ; 8BAD
B1EB_8BB0:
    LDA SndFadeRate,X           ; 8BB0
    STA SndFadeTimer,X          ; 8BB3
    JMP StartVolumeEnvelope     ; 8BB6
B1EB_8BB9:
    DEC SndFadeTimer,X          ; 8BB9
    BNE B1EB_8B4C               ; 8BBC
    LDA SndFadeRate,X           ; 8BBE
    STA SndFadeTimer,X          ; 8BC1
    DEC SndChanVolume,X         ; 8BC4
    BMI B1EB_8BD2               ; 8BC7
    LDA #$01                    ; 8BC9
    CMP SndChanVolume,X         ; 8BCB
    BEQ B1EB_8BD2               ; 8BCE
    BCS B1EB_8BD8               ; 8BD0
B1EB_8BD2:
    LDA SndChanVolume,X         ; 8BD2
    JMP RefreshChannelVolume    ; 8BD5
B1EB_8BD8:
    INC SndChanVolume,X         ; 8BD8
    RTS                         ; 8BDB
UpdatePitchEnvelope:
; pitch envelope $0CC3,X (table $9644) at step $0CC5,X, scaled by $0CC1,X (ScalePitchStep), added to or subtracted from the period $0CA3/$0CA6,X
    LDA SndPitchEnvelope,X      ; 8BDC
    ASL A                       ; 8BDF
    TAY                         ; 8BE0
    LDA B1EB_9644,Y             ; 8BE1
    STA SndPtr                  ; 8BE4
    INY                         ; 8BE6
    LDA B1EB_9644,Y             ; 8BE7
    STA SndPtr+1                ; 8BEA
    LDA SndPitchEnvStep,X       ; 8BEC
    TAY                         ; 8BEF
    LDA (SndPtr),Y              ; 8BF0
    CMP #$FB                    ; 8BF2
    BCS B1EB_8C68               ; 8BF4
    CMP #$10                    ; 8BF6
    BCC B1EB_8C01               ; 8BF8
    LSR A                       ; 8BFA
    LSR A                       ; 8BFB
    LSR A                       ; 8BFC
    LSR A                       ; 8BFD
    STA SndPitchEnvDelay,X      ; 8BFE
B1EB_8C01:
    INC SndPitchEnvStep,X       ; 8C01
    LDA (SndPtr),Y              ; 8C04
    AND #$0F                    ; 8C06
    STA SndPtr                  ; 8C08
    CMP #$08                    ; 8C0A
    BCS B1EB_8C15               ; 8C0C
    JSR ScalePitchStep          ; 8C0E
    JSR AddPitchStep            ; 8C11
    RTS                         ; 8C14
B1EB_8C15:
    LDA #$10                    ; 8C15
    SEC                         ; 8C17
    SBC SndPtr                  ; 8C18
    STA SndPtr                  ; 8C1A
    JSR ScalePitchStep          ; 8C1C
    JSR SubtractPitchStep       ; 8C1F
    RTS                         ; 8C22
ScalePitchStep:
; $94 = $94 times $0CC1,X
    LDA SndPitchEnvScale,X      ; 8C23
    TAX                         ; 8C26
    LDA SndPtr                  ; 8C27
B1EB_8C29:
    DEX                         ; 8C29
    BEQ B1EB_8C32               ; 8C2A
    CLC                         ; 8C2C
    ADC SndPtr                  ; 8C2D
    JMP B1EB_8C29               ; 8C2F
B1EB_8C32:
    LDX SndCurChannel           ; 8C32
    STA SndPtr                  ; 8C35
    RTS                         ; 8C37
AddPitchStep:
; $9E/$9F = period $0CA3/$0CA6,X + A
    CLC                         ; 8C38
    ADC SndNotePeriodLo,X       ; 8C39
    STA SndPeriod               ; 8C3C
    BCC B1EB_8C48               ; 8C3E
    LDA SndNotePeriodHi,X       ; 8C40
    STA SndPeriod+1             ; 8C43
    INC SndPeriod+1             ; 8C45
    RTS                         ; 8C47
B1EB_8C48:
    LDA SndNotePeriodHi,X       ; 8C48
    STA SndPeriod+1             ; 8C4B
    RTS                         ; 8C4D
SubtractPitchStep:
; $9E/$9F = period $0CA3/$0CA6,X - $94
    LDA SndNotePeriodLo,X       ; 8C4E
    SEC                         ; 8C51
    SBC SndPtr                  ; 8C52
    BCS B1EB_8C60               ; 8C54
    STA SndPeriod               ; 8C56
    LDA SndNotePeriodHi,X       ; 8C58
    STA SndPeriod+1             ; 8C5B
    DEC SndPeriod+1             ; 8C5D
    RTS                         ; 8C5F
B1EB_8C60:
    STA SndPeriod               ; 8C60
    LDA SndNotePeriodHi,X       ; 8C62
    STA SndPeriod+1             ; 8C65
    RTS                         ; 8C67
B1EB_8C68:
    CMP #$FE                    ; 8C68
    BEQ B1EB_8C7A               ; 8C6A
    BCS B1EB_8C9F               ; 8C6C
    INC SndPitchEnvStep,X       ; 8C6E
    LDA SndPitchEnvStep,X       ; 8C71
    STA SndPitchEnvLoopStep,X   ; 8C74
    JMP UpdatePitchEnvelope     ; 8C77
B1EB_8C7A:
    INY                         ; 8C7A
    INC SndPitchEnvLoopCount,X  ; 8C7B
    LDA (SndPtr),Y              ; 8C7E
    CMP SndPitchEnvLoopCount,X  ; 8C80
    BNE B1EB_8C96               ; 8C83
    LDA #$00                    ; 8C85
    STA SndPitchEnvLoopCount,X  ; 8C87
    STA SndPitchEnvLoopStep,X   ; 8C8A
    INC SndPitchEnvStep,X       ; 8C8D
    INC SndPitchEnvStep,X       ; 8C90
    JMP UpdatePitchEnvelope     ; 8C93
B1EB_8C96:
    LDA SndPitchEnvLoopStep,X   ; 8C96
    STA SndPitchEnvStep,X       ; 8C99
    JMP UpdatePitchEnvelope     ; 8C9C
B1EB_8C9F:
    LDA #$FF                    ; 8C9F
    STA SndPitchEnvDelay,X      ; 8CA1
    RTS                         ; 8CA4
ReadChannelCommands:
; channel flags $0C25,X bit 0 picks ParseCommandsFormat1 or ParseCommandsFormat0; data at ($92),Y
    LSR A                       ; 8CA5
    BCC ParseCommandsFormat0    ; 8CA6
    JMP ParseCommandsFormat1    ; 8CA8
ParseCommandsFormat0:
; channel data with $0C25 bit 0 clear: $C0-$FF commands through the pointer table at $95E0, other bytes are notes (StartChannelNote)
    LDA SndCurChannel           ; 8CAB
    CMP #$03                    ; 8CAE
    BEQ B1EB_8CD8               ; 8CB0
    LDA (SndStreamPtr),Y        ; 8CB2
    AND #$F0                    ; 8CB4
    CMP #$C0                    ; 8CB6
    BCS B1EB_8CBD               ; 8CB8
    JMP StartChannelNote        ; 8CBA
B1EB_8CBD:
    AND #$30                    ; 8CBD
    LSR A                       ; 8CBF
    LSR A                       ; 8CC0
    LSR A                       ; 8CC1
    TAX                         ; 8CC2
    LDA B1EB_95E0,X             ; 8CC3
    STA SndPtr                  ; 8CC6
    INX                         ; 8CC8
    LDA B1EB_95E0,X             ; 8CC9
    STA SndPtr+1                ; 8CCC
    LDX SndCurChannel           ; 8CCE
    LDA (SndStreamPtr),Y        ; 8CD1
    AND #$0F                    ; 8CD3
    JMP (SndPtr)                ; 8CD5
B1EB_8CD8:
    LDA (SndStreamPtr),Y        ; 8CD8
    AND #$F0                    ; 8CDA
    CMP #$F0                    ; 8CDC
    BNE B1EB_8CEE               ; 8CDE
    LDA (SndStreamPtr),Y        ; 8CE0
    AND #$0F                    ; 8CE2
    CMP #$0B                    ; 8CE4
    BCS B1EB_8CEB               ; 8CE6
    JMP SetNoteLengthFromStream ; 8CE8
B1EB_8CEB:
    JMP RunChannelFlowCommand   ; 8CEB
B1EB_8CEE:
    CMP #$E0                    ; 8CEE
    BEQ B1EB_8D34               ; 8CF0
    CMP #$D0                    ; 8CF2
    BEQ B1EB_8CF9               ; 8CF4
    JMP SetNoteLengthFromStream ; 8CF6
B1EB_8CF9:
    LDA (SndStreamPtr),Y        ; 8CF9
    AND #$0F                    ; 8CFB
    STA SndChanTempo,X          ; 8CFD
    LDA SndChanFlags,X          ; 8D00
    AND #$7F                    ; 8D03
    STA SndChanFlags,X          ; 8D05
    INY                         ; 8D08
    JMP B1EB_8CD8               ; 8D09
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA (SndStreamPtr),Y        ; 8D0C
    LSR A                       ; 8D0E
    .byte $4A
; data region $3D6D10-$3D6D33 (code): code that decoded code at $8D0E (bank 1EB) branches, falls or calls into; not decoded by disasm.py
    LSR A                       ; 8D10
    LSR A                       ; 8D11
    CMP #$0F                    ; 8D12
    BNE B1EB_8D1C               ; 8D14
    LDA #$0F                    ; 8D16
    STA SND_CHN                 ; 8D18
    RTS                         ; 8D1B
B1EB_8D1C:
    CMP #$0C                    ; 8D1C
    BNE B1EB_8D21               ; 8D1E
    RTS                         ; 8D20
B1EB_8D21:
    TAX                         ; 8D21
    LDA SndChanFlags+3          ; 8D22
    BMI B1EB_8D5F               ; 8D25
    LDA B1EB_95BA,X             ; 8D27
    LDX SndCurChannel           ; 8D2A
    CMP #$37                    ; 8D2D
    BCS PlayDmcSample           ; 8D2F
    JMP PlayDrumSound           ; 8D31
B1EB_8D34:
    LDA SndChanFlags,X          ; 8D34
    ORA #$80                    ; 8D37
    STA SndChanFlags,X          ; 8D39
    LDA (SndStreamPtr),Y        ; 8D3C
    AND #$0F                    ; 8D3E
    CMP #$04                    ; 8D40
    BNE B1EB_8D4D               ; 8D42
    LDA #$03                    ; 8D44
    STA SndDrumKitOffset        ; 8D46
B1EB_8D49:
    INY                         ; 8D49
    JMP B1EB_8CD8               ; 8D4A
B1EB_8D4D:
    CMP #$03                    ; 8D4D
    BNE B1EB_8D56               ; 8D4F
    LDA #$0F                    ; 8D51
    STA SndDrumKitOffset        ; 8D53
B1EB_8D56:
    BNE B1EB_8D49               ; 8D56
    LDA #$1B                    ; 8D58
    STA SndDrumKitOffset        ; 8D5A
    BNE B1EB_8D49               ; 8D5D
B1EB_8D5F:
    TXA                         ; 8D5F
    CLC                         ; 8D60
    ADC SndDrumKitOffset        ; 8D61
    BNE B1EB_8D6F               ; 8D64
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8D66
    SBC #$35                    ; 8D67
    STA SndCurSound             ; 8D69
    LDA SndCurSound             ; 8D6C
B1EB_8D6F:
    ASL A                       ; 8D6F
    ASL A                       ; 8D70
    TAX                         ; 8D71
    LDA #$0F                    ; 8D72
    STA SND_CHN                 ; 8D74
    LDA B1EB_980E,X             ; 8D77
    STA DMC_FREQ                ; 8D7A
    LDA B1EB_980F,X             ; 8D7D
    STA DMC_RAW                 ; 8D80
    LDA B1EB_9810,X             ; 8D83
    STA DMC_START               ; 8D86
    LDA B1EB_9811,X             ; 8D89
    STA DMC_LEN                 ; 8D8C
    LDA #$1F                    ; 8D8F
    STA SND_CHN                 ; 8D91
    LDX #$03                    ; 8D94
    RTS                         ; 8D96
ParseCommandsFormat1:
; channel data with $0C25 bit 0 set: $F0-$FA notes, $FB-$FF flow commands (RunChannelFlowCommand), high nibble 0 sets length/duty/sweep
    LDA (SndStreamPtr),Y        ; 8D97
    CMP #$E6                    ; 8D99
    BCS B1EB_8DA0               ; 8D9B
    JMP B1EB_8DB5               ; 8D9D
B1EB_8DA0:
    CMP #$F0                    ; 8DA0
    BCC B1EB_8DB1               ; 8DA2
    AND #$0F                    ; 8DA4
    CMP #$0B                    ; 8DA6
    BCC B1EB_8DAD               ; 8DA8
    JMP RunChannelFlowCommand   ; 8DAA
B1EB_8DAD:
    LDA (SndStreamPtr),Y        ; 8DAD
    BNE B1EB_8DB5               ; 8DAF
B1EB_8DB1:
    CPX #$05                    ; 8DB1
    BEQ B1EB_8DB5               ; 8DB3
B1EB_8DB5:
    AND #$F0                    ; 8DB5
    CMP #$00                    ; 8DB7
    BNE B1EB_8E2E               ; 8DB9
    LDA (SndStreamPtr),Y        ; 8DBB
    AND #$0F                    ; 8DBD
    BNE B1EB_8DC4               ; 8DBF
    JMP B1EB_8E2E               ; 8DC1
B1EB_8DC4:
    STA SndChanTempo,X          ; 8DC4
    LDA SndChanFlags,X          ; 8DC7
    AND #$F9                    ; 8DCA
    STA SndChanFlags,X          ; 8DCC
    INY                         ; 8DCF
    LDA (SndStreamPtr),Y        ; 8DD0
    CPX #$02                    ; 8DD2
    BEQ B1EB_8E1C               ; 8DD4
    CPX #$05                    ; 8DD6
    BNE B1EB_8DE2               ; 8DD8
    LDA #$30                    ; 8DDA
    STA SndChanDuty,X           ; 8DDC
    JMP B1EB_8E26               ; 8DDF
B1EB_8DE2:
    STA SndChanDuty,X           ; 8DE2
    INY                         ; 8DE5
    LDA (SndStreamPtr),Y        ; 8DE6
    CMP #$88                    ; 8DE8
    BEQ B1EB_8E0F               ; 8DEA
    LDA SndChanFlags,X          ; 8DEC
    ORA #$80                    ; 8DEF
    STA SndChanFlags,X          ; 8DF1
    LDA (SndStreamPtr),Y        ; 8DF4
B1EB_8DF6:
    CPX #$04                    ; 8DF6
    BNE B1EB_8DFD               ; 8DF8
    STA SndSweepCh4             ; 8DFA
B1EB_8DFD:
    JSR GetChannelApuOffset     ; 8DFD
    BCS B1EB_8E08               ; 8E00
    STA SQ1_SWEEP,X             ; 8E02
    JSR SoundDelay              ; 8E05
B1EB_8E08:
    LDX SndCurChannel           ; 8E08
    INY                         ; 8E0B
B1EB_8E0C:
    JMP ParseCommandsFormat1    ; 8E0C
B1EB_8E0F:
    LDA SndChanFlags,X          ; 8E0F
    AND #$7F                    ; 8E12
    STA SndChanFlags,X          ; 8E14
    LDA #$7F                    ; 8E17
    JMP B1EB_8DF6               ; 8E19
B1EB_8E1C:
    STA TRI_LINEAR              ; 8E1C
    JSR SoundDelay              ; 8E1F
    INY                         ; 8E22
    JMP ParseCommandsFormat1    ; 8E23
B1EB_8E26:
    CMP #$00                    ; 8E26
    BNE B1EB_8E0C               ; 8E28
    INY                         ; 8E2A
    JMP ParseCommandsFormat1    ; 8E2B
B1EB_8E2E:
    CPX #$05                    ; 8E2E
    BNE B1EB_8E39               ; 8E30
    LDA (SndStreamPtr),Y        ; 8E32
    CMP #$10                    ; 8E34
    BNE B1EB_8E39               ; 8E36
    INY                         ; 8E38
B1EB_8E39:
    LDA SndChanTempo,X          ; 8E39
    STA SndNoteTimer,X          ; 8E3C
    LDA (SndStreamPtr),Y        ; 8E3F
    CPX #$02                    ; 8E41
    BEQ B1EB_8E68               ; 8E43
    LSR A                       ; 8E45
    LSR A                       ; 8E46
    LSR A                       ; 8E47
    LSR A                       ; 8E48
    STA SndNoteLevel,X          ; 8E49
    CPX #$05                    ; 8E4C
    BEQ B1EB_8E5A               ; 8E4E
    LDA SndChanDuty,X           ; 8E50
    AND #$10                    ; 8E53
    BEQ B1EB_8E84               ; 8E55
    LDA SndNoteLevel,X          ; 8E57
B1EB_8E5A:
    ORA SndChanDuty,X           ; 8E5A
B1EB_8E5D:
    JSR GetChannelApuOffset     ; 8E5D
    BCS B1EB_8E68               ; 8E60
    STA SQ1_VOL,X               ; 8E62
    JSR SoundDelay              ; 8E65
B1EB_8E68:
    LDX SndCurChannel           ; 8E68
    LDA (SndStreamPtr),Y        ; 8E6B
    AND #$0F                    ; 8E6D
    CPX #$05                    ; 8E6F
    BEQ B1EB_8E7C               ; 8E71
    STA SndPeriod+1             ; 8E73
    LDA (SndStreamPtr),Y        ; 8E75
    BEQ B1EB_8E7C               ; 8E77
    INY                         ; 8E79
    LDA (SndStreamPtr),Y        ; 8E7A
B1EB_8E7C:
    STA SndPeriod               ; 8E7C
    JSR WriteChannelPeriod      ; 8E7E
    JMP SaveChannelReadPointer  ; 8E81
B1EB_8E84:
    LDA SndChanDuty,X           ; 8E84
    JMP B1EB_8E5D               ; 8E87
StartTriangleNote:
; triangle (channel 2) note: linear counter from $0C75 and the command's low nibble
    LDA (SndStreamPtr),Y        ; 8E8A
    AND #$0F                    ; 8E8C
    TAX                         ; 8E8E
    INX                         ; 8E8F
    LDA #$00                    ; 8E90
    STA SndTriangleTick         ; 8E92
    LDA SndNoteLevel+2          ; 8E95
    STA SndPtr                  ; 8E98
    BEQ B1EB_8EB3               ; 8E9A
    CMP #$80                    ; 8E9C
    BCS B1EB_8ECA               ; 8E9E
    INC SndPtr                  ; 8EA0
    LDA SndPtr                  ; 8EA2
B1EB_8EA4:
    DEX                         ; 8EA4
    BEQ B1EB_8EAF               ; 8EA5
    CLC                         ; 8EA7
    ADC SndPtr                  ; 8EA8
    BCS B1EB_8EB3               ; 8EAA
    JMP B1EB_8EA4               ; 8EAC
B1EB_8EAF:
    CMP #$80                    ; 8EAF
    BCC B1EB_8EB5               ; 8EB1
B1EB_8EB3:
    LDA #$90                    ; 8EB3
B1EB_8EB5:
    STA TRI_LINEAR              ; 8EB5
    JSR SoundDelay              ; 8EB8
    STA SndTriLinear            ; 8EBB
    LDX SndCurChannel           ; 8EBE
    LDA SndChanMode,X           ; 8EC1
    BPL B1EB_8EC7               ; 8EC4
    RTS                         ; 8EC6
B1EB_8EC7:
    JMP SetNotePeriod           ; 8EC7
B1EB_8ECA:
    SEC                         ; 8ECA
    SBC #$80                    ; 8ECB
    JMP B1EB_8EB5               ; 8ECD
B1EB_8ED0:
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
    JMP SetNotePeriod           ; 8EF5
SetAltDutyFlagFromBit0:
; $0C84,X bit 5 = bit 0 of $0CCB,X
    LDA SndChanMode,X           ; 8EF8
    AND #$DF                    ; 8EFB
    STA SndChanMode,X           ; 8EFD
    LDA SndAltDuty,X            ; 8F00
    LSR A                       ; 8F03
    BCC B1EB_8F0E               ; 8F04
    LDA SndChanMode,X           ; 8F06
    ORA #$20                    ; 8F09
    STA SndChanMode,X           ; 8F0B
B1EB_8F0E:
    RTS                         ; 8F0E
B1EB_8F0F:
    AND #$7F                    ; 8F0F
    STA SndScratch              ; 8F11
    TXA                         ; 8F13
    SEC                         ; 8F14
    SBC SndScratch              ; 8F15
    BCS B1EB_8F81               ; 8F17
    SEC                         ; 8F19
    SBC #$E8                    ; 8F1A
    TAX                         ; 8F1C
    LDA B1EB_95E8,X             ; 8F1D
    STA SndPeriod               ; 8F20
    INX                         ; 8F22
    LDA B1EB_95E8,X             ; 8F23
    STA SndPeriod+1             ; 8F26
    JMP B1EB_8F8D               ; 8F28
StartChannelNote:
; note command: length (SetNoteLengthFromStream), envelopes reset, then SetNotePeriod; channel 2 goes to StartTriangleNote
    JSR SetNoteLengthFromStream ; 8F2B
    CPX #$02                    ; 8F2E
    BNE B1EB_8F35               ; 8F30
    JMP StartTriangleNote       ; 8F32
B1EB_8F35:
    JSR SetAltDutyFlagFromBit0  ; 8F35
    LDA SndVolEnvelope,X        ; 8F38
    BMI B1EB_8ED0               ; 8F3B
    LDA #$00                    ; 8F3D
    STA SndVolumeDrop,X         ; 8F3F
    STA SndVolEnvStep,X         ; 8F42
    STA SndVolEnvLoopStep,X     ; 8F45
    STA SndVolEnvLoopCount,X    ; 8F48
    STA SndVolEnvDelay,X        ; 8F4B
    INC SndVolEnvDelay,X        ; 8F4E
    STY SndScratch              ; 8F51
    JSR StartVolumeEnvelope     ; 8F53
    LDY SndScratch              ; 8F56
    LDA SndChanFlags,X          ; 8F58
    AND #$B9                    ; 8F5B
    STA SndChanFlags,X          ; 8F5D
    LDA SndChanMode,X           ; 8F60
    AND #$DF                    ; 8F63
    STA SndChanMode,X           ; 8F65
SetNotePeriod:
; period from the note table (high nibble of the command, transposed by $0CA0,X) to $0CA3/$0CA6,X and the APU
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
    BEQ B1EB_8F82               ; 8F78
    BMI B1EB_8F0F               ; 8F7A
    TXA                         ; 8F7C
    CLC                         ; 8F7D
    ADC SndTranspose,Y          ; 8F7E
B1EB_8F81:
    TAX                         ; 8F81
B1EB_8F82:
    LDA B1EB_9600,X             ; 8F82
    STA SndPeriod               ; 8F85
    INX                         ; 8F87
    LDA B1EB_9600,X             ; 8F88
    STA SndPeriod+1             ; 8F8B
B1EB_8F8D:
    PLA                         ; 8F8D
    TAY                         ; 8F8E
    LDX SndCurChannel           ; 8F8F
    LDA SndOctave,X             ; 8F92
    TAX                         ; 8F95
B1EB_8F96:
    CPX #$05                    ; 8F96
    BEQ B1EB_8FA1               ; 8F98
    LSR SndPeriod+1             ; 8F9A
    ROR SndPeriod               ; 8F9C
    INX                         ; 8F9E
    BNE B1EB_8F96               ; 8F9F
B1EB_8FA1:
    LDX SndCurChannel           ; 8FA1
    LDA SndPeriod               ; 8FA4
    STA SndNotePeriodLo,X       ; 8FA6
    LDA SndPeriod+1             ; 8FA9
    STA SndNotePeriodHi,X       ; 8FAB
    CPX #$02                    ; 8FAE
    BEQ B1EB_8FCD               ; 8FB0
    LDA SndEchoMode,X           ; 8FB2
    BMI B1EB_8FBA               ; 8FB5
    JSR StorePeriodHistory      ; 8FB7
B1EB_8FBA:
    LDA SndChanMode,X           ; 8FBA
    AND #$10                    ; 8FBD
    BEQ B1EB_8FCD               ; 8FBF
    LDA SndPitchEnvDelaySet,X   ; 8FC1
    BNE B1EB_8FCD               ; 8FC4
    TYA                         ; 8FC6
    PHA                         ; 8FC7
    JSR UpdatePitchEnvelope     ; 8FC8
    PLA                         ; 8FCB
    TAY                         ; 8FCC
B1EB_8FCD:
    JSR WriteChannelPeriod      ; 8FCD
    JMP SaveChannelReadPointer  ; 8FD0
WriteChannelPeriod:
; period $9E/$9F plus ApplyPeriodOffset to the channel's SQ1_LO/SQ1_HI+X; skips the high byte when unchanged ($0C67,X)
    CPX #$05                    ; 8FD3
    BEQ WriteChannelPeriodRegs  ; 8FD5
    JSR ApplyPeriodOffset       ; 8FD7
    CPX #$02                    ; 8FDA
    BEQ WriteChannelPeriodRegs  ; 8FDC
    LDA SndChanMode,X           ; 8FDE
    AND #$10                    ; 8FE1
    BEQ B1EB_8FED               ; 8FE3
    LDA SndPitchEnvDelay,X      ; 8FE5
    CMP #$FF                    ; 8FE8
    BNE B1EB_8FED               ; 8FEA
    RTS                         ; 8FEC
B1EB_8FED:
    LDA SndPeriod+1             ; 8FED
    CMP SndPeriodHiLast,X       ; 8FEF
    BNE B1EB_9006               ; 8FF2
    LDA SndChanFlags,X          ; 8FF4
    AND #$81                    ; 8FF7
    CMP #$81                    ; 8FF9
    BEQ WriteChannelPeriodRegs  ; 8FFB
    LDA SndChanDuty,X           ; 8FFD
    AND #$10                    ; 9000
    BNE B1EB_9016               ; 9002
WriteChannelPeriodRegs:
; the second half of WriteChannelPeriod without the offset and the unchanged-high-byte test: $9F to $0C67,X and SQ1_HI+X, $9E to SQ1_LO+X
    LDA SndPeriod+1             ; 9004
B1EB_9006:
    STA SndPeriodHiLast,X       ; 9006
    ORA #$08                    ; 9009
    JSR GetChannelApuOffset     ; 900B
    BCS B1EB_9016               ; 900E
    STA SQ1_HI,X                ; 9010
    JSR SoundDelay              ; 9013
B1EB_9016:
    LDA SndPeriod               ; 9016
    LDX SndCurChannel           ; 9018
    CPX #$02                    ; 901B
    BCS B1EB_9022               ; 901D
    STA SndPeriodLoLast,X       ; 901F
B1EB_9022:
    JSR GetChannelApuOffset     ; 9022
    BCS B1EB_902D               ; 9025
    STA SQ1_LO,X                ; 9027
    JSR SoundDelay              ; 902A
B1EB_902D:
    LDX SndCurChannel           ; 902D
    RTS                         ; 9030
StorePeriodHistory:
; $9E/$9F into a 4-entry ring at $0CD3/$0CDB (index $0CCF,X; channel 1 uses the second half)
    STY SndPtr                  ; 9031
    LDA SndPeriodHistIndex,X    ; 9033
    CPX #$01                    ; 9036
    BNE B1EB_903C               ; 9038
    ORA #$04                    ; 903A
B1EB_903C:
    TAY                         ; 903C
    LDA SndPeriod+1             ; 903D
    STA SndPeriodHistHi,Y       ; 903F
    LDA SndPeriod               ; 9042
    STA SndPeriodHistLo,Y       ; 9044
    LDA SndEchoMode,X           ; 9047
    AND #$40                    ; 904A
    BEQ B1EB_9069               ; 904C
    LDA SndEchoMode,X           ; 904E
    AND #$BF                    ; 9051
    STA SndEchoMode,X           ; 9053
    LDA #$03                    ; 9056
    STA SndScratch              ; 9058
B1EB_905A:
    INY                         ; 905A
    LDA SndPeriod+1             ; 905B
    STA SndPeriodHistHi,Y       ; 905D
    LDA SndPeriod               ; 9060
    STA SndPeriodHistLo,Y       ; 9062
    DEC SndScratch              ; 9065
    BNE B1EB_905A               ; 9067
B1EB_9069:
    LDY SndPtr                  ; 9069
    INC SndPeriodHistIndex,X    ; 906B
    LDA SndPeriodHistIndex,X    ; 906E
    AND #$03                    ; 9071
    STA SndPeriodHistIndex,X    ; 9073
    RTS                         ; 9076
ApplyPeriodOffset:
; adds the channel's signed offset $0C98,X to the period $9E/$9F
    LDA SndPeriodOffset,X       ; 9077
    STA SndPtr                  ; 907A
    BEQ B1EB_908F               ; 907C
    BPL B1EB_9090               ; 907E
    AND #$7F                    ; 9080
    STA SndPtr                  ; 9082
    LDA SndPeriod               ; 9084
    CLC                         ; 9086
    ADC SndPtr                  ; 9087
    STA SndPeriod               ; 9089
    BCC B1EB_908F               ; 908B
    INC SndPeriod+1             ; 908D
B1EB_908F:
    RTS                         ; 908F
B1EB_9090:
    LDA SndPeriod               ; 9090
    SEC                         ; 9092
    SBC SndPtr                  ; 9093
    STA SndPeriod               ; 9095
    BCS B1EB_909B               ; 9097
    DEC SndPeriod+1             ; 9099
B1EB_909B:
    RTS                         ; 909B
B1EB_909C:
    JSR SaveChannelReadPointer  ; 909C
    DEY                         ; 909F
    JMP PlayDrumNote            ; 90A0
SetNoteLengthFromStream:
; low nibble of the data byte at ($92),Y times $0C1F,X -> note length $0C13,X (SetNoteLength)
    LDA (SndStreamPtr),Y        ; 90A3
    AND #$0F                    ; 90A5
SetNoteLength:
; note length $0C13,X = A times the channel tempo $0C1F,X; sets the release point $0CB3,X
    STA SndPtr                  ; 90A7
    BEQ B1EB_90B8               ; 90A9
    LDA SndChanTempo,X          ; 90AB
B1EB_90AE:
    CLC                         ; 90AE
    ADC SndChanTempo,X          ; 90AF
    DEC SndPtr                  ; 90B2
    BNE B1EB_90AE               ; 90B4
    BEQ B1EB_90BB               ; 90B6
B1EB_90B8:
    LDA SndChanTempo,X          ; 90B8
B1EB_90BB:
    STA SndNoteTimer,X          ; 90BB
    CPX #$02                    ; 90BE
    BCS B1EB_90DD               ; 90C0
    LDA SndChanMode,X           ; 90C2
    AND #$10                    ; 90C5
    BEQ B1EB_90DD               ; 90C7
    LDA SndPitchEnvDelaySet,X   ; 90C9
    STA SndPitchEnvDelay,X      ; 90CC
    INC SndPitchEnvDelay,X      ; 90CF
    LDA #$00                    ; 90D2
    STA SndPitchEnvStep,X       ; 90D4
    STA SndPitchEnvLoopCount,X  ; 90D7
    STA SndPitchEnvLoopStep,X   ; 90DA
B1EB_90DD:
    CPX #$02                    ; 90DD
    BEQ B1EB_90F3               ; 90DF
    CPX #$03                    ; 90E1
    BEQ B1EB_909C               ; 90E3
    LDA SndReleaseFraction,X    ; 90E5
    JSR ScaleNoteLength         ; 90E8
    STA SndReleaseTime,X        ; 90EB
    LDA #$01                    ; 90EE
    STA SndFadeTimer,X          ; 90F0
B1EB_90F3:
    RTS                         ; 90F3
ScaleNoteLength:
; length $0C13,X times the low nibble of A, divided by 16
    AND #$0F                    ; 90F4
    STA SndPtr                  ; 90F6
    LDA #$00                    ; 90F8
    STA SndScratch              ; 90FA
    STA SndScratch+1            ; 90FC
B1EB_90FE:
    DEC SndPtr                  ; 90FE
    BMI B1EB_9110               ; 9100
    CLC                         ; 9102
    LDA SndNoteTimer,X          ; 9103
    ADC SndScratch              ; 9106
    STA SndScratch              ; 9108
    BCC B1EB_90FE               ; 910A
    INC SndScratch+1            ; 910C
    BNE B1EB_90FE               ; 910E
B1EB_9110:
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
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 911F
    CPX #$00                    ; 9120
    BEQ B1EB_912B               ; 9122
B1EB_9124:
    CLC                         ; 9124
B1EB_9125:
    LDA B1EB_95C6,X             ; 9125
    TAX                         ; 9128
    PLA                         ; 9129
    RTS                         ; 912A
B1EB_912B:
    LDA SndChanSound+4          ; 912B
    BEQ B1EB_9124               ; 912E
    SEC                         ; 9130
    BNE B1EB_9125               ; 9131
B1EB_9133:
    JSR SetNoteLength           ; 9133
    LDA #$00                    ; 9136
    CPX #$02                    ; 9138
    BNE B1EB_9142               ; 913A
    JSR SilenceTriangle         ; 913C
    JMP B1EB_914F               ; 913F
B1EB_9142:
    LDA #$30                    ; 9142
    JSR GetChannelApuOffset     ; 9144
    BCS B1EB_914F               ; 9147
    STA SQ1_VOL,X               ; 9149
    JSR SoundDelay              ; 914C
B1EB_914F:
    LDX SndCurChannel           ; 914F
    LDA SndChanFlags,X          ; 9152
    ORA #$40                    ; 9155
    STA SndChanFlags,X          ; 9157
    JMP SaveChannelReadPointer  ; 915A
B1EB_915D:
    STA SndChanTempo,X          ; 915D
    INY                         ; 9160
    LDA (SndStreamPtr),Y        ; 9161
    CPX #$02                    ; 9163
    BEQ B1EB_91BC               ; 9165
    AND #$F0                    ; 9167
    STA SndChanDuty,X           ; 9169
    LDA (SndStreamPtr),Y        ; 916C
    AND #$0F                    ; 916E
    STA SndNoteLevel,X          ; 9170
    INY                         ; 9173
    LDA (SndStreamPtr),Y        ; 9174
    AND #$40                    ; 9176
    BNE B1EB_917F               ; 9178
    LDA (SndStreamPtr),Y        ; 917A
    JMP B1EB_918B               ; 917C
B1EB_917F:
    LDA SndChanMode,X           ; 917F
    ORA #$80                    ; 9182
    STA SndChanMode,X           ; 9184
    LDA (SndStreamPtr),Y        ; 9187
    AND #$BF                    ; 9189
B1EB_918B:
    STA SndVolEnvelope,X        ; 918B
    BPL B1EB_9194               ; 918E
    LDA #$00                    ; 9190
    BEQ B1EB_9197               ; 9192
B1EB_9194:
    LDA SndNoteLevel,X          ; 9194
B1EB_9197:
    STA SndVolumeLimit,X        ; 9197
    INY                         ; 919A
B1EB_919B:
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
    BNE B1EB_91B5               ; 91AE
    LDA #$01                    ; 91B0
    STA SndFadeRate,X           ; 91B2
B1EB_91B5:
    STA SndFadeTimer,X          ; 91B5
    INY                         ; 91B8
    JMP ParseCommandsFormat0    ; 91B9
B1EB_91BC:
    STA SndNoteLevel+2          ; 91BC
    INY                         ; 91BF
    JMP ParseCommandsFormat0    ; 91C0
B1EB_91C3:
    STA SndPtr                  ; 91C3
    LDA SndChanMode,X           ; 91C5
    AND #$7F                    ; 91C8
    STA SndChanMode,X           ; 91CA
    LDA SndPtr                  ; 91CD
    CMP #$06                    ; 91CF
    BCS B1EB_91DA               ; 91D1
    STA SndOctave,X             ; 91D3
    INY                         ; 91D6
    JMP ParseCommandsFormat0    ; 91D7
B1EB_91DA:
    AND #$0F                    ; 91DA
    SEC                         ; 91DC
    SBC #$06                    ; 91DD
    ASL A                       ; 91DF
    TAX                         ; 91E0
    LDA B1EB_91F2,X             ; 91E1
    STA SndPtr                  ; 91E4
    INX                         ; 91E6
    LDA B1EB_91F2,X             ; 91E7
    STA SndPtr+1                ; 91EA
    LDX SndCurChannel           ; 91EC
    JMP (SndPtr)                ; 91EF
B1EB_91F2:
; data region $3D71F2-$3D7205 (table): jump table of commands $E6-$EF, 10 words, read at $91E1 with (low nibble - 6) * 2
    .addr B1EB_9206             ; 91F2
    .addr B1EB_921D             ; 91F4
    .addr B1EB_922F             ; 91F6
    .addr B1EB_9233             ; 91F8
    .addr B1EB_9265             ; 91FA
    .addr B1EB_9278             ; 91FC
    .byte $C8,$92,$F8,$92,$05,$93,$F8,$92
B1EB_9206:
; data region $3D7206-$3D7232 (code): sound driver code, reached from the jump tables at $95CC, $95D4, $95E0, $91F2 or from decoded driver code by branches and calls
    INY                         ; 9206
    LDA (SndStreamPtr),Y        ; 9207
    STA SndChanTempo,X          ; 9209
    LDA SndChanMode,X           ; 920C
    BPL B1EB_9219               ; 920F
    LDA SndChanTempo,X          ; 9211
    AND #$0F                    ; 9214
    STA SndChanTempo,X          ; 9216
B1EB_9219:
    INY                         ; 9219
    JMP ParseCommandsFormat0    ; 921A
B1EB_921D:
    INY                         ; 921D
    LDA (SndStreamPtr),Y        ; 921E
    STA SndVolEnvelope,X        ; 9220
    LDA SndChanMode,X           ; 9223
    AND #$7F                    ; 9226
    STA SndChanMode,X           ; 9228
    INY                         ; 922B
    JMP ParseCommandsFormat0    ; 922C
B1EB_922F:
    INY                         ; 922F
    JMP B1EB_919B               ; 9230
B1EB_9233:
    INY                         ; 9233
    LDA (SndStreamPtr),Y        ; 9234
    BEQ B1EB_924D               ; 9236
    AND #$0F                    ; 9238
    BEQ B1EB_925D               ; 923A
    LDA (SndStreamPtr),Y        ; 923C
    STA SndAltDuty,X            ; 923E
    LDA SndChanMode,X           ; 9241
    ORA #$20                    ; 9244
    STA SndChanMode,X           ; 9246
B1EB_9249:
    INY                         ; 9249
    JMP ParseCommandsFormat0    ; 924A
B1EB_924D:
    LDA SndChanMode,X           ; 924D
    AND #$DF                    ; 9250
    STA SndChanMode,X           ; 9252
    LDA #$00                    ; 9255
    STA SndAltDuty,X            ; 9257
    JMP B1EB_9249               ; 925A
B1EB_925D:
    LDA (SndStreamPtr),Y        ; 925D
    STA SndChanDuty,X           ; 925F
    JMP B1EB_9249               ; 9262
B1EB_9265:
    INY                         ; 9265
    LDA (SndStreamPtr),Y        ; 9266
    BMI B1EB_9272               ; 9268
    ASL A                       ; 926A
B1EB_926B:
    STA SndTranspose,X          ; 926B
    INY                         ; 926E
    JMP ParseCommandsFormat0    ; 926F
B1EB_9272:
    ASL A                       ; 9272
    ORA #$80                    ; 9273
    JMP B1EB_926B               ; 9275
B1EB_9278:
; data region $3D7278-$3D7313 (code): sound driver code, reached from the jump tables at $95CC, $95D4, $95E0, $91F2 or from decoded driver code by branches and calls
    INY                         ; 9278
    LDA (SndStreamPtr),Y        ; 9279
    BEQ B1EB_92BC               ; 927B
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
    BEQ B1EB_92AE               ; 9296
    STA SndPtr                  ; 9298
    DEC SndPtr                  ; 929A
    BEQ B1EB_92AB               ; 929C
    LDA SndChanTempo,X          ; 929E
    CLC                         ; 92A1
B1EB_92A2:
    ADC SndChanTempo,X          ; 92A2
    DEC SndPtr                  ; 92A5
    BNE B1EB_92A2               ; 92A7
    BEQ B1EB_92AE               ; 92A9
B1EB_92AB:
    LDA SndChanTempo,X          ; 92AB
B1EB_92AE:
    STA SndPitchEnvDelaySet,X   ; 92AE
    LDA (SndStreamPtr),Y        ; 92B1
    AND #$0F                    ; 92B3
    STA SndPitchEnvScale,X      ; 92B5
    INY                         ; 92B8
    JMP ParseCommandsFormat0    ; 92B9
B1EB_92BC:
    LDA SndChanMode,X           ; 92BC
    AND #$EF                    ; 92BF
    STA SndChanMode,X           ; 92C1
    INY                         ; 92C4
    JMP ParseCommandsFormat0    ; 92C5
    INY                         ; 92C8
    LDA SndChanMode,X           ; 92C9
    BPL B1EB_92D6               ; 92CC
    LDA (SndStreamPtr),Y        ; 92CE
    AND #$0F                    ; 92D0
    BEQ B1EB_92F1               ; 92D2
    BNE B1EB_92DA               ; 92D4
B1EB_92D6:
    LDA (SndStreamPtr),Y        ; 92D6
    BEQ B1EB_92F1               ; 92D8
B1EB_92DA:
    CMP #$04                    ; 92DA
    BCC B1EB_92E3               ; 92DC
    SEC                         ; 92DE
    SBC #$03                    ; 92DF
    ORA #$10                    ; 92E1
B1EB_92E3:
    ORA #$40                    ; 92E3
    STA SndEchoMode,X           ; 92E5
    LDA #$00                    ; 92E8
    STA SndPeriodHistIndex,X    ; 92EA
B1EB_92ED:
    INY                         ; 92ED
    JMP ParseCommandsFormat0    ; 92EE
B1EB_92F1:
    LDA #$80                    ; 92F1
    STA SndEchoMode,X           ; 92F3
    BNE B1EB_92ED               ; 92F6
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
B1EB_9314:
    LDA SndLoopStartLo,X        ; 9314
    STA SndStreamLo,X           ; 9317
    LDA SndLoopStartHi,X        ; 931A
    STA SndStreamHi,X           ; 931D
    JMP B1EB_9356               ; 9320
B1EB_9323:
    INY                         ; 9323
    LDA (SndStreamPtr),Y        ; 9324
    CMP #$FF                    ; 9326
    BNE B1EB_934C               ; 9328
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
B1EB_9340:
    LDA SndChanFlags,X          ; 9340
    LSR A                       ; 9343
    BCS B1EB_9349               ; 9344
    JMP ParseCommandsFormat0    ; 9346
B1EB_9349:
    JMP ParseCommandsFormat1    ; 9349
B1EB_934C:
    INC SndLoopCount,X          ; 934C
    CMP SndLoopCount,X          ; 934F
    BEQ B1EB_9364               ; 9352
    BCS B1EB_9314               ; 9354
B1EB_9356:
    LDY #$00                    ; 9356
    LDA SndStreamLo,X           ; 9358
    STA SndStreamPtr            ; 935B
    LDA SndStreamHi,X           ; 935D
    STA SndStreamPtr+1          ; 9360
    BNE B1EB_9340               ; 9362
B1EB_9364:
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
    BCS B1EB_9388               ; 9383
    JMP ParseCommandsFormat0    ; 9385
B1EB_9388:
    LDA SndChanFlags,X          ; 9388
    AND #$FB                    ; 938B
    STA SndChanFlags,X          ; 938D
    JMP ParseCommandsFormat1    ; 9390
RunChannelFlowCommand:
; commands $FB-$FF of the channel data: loop start/repeat, call/return, end (EndChannelSound)
    CMP #$0E                    ; 9393
    BEQ B1EB_9323               ; 9395
    BCC B1EB_939C               ; 9397
    JMP EndChannelSound         ; 9399
B1EB_939C:
    CMP #$0D                    ; 939C
    BEQ B1EB_93D9               ; 939E
    CMP #$0C                    ; 93A0
    BEQ B1EB_93CD               ; 93A2
    CMP #$0B                    ; 93A4
    BEQ B1EB_93B3               ; 93A6
    LDA (SndStreamPtr),Y        ; 93A8
    AND #$0F                    ; 93AA
    STA SndVolumeLimit,X        ; 93AC
    INY                         ; 93AF
    JMP ParseCommandsFormat0    ; 93B0
B1EB_93B3:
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
    JMP ReadChannelCommands     ; 93CA
B1EB_93CD:
    INY                         ; 93CD
    LDA SndChanFlags,X          ; 93CE
    AND #$DF                    ; 93D1
    STA SndChanFlags,X          ; 93D3
    JMP ReadChannelCommands     ; 93D6
B1EB_93D9:
    LDA SndChanFlags,X          ; 93D9
    AND #$20                    ; 93DC
    BEQ B1EB_93E3               ; 93DE
    JMP B1EB_9401               ; 93E0
B1EB_93E3:
    JSR JumpChannelPointer      ; 93E3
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
    JMP B1EB_9356               ; 93FE
B1EB_9401:
    LDA SndReturnLo,X           ; 9401
    STA SndStreamPtr            ; 9404
    LDA SndReturnHi,X           ; 9406
    STA SndStreamPtr+1          ; 9409
    LDA SndChanFlags,X          ; 940B
    AND #$DF                    ; 940E
    STA SndChanFlags,X          ; 9410
    LDY #$00                    ; 9413
    JMP ReadChannelCommands     ; 9415
EndChannelSound:
; clears the channel's sound $0C19,X and jumps to its stop handler from a pointer table
    LDA SndChanSound,X          ; 9418
    STA SndScratch              ; 941B
    LDA #$00                    ; 941D
    STA SndChanSound,X          ; 941F
    TXA                         ; 9422
    ASL A                       ; 9423
    TAX                         ; 9424
    LDA B1EB_95D4,X             ; 9425
    STA SndPtr                  ; 9428
    INX                         ; 942A
    LDA B1EB_95D4,X             ; 942B
    STA SndPtr+1                ; 942E
    LDX SndCurChannel           ; 9430
    JMP (SndPtr)                ; 9433
B1EB_9436:
    LDA #$30                    ; 9436
    JSR GetChannelApuOffset     ; 9438
    BCS B1EB_9443               ; 943B
    STA SQ1_VOL,X               ; 943D
    JSR SoundDelay              ; 9440
B1EB_9443:
    LDX SndCurChannel           ; 9443
    RTS                         ; 9446
SilenceTriangle:
; $4015 = $0B, triangle linear counter 0, $4015 = $0F
    LDA #$0B                    ; 9447
    STA SND_CHN                 ; 9449
    LDA #$00                    ; 944C
    STA TRI_LINEAR              ; 944E
    LDA #$0F                    ; 9451
    STA SND_CHN                 ; 9453
    RTS                         ; 9456
B1EB_9457:
    LDX SndCurRegOffset         ; 9457
    LDA #$30                    ; 945A
    STA SQ1_VOL,X               ; 945C
    JSR SoundDelay              ; 945F
    LDA #$7F                    ; 9462
    STA SQ1_SWEEP,X             ; 9464
    JSR SoundDelay              ; 9467
    LDA SndChanFlags+4          ; 946A
    AND #$F9                    ; 946D
    STA SndChanFlags+4          ; 946F
    STX SndStoppedReg           ; 9472
    LDA SndChanSound,X          ; 9475
    BEQ B1EB_9480               ; 9478
    LDY SndCurRegOffset         ; 947A
    JSR RestoreChannelVolume    ; 947D
B1EB_9480:
    LDX SndCurChannel           ; 9480
    RTS                         ; 9483
B1EB_9484:
; data region $3D7484-$3D7484 (code): bank 1EB $9484: opcode byte of LDA #$30, the first instruction of the sound driver handler $9484 (LDA #$30, STA $400C, JSR $94AA, RTS: noise volume off; the rest is noted at $9485); the handler is entry 3 (word at $95DA) of the per-channel end-of-sound jump table $95D4, read by LDA $95D4,X at $9425/$942B with X = channel * 2 and entered by JMP ($0094) at $9433 when the sound on channel 3 (noise) ends; not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $9483
    LDA #$30                    ; 9484
    STA NOISE_VOL               ; 9486
    JSR SoundDelay              ; 9489
    RTS                         ; 948C
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 948D
    TYA                         ; 948E
    CLC                         ; 948F
    ADC SndStreamPtr            ; 9490
    STA SndStreamLo,X           ; 9492
    LDA #$00                    ; 9495
    ADC SndStreamPtr+1          ; 9497
    STA SndStreamHi,X           ; 9499
    RTS                         ; 949C
JumpChannelPointer:
; the next two data bytes become the channel data pointer $0C37/$0C3D,X
    INY                         ; 949D
    LDA (SndStreamPtr),Y        ; 949E
    STA SndStreamLo,X           ; 94A0
    INY                         ; 94A3
    LDA (SndStreamPtr),Y        ; 94A4
    STA SndStreamHi,X           ; 94A6
    RTS                         ; 94A9
SoundDelay:
; ten NOPs between APU writes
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
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 94B5
    LDA SndRequest              ; 94B8
    CMP #$FF                    ; 94BB
    BEQ B1EB_94CB               ; 94BD
    CMP #$FE                    ; 94BF
    BEQ B1EB_94CF               ; 94C1
    JSR StartRequestedSound     ; 94C3
    LDA #$FF                    ; 94C6
    STA SndRequest              ; 94C8
B1EB_94CB:
    JSR UpdateSoundChannels     ; 94CB
    RTS                         ; 94CE
B1EB_94CF:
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
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY SndRequest              ; 94EF
    LDA B1EB_989B,Y             ; 94F2
    JSR PlaySound               ; 94F5
    RTS                         ; 94F8
PlayDrumSound:
; sound driver: drum sound below $37 for the noise-channel note (PlayDrumNote): number kept in a work byte, SelectSoundStubY with $3D, then PlaySound with the number; Y = result, A = 7; no song of this game has such a note
; data region $3D74F9-$3D74F9 (code): bank 1EB $94F9: opcode byte of STA $0CDD, the first instruction of the sound driver routine $94F9-$950A (STA $0CDD, LDA #$3D, JSR $950B, LDA $0CDD, JSR $8844, TAY, LDA #$07, RTS; the rest is noted at $94FA), reached by JMP $94F9 at $8D31 in the drum-note code (drum sound number below $37); not reached in the recordings: its only flag in the recordings is the discarded read after the RTS at $94F8
    STA SndPeriodHistHi+2       ; 94F9
    LDA #$3D                    ; 94FC
    JSR SelectSoundStubY        ; 94FE
    LDA SndPeriodHistHi+2       ; 9501
    JSR PlaySound               ; 9504
    TAY                         ; 9507
    LDA #$07                    ; 9508
    RTS                         ; 950A
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7
    LDY #$31                    ; 950B
    CMP #$32                    ; 950D
    BEQ B1EB_9517               ; 950F
    CMP #$36                    ; 9511
    BEQ B1EB_9517               ; 9513
    LDY #$3D                    ; 9515
B1EB_9517:
    LDA #$07                    ; 9517
    RTS                         ; 9519
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 951A
    JSR CountIdleForPowerOff    ; 951D
    RTS                         ; 9520
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA PowerSwitchState        ; 9521
    EOR VT_412C                 ; 9524
    AND #$80                    ; 9527
    BEQ B1EB_955F               ; 9529
    LDA VT_412C                 ; 952B
    AND #$80                    ; 952E
    STA PowerSwitchState        ; 9530
    LDA PowerSwitchState        ; 9533
    AND #$80                    ; 9536
    BNE B1EB_9559               ; 9538
    LDA PowerPressTime          ; 953A
    CMP PowerShortPress         ; 953D
    BCS B1EB_9545               ; 9540
    JMP ReturnToMenu            ; 9542
B1EB_9545:
    LDA #$04                    ; 9545
    STA VT_411C                 ; 9547
    LDA #$00                    ; 954A
    STA WarmBootSignature       ; 954C
    STA WarmBootSignature+1     ; 954F
    STA WarmBootSignature+2     ; 9552
    STA WarmBootSignature+3     ; 9555
    RTS                         ; 9558
B1EB_9559:
    LDA #$00                    ; 9559
    STA PowerPressTime          ; 955B
    RTS                         ; 955E
B1EB_955F:
    LDA PowerSwitchState        ; 955F
    BEQ B1EB_956E               ; 9562
    LDA PowerPressTime          ; 9564
    CMP #$FF                    ; 9567
    BEQ B1EB_956E               ; 9569
    INC PowerPressTime          ; 956B
B1EB_956E:
    RTS                         ; 956E
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 956F
    AND #$80                    ; 9572
    BNE B1EB_95B9               ; 9574
    LDA PadHeld                 ; 9576
    BEQ B1EB_9583               ; 9578
    LDA #$00                    ; 957A
    STA IdleTimer               ; 957C
    STA IdleTimer+1             ; 957F
    RTS                         ; 9582
B1EB_9583:
    LDA IdleTimer               ; 9583
    CLC                         ; 9586
    ADC #$01                    ; 9587
    STA IdleTimer               ; 9589
    LDA IdleTimer+1             ; 958C
    ADC #$00                    ; 958F
    STA IdleTimer+1             ; 9591
    LDA IdleTimer+1             ; 9594
    CMP IdleLimit+1             ; 9597
    BCC B1EB_95B9               ; 959A
    BNE B1EB_95A6               ; 959C
    LDA IdleTimer               ; 959E
    CMP IdleLimit               ; 95A1
    BCC B1EB_95B9               ; 95A4
B1EB_95A6:
    LDA #$04                    ; 95A6
    STA VT_411C                 ; 95A8
    LDA #$00                    ; 95AB
    STA WarmBootSignature       ; 95AD
    STA WarmBootSignature+1     ; 95B0
    STA WarmBootSignature+2     ; 95B3
    STA WarmBootSignature+3     ; 95B6
B1EB_95B9:
    RTS                         ; 95B9
B1EB_95BA:
; data region $3D75BA-$3D75BA (table): bank 1EB $95BA: entry 0 (sound $01, for noise-channel note 0) of the 12-byte drum sound table $95BA-$95C5, read by LDA $95BA,X at $8D27 in the drum-note code with X = the high nibble of the note byte (four LSR before it; nibbles $0F and $0C return before the read); entries 1-$B are noted at $95BB; the drum-note code did not run in the recordings: its only flag in the recordings is the discarded read after the RTS at $95B9
    .byte $01
; data region $3D75BB-$3D75C5 (table): drum sound numbers for noise-channel notes 0-B, read at $8D27
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1EB_95C6:
    .byte $00,$04,$08,$0C,$00,$0C
B1EB_95CC:
    .addr StartVolumeEnvelope   ; 95CC
; data region $3D75CE-$3D75CF (table): jump table, 4 words, read at $89FD with $0C65-flags & 6
    .addr B1EB_8AF4             ; 95CE
    .addr B1EB_8B08             ; 95D0
    .addr B1EB_8B59             ; 95D2
B1EB_95D4:
; data region $3D75D4-$3D75DB (table): per-channel end-of-sound jump table, 6 words, read at $9425 with channel*2
    .addr B1EB_9436             ; 95D4
    .addr B1EB_9436             ; 95D6
    .addr SilenceTriangle       ; 95D8
    .addr B1EB_9484             ; 95DA
    .addr B1EB_9457             ; 95DC
    .addr B1EB_9436             ; 95DE
B1EB_95E0:
    .addr B1EB_9133             ; 95E0
    .addr B1EB_915D             ; 95E2
    .addr B1EB_91C3             ; 95E4
    .addr RunChannelFlowCommand ; 95E6
B1EB_95E8:
; data region $3D75E8-$3D762F (table): note period table: $8F1D reads it at $95E8 (note*2 - transpose + 24) and $8F82 at $9600 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1EB_9600:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02,$CF,$02
    .byte $A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01,$C5,$01
B1EB_9630:
; data region $3D7630-$3D7643 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $98CB, $37 entries, CMP #$37 at $8847)
    .byte $00,$05
    .addr B1EB_987E             ; 9632
B1EB_9634:
    .byte $00,$05
    .addr B1EB_987E             ; 9636
B1EB_9638:
    .byte $00,$05
    .addr B1EB_9884             ; 963A
B1EB_963C:
    .byte $00,$05
    .addr B1EB_9891             ; 963E
B1EB_9640:
    .byte $00,$05
    .addr B1EB_9891             ; 9642
B1EB_9644:
; data region $3D7644-$3D76A5 (table): volume envelope pointer table, 49 words up to the first envelope, read at $8A4D with the envelope number from a $Dx command
    .addr B1EB_96A6             ; 9644
    .addr B1EB_96AC             ; 9646
    .addr B1EB_96B2             ; 9648
    .addr B1EB_96B8             ; 964A
    .addr B1EB_96BE             ; 964C
    .addr B1EB_96C5             ; 964E
    .addr B1EB_96CB             ; 9650
    .addr B1EB_96D1             ; 9652
    .addr B1EB_96D7             ; 9654
    .addr B1EB_96DE             ; 9656
    .addr B1EB_96E2             ; 9658
    .addr B1EB_96E8             ; 965A
    .addr B1EB_96EE             ; 965C
    .addr B1EB_96F8             ; 965E
    .addr B1EB_96FE             ; 9660
    .addr B1EB_9704             ; 9662
    .addr B1EB_9709             ; 9664
    .addr B1EB_9710             ; 9666
    .addr B1EB_9717             ; 9668
    .addr B1EB_971D             ; 966A
    .addr B1EB_9722             ; 966C
    .addr B1EB_9728             ; 966E
    .addr B1EB_972F             ; 9670
    .addr B1EB_9735             ; 9672
    .addr B1EB_973C             ; 9674
    .addr B1EB_9742             ; 9676
    .addr B1EB_974B             ; 9678
    .addr B1EB_9750             ; 967A
    .addr B1EB_9757             ; 967C
    .addr B1EB_975D             ; 967E
    .addr B1EB_9764             ; 9680
    .addr B1EB_976A             ; 9682
    .addr B1EB_9770             ; 9684
    .addr B1EB_9779             ; 9686
    .addr B1EB_9781             ; 9688
    .addr B1EB_9787             ; 968A
    .addr B1EB_978C             ; 968C
    .addr B1EB_9792             ; 968E
    .addr B1EB_9799             ; 9690
    .addr B1EB_97A0             ; 9692
    .addr B1EB_97A6             ; 9694
    .addr B1EB_97AD             ; 9696
    .addr B1EB_97BC             ; 9698
    .addr B1EB_97CB             ; 969A
    .addr B1EB_97DA             ; 969C
    .addr B1EB_97E9             ; 969E
    .addr B1EB_97EE             ; 96A0
    .addr B1EB_97EF             ; 96A2
    .addr B1EB_97FF             ; 96A4
B1EB_96A6:
; data region $3D76A6-$3D780D (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9644, read by StepVolumeEnvelope $8A48
    .byte $14,$25,$34,$30,$11,$FF
B1EB_96AC:
    .byte $16,$25,$34,$30,$11,$FF
B1EB_96B2:
    .byte $15,$16,$15,$14,$13,$FF
B1EB_96B8:
    .byte $14,$25,$34,$43,$52,$FF
B1EB_96BE:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1EB_96C5:
    .byte $14,$25,$36,$35,$34,$FF
B1EB_96CB:
    .byte $17,$28,$37,$30,$12,$FF
B1EB_96D1:
    .byte $17,$16,$15,$14,$13,$FF
B1EB_96D7:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1EB_96DE:
    .byte $16,$25,$34,$FF
B1EB_96E2:
    .byte $16,$15,$34,$43,$52,$FF
B1EB_96E8:
    .byte $14,$14,$34,$43,$52,$FF
B1EB_96EE:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1EB_96F8:
    .byte $16,$15,$34,$43,$52,$FF
B1EB_96FE:
    .byte $1A,$24,$23,$12,$11,$FF
B1EB_9704:
    .byte $19,$25,$34,$43,$FF
B1EB_9709:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1EB_9710:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1EB_9717:
    .byte $16,$15,$24,$33,$43,$FF
B1EB_971D:
    .byte $17,$15,$14,$43,$FF
B1EB_9722:
    .byte $1B,$16,$25,$34,$43,$FF
B1EB_9728:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1EB_972F:
    .byte $19,$16,$25,$34,$43,$FF
B1EB_9735:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1EB_973C:
    .byte $16,$16,$15,$14,$13,$FF
B1EB_9742:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1EB_974B:
    .byte $18,$35,$24,$13,$FF
B1EB_9750:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1EB_9757:
    .byte $15,$16,$15,$14,$13,$FF
B1EB_975D:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1EB_9764:
    .byte $1A,$18,$17,$16,$15,$FF
B1EB_976A:
    .byte $18,$16,$25,$34,$43,$FF
B1EB_9770:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1EB_9779:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1EB_9781:
    .byte $16,$15,$24,$33,$42,$FF
B1EB_9787:
    .byte $14,$25,$34,$43,$FF
B1EB_978C:
    .byte $15,$27,$16,$15,$14,$FF
B1EB_9792:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1EB_9799:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1EB_97A0:
    .byte $14,$16,$15,$14,$13,$FF
B1EB_97A6:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1EB_97AD:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1EB_97BC:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1EB_97CB:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1EB_97DA:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1EB_97E9:
    .byte $FB,$10,$17,$FE,$FF
B1EB_97EE:
    .byte $FF
B1EB_97EF:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1EB_97FF:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1EB_980E:
; data region $3D780E-$3D787D (table): DMC sample table, 28 entries of 4 bytes for $4010-$4013, read at $8D77; index = noise note + $0CD6 (3, $0F or $1B), up to $26
    .byte $0F
B1EB_980F:
    .byte $00
B1EB_9810:
    .byte $05
B1EB_9811:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1EB_987E:
; data region $3D787E-$3D789A (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $98CB, $37 entries, CMP #$37 at $8847)
    .byte $01,$45,$24,$21,$11,$FF
B1EB_9884:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1EB_9891:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1EB_989B:
    .byte $28,$29,$2A,$2B,$2C
; data region $3D78A0-$3D78CA (table): sound request table, 48 bytes up to the pointer table, read at $94F2 with the request number ($0CDF)
    .byte $2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06,$07,$08,$09,$0A
    .byte $0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A
    .byte $1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1EB_98CB:
; data region $3D78CB-$3D7938 (table): sound pointer table, $37 words (CMP #$37 at $8847), read at $8861
    .byte $00,$00
    .addr B1EB_9630             ; 98CD
    .addr B1EB_9634             ; 98CF
    .addr B1EB_9638             ; 98D1
    .addr B1EB_963C             ; 98D3
    .addr B1EB_9640             ; 98D5
    .addr B1EB_9C63             ; 98D7
    .addr B1EB_9C82             ; 98D9
    .addr B1EB_9C8C             ; 98DB
    .addr B1EB_9CCD             ; 98DD
    .addr B1EB_9CE2             ; 98DF
    .addr B1EB_9CEC             ; 98E1
    .addr B1EB_9D0B             ; 98E3
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00
    .addr B1EB_9B6A             ; 991B
    .addr B1EB_9B6A             ; 991D
    .addr B1EB_9B6A             ; 991F
    .addr B1EB_9B6A             ; 9921
    .addr B1EB_9B6A             ; 9923
    .byte $02,$00
    .addr B1EB_992F             ; 9927
    .addr LF700+1               ; 9929
    .byte $99,$02
    .addr B1EB_9AC0             ; 992D
B1EB_992F:
    .byte $FF,$E9,$30,$EA,$04,$D5,$70,$02,$12,$E3
; data region $3D7939-$3D79F6 (sound): bank 1EB $9939-$99F6: the rest of the music channel stream at $992F (pointer word at $9927 in the sound table $98CB), read by the driver's stream reader as the song goes on; the recordings stop the song after its first 10 bytes; the stream runs on through the loop command $FE $FF -> $9930 at $99F2 and its closing $FD byte at $99F6, and the next stream starts at $99F7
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
    .byte $71,$B1,$C1,$20,$51,$C1,$71,$C1,$71,$FE,$FF,$30,$99,$FD,$EA,$04
    .byte $D5,$B1,$17,$72,$E3,$01,$21,$41,$01,$41,$C1,$C1,$41,$01,$E4,$93
    .byte $E3,$01,$41,$43,$41,$01,$E2,$03,$E3,$41,$41,$41,$41,$41,$41,$03
    .byte $E4,$71,$41,$41,$91,$91,$41,$21,$E3,$43,$71,$91,$41,$E2,$01,$E3
    .byte $41,$43,$41,$41,$43,$41,$01,$41,$41,$E2,$01,$E3,$41,$41,$51,$71
    .byte $91,$E2,$01,$41,$01,$E3,$41,$C1,$41,$C1,$21,$93,$51,$91,$51,$21
    .byte $E4,$91,$E3,$21,$93,$E2,$21,$51,$53,$51,$51,$53,$51,$51,$53,$51
    .byte $21,$E3,$91,$51,$21,$53,$93,$E4,$B1,$E3,$21,$E4,$20,$52,$E3,$21
    .byte $E4,$71,$C1,$71,$B1,$E3,$70,$50,$E4,$20,$51,$21,$71,$E3,$21,$E4
    .byte $71,$B1,$E3,$00,$20,$E4,$20,$52,$E3,$20,$20,$E4,$71,$C1,$71,$71
    .byte $71,$20,$51,$71,$71,$C1,$71,$B1,$C1,$20,$52,$C1,$71,$C1,$71,$B1
    .byte $C1,$20,$51,$C1,$71,$C1,$71,$B1,$E3,$21,$E4,$20,$52,$C1,$71,$E3
    .byte $21,$E4,$71,$B1,$E3,$01,$E4,$20,$51,$E3,$20,$00,$E4,$71,$E3,$21
    .byte $E4,$71,$FE,$FF,$F7,$99,$FD
B1EB_9AC0:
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
    .byte $21,$21,$C1,$C1,$21,$FE,$FF,$C0,$9A,$FD
B1EB_9B6A:
    .byte $02,$00
    .addr B1EB_9B74             ; 9B6C
    .byte $01
    .addr B1EB_9BB6             ; 9B6F
    .byte $02
    .addr B1EB_9C17             ; 9B72
B1EB_9B74:
    .byte $E9,$30,$EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$41,$03,$E4,$91
    .byte $E3,$41,$01,$E4,$91,$E3,$21,$51,$23,$E4,$91,$E3,$51,$21,$41,$71
    .byte $B1,$73,$41,$B1,$71,$93,$93,$93,$93,$B1,$91,$71,$B1,$B7,$91,$41
    .byte $01,$91,$97,$51,$21,$91,$51,$41,$21,$E4,$B1,$71,$9F,$FE,$FF
    .addr B1EB_9B74             ; 9BB3
; data region $3D7BB5-$3D7BB5 (sound): bank 1EB $9BB5: a $FD byte after the loop command ($FE $FF -> $9B74) that ends a channel stream; the driver always jumps back and never reads it (as in Fun Moves $0FD:$91B8)
    .byte $FD
B1EB_9BB6:
    .byte $EA,$04,$D5,$B1,$17,$72,$E4,$91,$E3,$41,$01,$41,$E4,$91,$E3,$41
    .byte $01,$41,$21,$91,$51,$91,$21,$91,$51,$91,$E4,$B1,$E3,$71,$41,$71
    .byte $E4,$B1,$E3,$71,$41,$71,$E4,$91,$E3,$01,$41,$91,$01,$41,$91,$E2
    .byte $01,$41,$E3,$B1,$71,$41,$71,$41,$E4,$B1,$71,$E2,$41,$01,$E3,$91
    .byte $41,$91,$41,$01,$E4,$91,$E2,$21,$E3,$91,$51,$21,$B1,$71,$41,$E4
    .byte $B1,$91,$E3,$01,$41,$91,$E4,$91,$E3,$01,$41,$91,$FE,$FF
    .addr B1EB_9BB6             ; 9C14
; data region $3D7C16-$3D7C16 (sound): bank 1EB $9C16: a $FD byte after the loop command ($FE $FF -> $9BB6), never reached by the driver
    .byte $FD
B1EB_9C17:
    .byte $EA,$04,$D5,$02,$E3,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$21
    .byte $C1,$21,$C1,$21,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$C1
    .byte $41,$41,$C1,$C1,$41,$41,$C1,$C1,$41,$41,$C1,$41,$41,$41,$41,$C1
    .byte $41,$41,$41,$C1,$41,$21,$21,$C1,$21,$41,$41,$C1,$41,$E4,$91,$C1
    .byte $E3,$01,$C1,$41,$C1,$91,$C1,$FE,$FF
    .addr B1EB_9C17             ; 9C60
; data region $3D7C62-$3D7C62 (sound): bank 1EB $9C62: a $FD byte after the loop command ($FE $FF -> $9C17), never reached by the driver
    .byte $FD
B1EB_9C63:
    .byte $00,$04
    .addr B1EB_9C67             ; 9C65
B1EB_9C67:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$11,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FF
B1EB_9C82:
    .byte $00,$04
    .addr B1EB_9C86             ; 9C84
B1EB_9C86:
    .byte $0F,$A0,$C0,$F0,$EF,$FF
B1EB_9C8C:
    .byte $00,$04
    .addr B1EB_9C90             ; 9C8E
B1EB_9C90:
    .byte $01,$70,$88,$B0,$64,$B0,$15,$B0,$59,$B0,$15,$FB,$B0,$50,$FE,$04
    .byte $FB,$B0,$15,$FE,$03,$FB,$B0,$64,$FE,$04,$FB,$B0,$15,$FE,$03,$FB
    .byte $B0,$59,$FE,$04,$FB,$B0,$15,$FE,$03,$03,$70,$88,$B0,$43,$B0,$15
    .byte $50,$43,$50,$15,$30,$43,$30,$15,$10,$43,$10,$15,$FF
B1EB_9CCD:
    .byte $00,$04
    .addr B1EB_9CD1             ; 9CCF
B1EB_9CD1:
    .byte $02,$30,$02,$F3,$BA,$83,$97,$53,$37,$23,$17,$00,$33,$03,$32,$00
    .byte $FF
B1EB_9CE2:
    .byte $00,$04
    .addr B1EB_9CE6             ; 9CE4
B1EB_9CE6:
    .byte $0F,$10,$AA,$F0,$EF,$FF
B1EB_9CEC:
    .byte $00,$05
    .addr B1EB_9CF0             ; 9CEE
B1EB_9CF0:
    .byte $03,$EA,$EF,$0A,$ED,$01,$EF,$05,$ED,$ED,$EE,$ED,$EE,$ED,$EE,$ED
    .byte $9E,$8D,$7E,$6D,$5E,$4D,$3E,$2D,$1E,$1D,$FF
B1EB_9D0B:
    .byte $00,$05
    .addr B1EB_9D0F             ; 9D0D
B1EB_9D0F:
    .byte $01,$FB,$EE,$EF,$FE,$02,$01,$EF,$F8,$EF,$F8,$EF,$EC,$EB,$EB,$EB
    .byte $EB,$02,$DB,$CD,$BC,$AB,$9B,$BB,$7B,$6B,$03,$5B,$4B,$3C,$2C,$1B
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
