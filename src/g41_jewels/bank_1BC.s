; Jewels -- bank $1BC, file $378000-$379FFF, CPU $8000-$9FFF
; code 3142 bytes, CPU data 540, graphics 1664, untouched 4107
.segment "BANK_1BC"

    .incbin "baserom.bin", $378000, $0A00   ; 65% drawn as graphics
StopAllSoundChannels:
; clears the six channel flags, then SilenceApu
    LDA #$00                    ; 8A00
    STX $94                     ; 8A02
    TAX                         ; 8A04
B1BC_8A05:
    STA $0E19,X                 ; 8A05
    INX                         ; 8A08
    CPX #$06                    ; 8A09
    BCC B1BC_8A05               ; 8A0B
    STA $0E7C                   ; 8A0D
    LDX $94                     ; 8A10
SilenceApu:
; SND_CHN, triangle off, volume $30 on the squares and noise, sweep $7F
    LDA #$0B                    ; 8A12
    STA SND_CHN                 ; 8A14
    LDA #$00                    ; 8A17
    STA TRI_LINEAR              ; 8A19
    LDA #$0F                    ; 8A1C
    STA SND_CHN                 ; 8A1E
    LDA #$30                    ; 8A21
    STA SQ1_VOL                 ; 8A23
    JSR SoundDelay              ; 8A26
    STA SQ2_VOL                 ; 8A29
    JSR SoundDelay              ; 8A2C
    STA NOISE_VOL               ; 8A2F
    JSR SoundDelay              ; 8A32
    LDA #$7F                    ; 8A35
    JSR SoundDelay              ; 8A37
    STA SQ1_SWEEP               ; 8A3A
    JSR SoundDelay              ; 8A3D
    STA SQ2_SWEEP               ; 8A40
    RTS                         ; 8A43
PlaySound:
; A = sound number; numbers from $37 take another path
    STA $0E70                   ; 8A44
    CMP #$37                    ; 8A47
    BCC B1BC_8A4E               ; 8A49
    JMP PlayDmcSample           ; 8A4B
B1BC_8A4E:
    CMP #$28                    ; 8A4E
    BCC B1BC_8A55               ; 8A50
    JSR StopAllSoundChannels    ; 8A52
B1BC_8A55:
    JMP B1BC_8A58               ; 8A55
B1BC_8A58:
    STX $96                     ; 8A58
    STY $97                     ; 8A5A
    LDA $0E70                   ; 8A5C
    ASL A                       ; 8A5F
    TAY                         ; 8A60
    LDA B1BC_9ACB,Y             ; 8A61
    STA $9A                     ; 8A64
    INY                         ; 8A66
    LDA B1BC_9ACB,Y             ; 8A67
    STA $9B                     ; 8A6A
    LDY #$00                    ; 8A6C
    LDA ($9A),Y                 ; 8A6E
    STA $9C                     ; 8A70
B1BC_8A72:
    INY                         ; 8A72
    LDA ($9A),Y                 ; 8A73
    TAX                         ; 8A75
    LDA $0E70                   ; 8A76
    CMP $0E19,X                 ; 8A79
    BCS B1BC_8A83               ; 8A7C
    INY                         ; 8A7E
    INY                         ; 8A7F
    JMP B1BC_8AE9               ; 8A80
B1BC_8A83:
    INY                         ; 8A83
    LDA ($9A),Y                 ; 8A84
    STA $0E37,X                 ; 8A86
    STA $98                     ; 8A89
    INY                         ; 8A8B
    LDA ($9A),Y                 ; 8A8C
    STA $0E3D,X                 ; 8A8E
    STA $99                     ; 8A91
    LDA #$00                    ; 8A93
    STA $0E2B,X                 ; 8A95
    LDA #$01                    ; 8A98
    STA $0E13,X                 ; 8A9A
    CPX #$03                    ; 8A9D
    BEQ B1BC_8ACD               ; 8A9F
    LDA #$F8                    ; 8AA1
    STA $0E67,X                 ; 8AA3
    CPX #$05                    ; 8AA6
    BEQ B1BC_8ACD               ; 8AA8
    LDA #$00                    ; 8AAA
    STA $0E84,X                 ; 8AAC
    STA $0E7F,X                 ; 8AAF
    STA $0E98,X                 ; 8AB2
    CPX #$04                    ; 8AB5
    BEQ B1BC_8ACD               ; 8AB7
    STA $0EA0,X                 ; 8AB9
    CPX #$02                    ; 8ABC
    BEQ B1BC_8ACD               ; 8ABE
    STA $0ECB,X                 ; 8AC0
    LDA #$01                    ; 8AC3
    STA $0EBF,X                 ; 8AC5
    LDA #$80                    ; 8AC8
    STA $0ECD,X                 ; 8ACA
B1BC_8ACD:
    STY $94                     ; 8ACD
    LDY #$00                    ; 8ACF
    LDA ($98),Y                 ; 8AD1
    INY                         ; 8AD3
    CMP #$10                    ; 8AD4
    BCC B1BC_8ADD               ; 8AD6
    CPX #$04                    ; 8AD8
    BEQ B1BC_8ADD               ; 8ADA
    DEY                         ; 8ADC
B1BC_8ADD:
    TYA                         ; 8ADD
    STA $0E25,X                 ; 8ADE
    LDY $94                     ; 8AE1
    LDA $0E70                   ; 8AE3
    STA $0E19,X                 ; 8AE6
B1BC_8AE9:
    DEC $9C                     ; 8AE9
    BMI B1BC_8AF0               ; 8AEB
    JMP B1BC_8A72               ; 8AED
B1BC_8AF0:
    LDX $96                     ; 8AF0
    LDY $97                     ; 8AF2
    RTS                         ; 8AF4
    .byte $8D,$6F,$0E,$C9,$00,$F0,$03,$4C,$12,$8A,$AD,$1D,$0E,$D0,$0C,$AD
    .byte $19,$0E,$F0,$07,$A2,$00,$A0,$00,$20,$1B,$8B,$60
B1BC_8B11:
    LDA #$30                    ; 8B11
    STA SQ1_VOL,X               ; 8B13
    JSR SoundDelay              ; 8B16
    BNE B1BC_8B2D               ; 8B19
RestoreChannelRegisters:
; unless the channel is held ($0E25,X & $41, $0E7B): volume back through WriteChannelVolume, then the saved period to SQ1_LO/HI,Y (as in Chuck Holes)
    LDA $0E25,X                 ; 8B1B
    AND #$41                    ; 8B1E
    ORA $0E7B                   ; 8B20
    BNE B1BC_8B11               ; 8B23
    LDA $0E6D,X                 ; 8B25
    JSR WriteChannelVolume      ; 8B28
    LDX #$00                    ; 8B2B
B1BC_8B2D:
    LDA $0EBB,X                 ; 8B2D
    STA SQ1_LO,Y                ; 8B30
    JSR SoundDelay              ; 8B33
    LDA $0E67,X                 ; 8B36
    ORA #$08                    ; 8B39
    STA SQ1_HI,Y                ; 8B3B
    JMP SoundDelay              ; 8B3E
    .byte $AD,$7C,$0E,$F0,$11,$EE,$82,$0E,$AD,$82,$0E,$CD,$7C,$0E,$D0,$06
    .byte $A9,$00,$8D,$82,$0E,$60,$AD,$12,$0E,$CD,$7B,$0E,$F0,$03,$20,$F5
    .byte $8A
UpdateSoundChannels:
; for each of the six channels whose flag is set: UpdateSoundChannel
    LDX #$00                    ; 8B62
    LDY #$00                    ; 8B64
B1BC_8B66:
    STX $0E6A                   ; 8B66
    STY $0E6F                   ; 8B69
    LDA $0E19,X                 ; 8B6C
    BEQ B1BC_8B74               ; 8B6F
    JSR UpdateSoundChannel      ; 8B71
B1BC_8B74:
    INX                         ; 8B74
    CPX #$06                    ; 8B75
    BEQ B1BC_8B80               ; 8B77
    LDA B1BC_97C6,X             ; 8B79
    TAY                         ; 8B7C
    JMP B1BC_8B66               ; 8B7D
B1BC_8B80:
    RTS                         ; 8B80
UpdateSoundChannel:
; one channel of the sound driver
    JSR SelectSoundStubY        ; 8B81
    LDA $0E7B                   ; 8B84
    BEQ B1BC_8B90               ; 8B87
    LDA $0E19,X                 ; 8B89
    CMP #$27                    ; 8B8C
    BNE B1BC_8B80               ; 8B8E
B1BC_8B90:
    DEC $0E13,X                 ; 8B90
    BNE B1BC_8BA7               ; 8B93
    LDY #$00                    ; 8B95
    LDA $0E37,X                 ; 8B97
    STA $92                     ; 8B9A
    LDA $0E3D,X                 ; 8B9C
    STA $93                     ; 8B9F
    LDA $0E25,X                 ; 8BA1
    JMP RunSoundStream          ; 8BA4
B1BC_8BA7:
    CPX #$02                    ; 8BA7
    BEQ B1BC_8C1C               ; 8BA9
    BCS B1BC_8B80               ; 8BAB
    LDA $0E25,X                 ; 8BAD
    AND #$41                    ; 8BB0
    BNE B1BC_8B80               ; 8BB2
    LDA $0ECD,X                 ; 8BB4
    BMI B1BC_8BDD               ; 8BB7
    LDA $0E1F,X                 ; 8BB9
    STA $94                     ; 8BBC
    LDA $0ECD,X                 ; 8BBE
    AND #$10                    ; 8BC1
    BEQ B1BC_8BCA               ; 8BC3
    LDA $94                     ; 8BC5
    ASL A                       ; 8BC7
    STA $94                     ; 8BC8
B1BC_8BCA:
    LDA $0E13,X                 ; 8BCA
B1BC_8BCD:
    SEC                         ; 8BCD
    SBC $94                     ; 8BCE
    BEQ B1BC_8C0C               ; 8BD0
    BCS B1BC_8BCD               ; 8BD2
B1BC_8BD4:
    LDA $0E25,X                 ; 8BD4
    AND #$06                    ; 8BD7
    CMP #$06                    ; 8BD9
    BEQ B1BC_8BEC               ; 8BDB
B1BC_8BDD:
    LDA $0E84,X                 ; 8BDD
    AND #$10                    ; 8BE0
    BEQ B1BC_8BEC               ; 8BE2
    DEC $0EBF,X                 ; 8BE4
    BNE B1BC_8BEC               ; 8BE7
    INC $0EBF,X                 ; 8BE9
B1BC_8BEC:
    DEC $0EAB,X                 ; 8BEC
    BNE B1BC_8C0B               ; 8BEF
    INC $0EAB,X                 ; 8BF1
    JSR CheckNoteRelease        ; 8BF4
    LDA $0E25,X                 ; 8BF7
    AND #$06                    ; 8BFA
    TAY                         ; 8BFC
    LDA B1BC_97CC,Y             ; 8BFD
    STA $94                     ; 8C00
    INY                         ; 8C02
    LDA B1BC_97CC,Y             ; 8C03
    STA $95                     ; 8C06
    JMP ($0094)                 ; 8C08
B1BC_8C0B:
    RTS                         ; 8C0B
B1BC_8C0C:
    LDA $0EA3,X                 ; 8C0C
    STA $9E                     ; 8C0F
    LDA $0EA6,X                 ; 8C11
    STA $9F                     ; 8C14
    JSR RecordPeriodHistory     ; 8C16
    JMP B1BC_8BD4               ; 8C19
B1BC_8C1C:
    INC $0E76                   ; 8C1C
    LDA $0E76                   ; 8C1F
    AND #$40                    ; 8C22
    BNE B1BC_8C47               ; 8C24
    LDA $0E76                   ; 8C26
    AND #$0F                    ; 8C29
    BNE B1BC_8C47               ; 8C2B
    LDA $0E73,X                 ; 8C2D
    BEQ B1BC_8C47               ; 8C30
    CMP #$80                    ; 8C32
    BCS B1BC_8C47               ; 8C34
    LDA $0E9B                   ; 8C36
    SEC                         ; 8C39
    SBC #$40                    ; 8C3A
    BCC B1BC_8C47               ; 8C3C
    STA $0E9B                   ; 8C3E
; data region $378C41-$378C46 (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $8D,$08,$40,$20,$AA,$96
B1BC_8C47:
    RTS                         ; 8C47
StartVolumeEnvelope:
; picks the channel's envelope from a pointer table and steps it
    LDA $0EA9,X                 ; 8C48
    ASL A                       ; 8C4B
    TAY                         ; 8C4C
    LDA B1BC_9844,Y             ; 8C4D
    STA $94                     ; 8C50
    INY                         ; 8C52
    LDA B1BC_9844,Y             ; 8C53
    STA $95                     ; 8C56
B1BC_8C58:
    LDA $0EAD,X                 ; 8C58
    TAY                         ; 8C5B
    LDA ($94),Y                 ; 8C5C
    CMP #$FB                    ; 8C5E
    BCS B1BC_8CBD               ; 8C60
    CMP #$10                    ; 8C62
    BCC B1BC_8C6D               ; 8C64
    LSR A                       ; 8C66
    LSR A                       ; 8C67
    LSR A                       ; 8C68
    LSR A                       ; 8C69
    STA $0EAB,X                 ; 8C6A
B1BC_8C6D:
    INC $0EAD,X                 ; 8C6D
    LDA ($94),Y                 ; 8C70
    AND #$0F                    ; 8C72
    BEQ SetChannelVolume        ; 8C74
    SEC                         ; 8C76
    SBC $0ED1,X                 ; 8C77
    BCC B1BC_8C80               ; 8C7A
    BEQ B1BC_8C80               ; 8C7C
    BNE SetChannelVolume        ; 8C7E
B1BC_8C80:
    LDA #$01                    ; 8C80
SetChannelVolume:
; stores A as the channel volume $0E6D,X, then WriteChannelVolume
    STA $0E6D,X                 ; 8C82
WriteChannelVolume:
; volume $0E6D,X less $0E7F,X, ORed with the duty, to the channel's volume register
    ORA $0E6D,X                 ; 8C85
    BEQ B1BC_8C92               ; 8C88
    SEC                         ; 8C8A
    SBC $0E7F,X                 ; 8C8B
    BCC B1BC_8CAF               ; 8C8E
    BEQ B1BC_8CAF               ; 8C90
B1BC_8C92:
    STA $94                     ; 8C92
    LDA $0E84,X                 ; 8C94
    AND #$20                    ; 8C97
    BNE B1BC_8CB3               ; 8C99
    LDA $94                     ; 8C9B
    ORA $0E79,X                 ; 8C9D
B1BC_8CA0:
    JSR GetChannelApuOffset     ; 8CA0
    BCS B1BC_8CAB               ; 8CA3
    STA SQ1_VOL,X               ; 8CA5
    JSR SoundDelay              ; 8CA8
B1BC_8CAB:
    LDX $0E6A                   ; 8CAB
    RTS                         ; 8CAE
B1BC_8CAF:
    LDA #$01                    ; 8CAF
    BNE B1BC_8C92               ; 8CB1
B1BC_8CB3:
    LDA $0ECB,X                 ; 8CB3
    AND #$F0                    ; 8CB6
    ORA $94                     ; 8CB8
    JMP B1BC_8CA0               ; 8CBA
B1BC_8CBD:
    CMP #$FE                    ; 8CBD
    BEQ B1BC_8CCF               ; 8CBF
    BCS B1BC_8D42               ; 8CC1
    INC $0EAD,X                 ; 8CC3
    LDA $0EAD,X                 ; 8CC6
    STA $0EB1,X                 ; 8CC9
    JMP B1BC_8C58               ; 8CCC
B1BC_8CCF:
    INY                         ; 8CCF
    INC $0EAF,X                 ; 8CD0
    LDA ($94),Y                 ; 8CD3
    CMP $0EAF,X                 ; 8CD5
    BNE B1BC_8CEB               ; 8CD8
    LDA #$00                    ; 8CDA
    STA $0EAF,X                 ; 8CDC
    STA $0EB1,X                 ; 8CDF
    INC $0EAD,X                 ; 8CE2
    INC $0EAD,X                 ; 8CE5
    JMP B1BC_8C58               ; 8CE8
B1BC_8CEB:
    LDA $0EB1,X                 ; 8CEB
    STA $0EAD,X                 ; 8CEE
    JMP B1BC_8C58               ; 8CF1
B1BC_8CF4:
; data region $378CF4-$378D07 (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $DE,$AD,$0E,$30,$49,$DE,$6D,$0E,$30,$06,$BD,$6D,$0E,$4C,$82,$8C
    .byte $FE,$6D,$0E,$60
B1BC_8D08:
    LDA $0E25,X                 ; 8D08
    AND #$02                    ; 8D0B
    BNE B1BC_8D59               ; 8D0D
CheckNoteRelease:
; once the note time $0E13,X drops below the release point sets bits 1-2 of $0E25,X and may pick a release volume
    LDA $0E25,X                 ; 8D0F
    AND #$06                    ; 8D12
    CMP #$06                    ; 8D14
    BEQ B1BC_8D4C               ; 8D16
    LDA $0E13,X                 ; 8D18
    CMP $0EB3,X                 ; 8D1B
    BCS B1BC_8D4C               ; 8D1E
    LDA $0E25,X                 ; 8D20
    ORA #$06                    ; 8D23
    STA $0E25,X                 ; 8D25
    LDA $0ECB,X                 ; 8D28
    AND #$0C                    ; 8D2B
    BNE B1BC_8D4D               ; 8D2D
    JMP SelectReleaseVolumeFlags; 8D2F
SelectReleaseVolumeFlags:
; at the release: sets $0E84,X bit 5 if bit 1 of $0ECB,X is set
    LDA $0ECB,X                 ; 8D32
    AND #$02                    ; 8D35
    BEQ B1BC_8D41               ; 8D37
    LDA $0E84,X                 ; 8D39
    ORA #$20                    ; 8D3C
    STA $0E84,X                 ; 8D3E
B1BC_8D41:
    RTS                         ; 8D41
B1BC_8D42:
    LDA $0E25,X                 ; 8D42
    ORA #$04                    ; 8D45
    AND #$FD                    ; 8D47
    STA $0E25,X                 ; 8D49
B1BC_8D4C:
    RTS                         ; 8D4C
B1BC_8D4D:
    LSR A                       ; 8D4D
    LSR A                       ; 8D4E
    STA $94                     ; 8D4F
    JSR SelectReleaseVolumeFlags; 8D51
    LDA $94                     ; 8D54
    JMP SetChannelVolume        ; 8D56
B1BC_8D59:
    LDA $0ECD,X                 ; 8D59
    BMI B1BC_8D88               ; 8D5C
    STY $94                     ; 8D5E
    LDA $0ECD,X                 ; 8D60
    AND #$0F                    ; 8D63
    STA $96                     ; 8D65
    LDA $0ECF,X                 ; 8D67
    SEC                         ; 8D6A
    SBC #$01                    ; 8D6B
    AND #$03                    ; 8D6D
    SEC                         ; 8D6F
    SBC $96                     ; 8D70
    AND #$03                    ; 8D72
    CPX #$01                    ; 8D74
    BNE B1BC_8D7A               ; 8D76
    ORA #$04                    ; 8D78
B1BC_8D7A:
    TAY                         ; 8D7A
    LDA $0ED3,Y                 ; 8D7B
    STA $9E                     ; 8D7E
    LDA $0EDB,Y                 ; 8D80
    STA $9F                     ; 8D83
    JSR WritePeriodRegisters    ; 8D85
B1BC_8D88:
    LDA $0ECB,X                 ; 8D88
    AND #$0C                    ; 8D8B
    BNE B1BC_8D4C               ; 8D8D
    LDA $0EA9,X                 ; 8D8F
    BMI B1BC_8DB9               ; 8D92
    LDA $0EAD,X                 ; 8D94
    BMI B1BC_8DB9               ; 8D97
    DEC $0EB9,X                 ; 8D99
    BEQ B1BC_8DA1               ; 8D9C
    JMP StartVolumeEnvelope     ; 8D9E
B1BC_8DA1:
    INC $0ED1,X                 ; 8DA1
    LDA $0ED1,X                 ; 8DA4
    CMP #$10                    ; 8DA7
    BCC B1BC_8DB0               ; 8DA9
    LDA #$0F                    ; 8DAB
    STA $0ED1,X                 ; 8DAD
B1BC_8DB0:
    LDA $0EB7,X                 ; 8DB0
    STA $0EB9,X                 ; 8DB3
    JMP StartVolumeEnvelope     ; 8DB6
B1BC_8DB9:
    DEC $0EB9,X                 ; 8DB9
    BNE B1BC_8D4C               ; 8DBC
    LDA $0EB7,X                 ; 8DBE
    STA $0EB9,X                 ; 8DC1
    DEC $0E6D,X                 ; 8DC4
    BMI B1BC_8DD2               ; 8DC7
    LDA #$01                    ; 8DC9
    CMP $0E6D,X                 ; 8DCB
    BEQ B1BC_8DD2               ; 8DCE
    BCS B1BC_8DD8               ; 8DD0
B1BC_8DD2:
    LDA $0E6D,X                 ; 8DD2
    JMP WriteChannelVolume      ; 8DD5
B1BC_8DD8:
    INC $0E6D,X                 ; 8DD8
    RTS                         ; 8DDB
StepPitchEnvelope:
; pitch-envelope table $9844 (index $0EC3,X): step scaled and added to or taken from the base period; $FB-$FF loop/end codes
    LDA $0EC3,X                 ; 8DDC
    ASL A                       ; 8DDF
    TAY                         ; 8DE0
    LDA B1BC_9844,Y             ; 8DE1
    STA $94                     ; 8DE4
    INY                         ; 8DE6
    LDA B1BC_9844,Y             ; 8DE7
    STA $95                     ; 8DEA
    LDA $0EC5,X                 ; 8DEC
    TAY                         ; 8DEF
    LDA ($94),Y                 ; 8DF0
    CMP #$FB                    ; 8DF2
    BCS B1BC_8E68               ; 8DF4
    CMP #$10                    ; 8DF6
    BCC B1BC_8E01               ; 8DF8
    LSR A                       ; 8DFA
    LSR A                       ; 8DFB
    LSR A                       ; 8DFC
    LSR A                       ; 8DFD
    STA $0EBF,X                 ; 8DFE
B1BC_8E01:
    INC $0EC5,X                 ; 8E01
    LDA ($94),Y                 ; 8E04
    AND #$0F                    ; 8E06
    STA $94                     ; 8E08
    CMP #$08                    ; 8E0A
    BCS B1BC_8E15               ; 8E0C
    JSR ScalePitchStep          ; 8E0E
    JSR AddToBasePeriod         ; 8E11
    RTS                         ; 8E14
B1BC_8E15:
    LDA #$10                    ; 8E15
    SEC                         ; 8E17
    SBC $94                     ; 8E18
    STA $94                     ; 8E1A
    JSR ScalePitchStep          ; 8E1C
    JSR SubtractFromBasePeriod  ; 8E1F
    RTS                         ; 8E22
ScalePitchStep:
; $94 = $94 * the channel's pitch step multiplier by repeated addition
    LDA $0EC1,X                 ; 8E23
    TAX                         ; 8E26
    LDA $94                     ; 8E27
B1BC_8E29:
    DEX                         ; 8E29
    BEQ B1BC_8E32               ; 8E2A
    CLC                         ; 8E2C
    ADC $94                     ; 8E2D
    JMP B1BC_8E29               ; 8E2F
B1BC_8E32:
    LDX $0E6A                   ; 8E32
    STA $94                     ; 8E35
    RTS                         ; 8E37
AddToBasePeriod:
; $9E/$9F = the channel's base period + A
    CLC                         ; 8E38
    ADC $0EA3,X                 ; 8E39
    STA $9E                     ; 8E3C
    BCC B1BC_8E48               ; 8E3E
    LDA $0EA6,X                 ; 8E40
    STA $9F                     ; 8E43
    INC $9F                     ; 8E45
    RTS                         ; 8E47
B1BC_8E48:
    LDA $0EA6,X                 ; 8E48
    STA $9F                     ; 8E4B
    RTS                         ; 8E4D
SubtractFromBasePeriod:
; $9E/$9F = the channel's base period - $94
    LDA $0EA3,X                 ; 8E4E
    SEC                         ; 8E51
    SBC $94                     ; 8E52
    BCS B1BC_8E60               ; 8E54
    STA $9E                     ; 8E56
    LDA $0EA6,X                 ; 8E58
    STA $9F                     ; 8E5B
    DEC $9F                     ; 8E5D
    RTS                         ; 8E5F
B1BC_8E60:
    STA $9E                     ; 8E60
    LDA $0EA6,X                 ; 8E62
    STA $9F                     ; 8E65
    RTS                         ; 8E67
B1BC_8E68:
    CMP #$FE                    ; 8E68
    BEQ B1BC_8E7A               ; 8E6A
    BCS B1BC_8E9F               ; 8E6C
    INC $0EC5,X                 ; 8E6E
    LDA $0EC5,X                 ; 8E71
    STA $0EC7,X                 ; 8E74
    JMP StepPitchEnvelope       ; 8E77
B1BC_8E7A:
    INY                         ; 8E7A
    INC $0EC9,X                 ; 8E7B
    LDA ($94),Y                 ; 8E7E
    CMP $0EC9,X                 ; 8E80
    BNE B1BC_8E96               ; 8E83
    LDA #$00                    ; 8E85
    STA $0EC9,X                 ; 8E87
    STA $0EC7,X                 ; 8E8A
    INC $0EC5,X                 ; 8E8D
    INC $0EC5,X                 ; 8E90
    JMP StepPitchEnvelope       ; 8E93
B1BC_8E96:
    LDA $0EC7,X                 ; 8E96
    STA $0EC5,X                 ; 8E99
    JMP StepPitchEnvelope       ; 8E9C
B1BC_8E9F:
    LDA #$FF                    ; 8E9F
    STA $0EBF,X                 ; 8EA1
    RTS                         ; 8EA4
RunSoundStream:
; sound driver: bit 0 of the channel flags (in A) picks ParseCommandsFormat1 or ParseCommandsFormat0 for the data at ($F0),Y (same code as RunSoundStream in the menu and other games); Smart Monkey bank 0EC $84A6
    LSR A                       ; 8EA5
    BCC ParseCommandsFormat0    ; 8EA6
    JMP ParseCommandsFormat1    ; 8EA8
ParseCommandsFormat0:
; sound driver: channel data in format 0: $C0-$FF commands through a four-word pointer table, other bytes are notes (StartNote); the noise channel has its own $Dx/$Ex/$Fx decoding (same code as ParseCommandsFormat0 in other games); Smart Monkey bank 0EC $84AC
    LDA $0E6A                   ; 8EAB
    CMP #$03                    ; 8EAE
    BEQ B1BC_8ED8               ; 8EB0
    LDA ($92),Y                 ; 8EB2
    AND #$F0                    ; 8EB4
    CMP #$C0                    ; 8EB6
    BCS B1BC_8EBD               ; 8EB8
    JMP StartNote               ; 8EBA
B1BC_8EBD:
    AND #$30                    ; 8EBD
    LSR A                       ; 8EBF
    LSR A                       ; 8EC0
    LSR A                       ; 8EC1
    TAX                         ; 8EC2
    LDA B1BC_97E0,X             ; 8EC3
    STA $94                     ; 8EC6
    INX                         ; 8EC8
    LDA B1BC_97E0,X             ; 8EC9
    STA $95                     ; 8ECC
    LDX $0E6A                   ; 8ECE
    LDA ($92),Y                 ; 8ED1
    AND #$0F                    ; 8ED3
    JMP ($0094)                 ; 8ED5
B1BC_8ED8:
    LDA ($92),Y                 ; 8ED8
    AND #$F0                    ; 8EDA
    CMP #$F0                    ; 8EDC
    BNE B1BC_8EEE               ; 8EDE
    LDA ($92),Y                 ; 8EE0
    AND #$0F                    ; 8EE2
    CMP #$0B                    ; 8EE4
    BCS B1BC_8EEB               ; 8EE6
    JMP SetNoteLengthFromStream ; 8EE8
B1BC_8EEB:
    JMP RunStreamControl        ; 8EEB
B1BC_8EEE:
    CMP #$E0                    ; 8EEE
    BEQ B1BC_8F34               ; 8EF0
    CMP #$D0                    ; 8EF2
    BEQ B1BC_8EF9               ; 8EF4
    JMP SetNoteLengthFromStream ; 8EF6
B1BC_8EF9:
    LDA ($92),Y                 ; 8EF9
    AND #$0F                    ; 8EFB
    STA $0E1F,X                 ; 8EFD
    LDA $0E25,X                 ; 8F00
    AND #$7F                    ; 8F03
    STA $0E25,X                 ; 8F05
    INY                         ; 8F08
    JMP B1BC_8ED8               ; 8F09
PlayDrumNote:
; sound driver: noise-channel note: high nibble $F stops the DMC (SND_CHN $0F), $C is a rest, other values through a drum table to a sound number: $37 and up PlayDmcSample, lower ones PlayDrumSound; with the drum-kit flag (bit 7) nibble + kit offset picks the DMC sample directly; Smart Monkey bank 0EC $850D
    LDA ($92),Y                 ; 8F0C
    LSR A                       ; 8F0E
    .byte $4A,$4A,$4A,$C9,$0F,$D0,$06,$A9,$0F,$8D,$15,$40,$60,$C9,$0C,$D0
    .byte $01,$60,$AA,$AD,$28,$0E,$30,$38,$BD
; data region $378F28-$378F33 (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $BA,$97,$AE,$6A,$0E,$C9,$37,$B0,$35,$4C,$F9,$96
B1BC_8F34:
    LDA $0E25,X                 ; 8F34
    ORA #$80                    ; 8F37
    STA $0E25,X                 ; 8F39
    LDA ($92),Y                 ; 8F3C
    AND #$0F                    ; 8F3E
    CMP #$04                    ; 8F40
    BNE B1BC_8F4D               ; 8F42
    LDA #$03                    ; 8F44
    STA $0E96                   ; 8F46
B1BC_8F49:
    INY                         ; 8F49
    JMP B1BC_8ED8               ; 8F4A
B1BC_8F4D:
    CMP #$03                    ; 8F4D
    BNE B1BC_8F56               ; 8F4F
    LDA #$0F                    ; 8F51
    STA $0E96                   ; 8F53
B1BC_8F56:
    BNE B1BC_8F49               ; 8F56
    LDA #$1B                    ; 8F58
    STA $0E96                   ; 8F5A
    BNE B1BC_8F49               ; 8F5D
    TXA                         ; 8F5F
    CLC                         ; 8F60
    ADC $0E96                   ; 8F61
    BNE B1BC_8F6F               ; 8F64
PlayDmcSample:
; sound driver: A = sound number $37+: minus $35, times 4 indexes the DMC table: SND_CHN $0F, then DMC_FREQ/RAW/START/LEN, SND_CHN $1F; X = 3; Smart Monkey bank 0EC $8567
    SEC                         ; 8F66
    SBC #$35                    ; 8F67
    STA $0E70                   ; 8F69
    LDA $0E70                   ; 8F6C
B1BC_8F6F:
    ASL A                       ; 8F6F
    ASL A                       ; 8F70
    TAX                         ; 8F71
    LDA #$0F                    ; 8F72
    STA SND_CHN                 ; 8F74
    LDA B1BC_9A0E,X             ; 8F77
    STA DMC_FREQ                ; 8F7A
    LDA B1BC_9A0F,X             ; 8F7D
    STA DMC_RAW                 ; 8F80
    LDA B1BC_9A10,X             ; 8F83
    STA DMC_START               ; 8F86
    LDA B1BC_9A11,X             ; 8F89
    STA DMC_LEN                 ; 8F8C
    LDA #$1F                    ; 8F8F
    STA SND_CHN                 ; 8F91
    LDX #$03                    ; 8F94
    RTS                         ; 8F96
ParseCommandsFormat1:
; sound driver: channel data in format 1: $F0-$FA note lengths, $FB-$FF flow commands (RunStreamControl), high nibble 0 sets length/duty/sweep (same code as ParseCommandsFormat1 in other games); Smart Monkey bank 0EC $8598
    LDA ($92),Y                 ; 8F97
    CMP #$E6                    ; 8F99
    BCS B1BC_8FA0               ; 8F9B
    JMP B1BC_8FB5               ; 8F9D
B1BC_8FA0:
    CMP #$F0                    ; 8FA0
    BCC B1BC_8FB1               ; 8FA2
    AND #$0F                    ; 8FA4
    CMP #$0B                    ; 8FA6
    BCC B1BC_8FAD               ; 8FA8
    JMP RunStreamControl        ; 8FAA
B1BC_8FAD:
    LDA ($92),Y                 ; 8FAD
    BNE B1BC_8FB5               ; 8FAF
B1BC_8FB1:
    CPX #$05                    ; 8FB1
    BEQ B1BC_8FB5               ; 8FB3
B1BC_8FB5:
    AND #$F0                    ; 8FB5
    CMP #$00                    ; 8FB7
    BNE B1BC_902E               ; 8FB9
    LDA ($92),Y                 ; 8FBB
    AND #$0F                    ; 8FBD
    BNE B1BC_8FC4               ; 8FBF
    JMP B1BC_902E               ; 8FC1
B1BC_8FC4:
    STA $0E1F,X                 ; 8FC4
    LDA $0E25,X                 ; 8FC7
    AND #$F9                    ; 8FCA
    STA $0E25,X                 ; 8FCC
    INY                         ; 8FCF
    LDA ($92),Y                 ; 8FD0
    CPX #$02                    ; 8FD2
    BEQ B1BC_901C               ; 8FD4
    CPX #$05                    ; 8FD6
    BNE B1BC_8FE2               ; 8FD8
    LDA #$30                    ; 8FDA
    STA $0E79,X                 ; 8FDC
    JMP B1BC_9026               ; 8FDF
B1BC_8FE2:
    STA $0E79,X                 ; 8FE2
    INY                         ; 8FE5
    LDA ($92),Y                 ; 8FE6
    CMP #$88                    ; 8FE8
    BEQ B1BC_900F               ; 8FEA
    LDA $0E25,X                 ; 8FEC
    ORA #$80                    ; 8FEF
    STA $0E25,X                 ; 8FF1
    LDA ($92),Y                 ; 8FF4
B1BC_8FF6:
    CPX #$04                    ; 8FF6
    BNE B1BC_8FFD               ; 8FF8
    STA $0E8C                   ; 8FFA
B1BC_8FFD:
    JSR GetChannelApuOffset     ; 8FFD
    BCS B1BC_9008               ; 9000
    STA SQ1_SWEEP,X             ; 9002
    JSR SoundDelay              ; 9005
B1BC_9008:
    LDX $0E6A                   ; 9008
    INY                         ; 900B
B1BC_900C:
    JMP ParseCommandsFormat1    ; 900C
B1BC_900F:
    LDA $0E25,X                 ; 900F
    AND #$7F                    ; 9012
    STA $0E25,X                 ; 9014
    LDA #$7F                    ; 9017
    JMP B1BC_8FF6               ; 9019
B1BC_901C:
    STA TRI_LINEAR              ; 901C
    JSR SoundDelay              ; 901F
    INY                         ; 9022
    JMP ParseCommandsFormat1    ; 9023
B1BC_9026:
    CMP #$00                    ; 9026
    BNE B1BC_900C               ; 9028
    INY                         ; 902A
    JMP ParseCommandsFormat1    ; 902B
B1BC_902E:
    CPX #$05                    ; 902E
    BNE B1BC_9039               ; 9030
    LDA ($92),Y                 ; 9032
    CMP #$10                    ; 9034
    BNE B1BC_9039               ; 9036
    INY                         ; 9038
B1BC_9039:
    LDA $0E1F,X                 ; 9039
    STA $0E13,X                 ; 903C
    LDA ($92),Y                 ; 903F
    CPX #$02                    ; 9041
    BEQ B1BC_9068               ; 9043
    LSR A                       ; 9045
    LSR A                       ; 9046
    LSR A                       ; 9047
    LSR A                       ; 9048
    STA $0E73,X                 ; 9049
    CPX #$05                    ; 904C
    BEQ B1BC_905A               ; 904E
    LDA $0E79,X                 ; 9050
    AND #$10                    ; 9053
    BEQ B1BC_9084               ; 9055
    LDA $0E73,X                 ; 9057
B1BC_905A:
    ORA $0E79,X                 ; 905A
B1BC_905D:
    JSR GetChannelApuOffset     ; 905D
    BCS B1BC_9068               ; 9060
    STA SQ1_VOL,X               ; 9062
    JSR SoundDelay              ; 9065
B1BC_9068:
    LDX $0E6A                   ; 9068
    LDA ($92),Y                 ; 906B
    AND #$0F                    ; 906D
    CPX #$05                    ; 906F
    BEQ B1BC_907C               ; 9071
    STA $9F                     ; 9073
    LDA ($92),Y                 ; 9075
    BEQ B1BC_907C               ; 9077
    INY                         ; 9079
    LDA ($92),Y                 ; 907A
B1BC_907C:
    STA $9E                     ; 907C
    JSR WriteChannelPeriod      ; 907E
    JMP SaveChannelReadPointer  ; 9081
B1BC_9084:
    LDA $0E79,X                 ; 9084
    JMP B1BC_905D               ; 9087
B1BC_908A:
    LDA ($92),Y                 ; 908A
    AND #$0F                    ; 908C
    TAX                         ; 908E
    INX                         ; 908F
    LDA #$00                    ; 9090
    STA $0E76                   ; 9092
    LDA $0E75                   ; 9095
    STA $94                     ; 9098
    BEQ B1BC_90B3               ; 909A
    CMP #$80                    ; 909C
    BCS B1BC_90CA               ; 909E
    INC $94                     ; 90A0
    LDA $94                     ; 90A2
B1BC_90A4:
    DEX                         ; 90A4
    BEQ B1BC_90AF               ; 90A5
    CLC                         ; 90A7
    ADC $94                     ; 90A8
    BCS B1BC_90B3               ; 90AA
    JMP B1BC_90A4               ; 90AC
B1BC_90AF:
    CMP #$80                    ; 90AF
    BCC B1BC_90B5               ; 90B1
B1BC_90B3:
    LDA #$90                    ; 90B3
B1BC_90B5:
    STA TRI_LINEAR              ; 90B5
    JSR SoundDelay              ; 90B8
    STA $0E9B                   ; 90BB
    LDX $0E6A                   ; 90BE
    LDA $0E84,X                 ; 90C1
    BPL B1BC_90C7               ; 90C4
    RTS                         ; 90C6
B1BC_90C7:
    JMP B1BC_9168               ; 90C7
B1BC_90CA:
    SEC                         ; 90CA
    SBC #$80                    ; 90CB
    JMP B1BC_90B5               ; 90CD
B1BC_90D0:
    LDA #$01                    ; 90D0
    STA $0EAB,X                 ; 90D2
    LDA $0E73,X                 ; 90D5
    JSR SetChannelVolume        ; 90D8
    LDA $0EA9,X                 ; 90DB
    AND #$0F                    ; 90DE
    STA $0EAD,X                 ; 90E0
    LDA $0E25,X                 ; 90E3
    AND #$BB                    ; 90E6
    ORA #$02                    ; 90E8
    STA $0E25,X                 ; 90EA
    LDA $0E84,X                 ; 90ED
    AND #$DF                    ; 90F0
    STA $0E84,X                 ; 90F2
    JMP B1BC_9168               ; 90F5
SelectNoteVolumeFlags:
; at a note start: $0E84,X bit 5 = bit 0 of $0ECB,X
    LDA $0E84,X                 ; 90F8
    AND #$DF                    ; 90FB
    STA $0E84,X                 ; 90FD
    LDA $0ECB,X                 ; 9100
    LSR A                       ; 9103
    BCC B1BC_910E               ; 9104
    LDA $0E84,X                 ; 9106
    ORA #$20                    ; 9109
    STA $0E84,X                 ; 910B
B1BC_910E:
    RTS                         ; 910E
B1BC_910F:
    AND #$7F                    ; 910F
    STA $96                     ; 9111
    TXA                         ; 9113
    SEC                         ; 9114
    SBC $96                     ; 9115
    BCS B1BC_9181               ; 9117
    SEC                         ; 9119
    SBC #$E8                    ; 911A
    TAX                         ; 911C
    LDA B1BC_97E8,X             ; 911D
    STA $9E                     ; 9120
    INX                         ; 9122
    LDA B1BC_97E8,X             ; 9123
    STA $9F                     ; 9126
    JMP B1BC_918D               ; 9128
StartNote:
; sound driver: note byte: SetNoteLengthFromStream; the triangle channel (2) goes to its own path, else SelectNoteVolumeFlags and the envelopes restart; then the period (same code as StartNote in other games); Smart Monkey bank 0EC $872C
    JSR SetNoteLengthFromStream ; 912B
    CPX #$02                    ; 912E
    BNE B1BC_9135               ; 9130
    JMP B1BC_908A               ; 9132
B1BC_9135:
    JSR SelectNoteVolumeFlags   ; 9135
    LDA $0EA9,X                 ; 9138
    BMI B1BC_90D0               ; 913B
    LDA #$00                    ; 913D
    STA $0ED1,X                 ; 913F
    STA $0EAD,X                 ; 9142
    STA $0EB1,X                 ; 9145
    STA $0EAF,X                 ; 9148
    STA $0EAB,X                 ; 914B
    INC $0EAB,X                 ; 914E
    STY $96                     ; 9151
    JSR StartVolumeEnvelope     ; 9153
    LDY $96                     ; 9156
    LDA $0E25,X                 ; 9158
    AND #$B9                    ; 915B
    STA $0E25,X                 ; 915D
    LDA $0E84,X                 ; 9160
    AND #$DF                    ; 9163
    STA $0E84,X                 ; 9165
B1BC_9168:
    LDA ($92),Y                 ; 9168
    AND #$F0                    ; 916A
    LSR A                       ; 916C
    LSR A                       ; 916D
    LSR A                       ; 916E
    TAX                         ; 916F
    TYA                         ; 9170
    PHA                         ; 9171
    LDY $0E6A                   ; 9172
    LDA $0EA0,Y                 ; 9175
    BEQ B1BC_9182               ; 9178
    BMI B1BC_910F               ; 917A
    TXA                         ; 917C
    CLC                         ; 917D
    ADC $0EA0,Y                 ; 917E
B1BC_9181:
    TAX                         ; 9181
B1BC_9182:
    LDA B1BC_9800,X             ; 9182
    STA $9E                     ; 9185
    INX                         ; 9187
    LDA B1BC_9800,X             ; 9188
    STA $9F                     ; 918B
B1BC_918D:
    PLA                         ; 918D
    TAY                         ; 918E
    LDX $0E6A                   ; 918F
    LDA $0E9D,X                 ; 9192
    TAX                         ; 9195
B1BC_9196:
    CPX #$05                    ; 9196
    BEQ B1BC_91A1               ; 9198
    LSR $9F                     ; 919A
    ROR $9E                     ; 919C
    INX                         ; 919E
    BNE B1BC_9196               ; 919F
B1BC_91A1:
    LDX $0E6A                   ; 91A1
    LDA $9E                     ; 91A4
    STA $0EA3,X                 ; 91A6
    LDA $9F                     ; 91A9
    STA $0EA6,X                 ; 91AB
    CPX #$02                    ; 91AE
    BEQ B1BC_91CD               ; 91B0
    LDA $0ECD,X                 ; 91B2
    BMI B1BC_91BA               ; 91B5
    JSR RecordPeriodHistory     ; 91B7
B1BC_91BA:
    LDA $0E84,X                 ; 91BA
    AND #$10                    ; 91BD
    BEQ B1BC_91CD               ; 91BF
    LDA $0EBD,X                 ; 91C1
    BNE B1BC_91CD               ; 91C4
    TYA                         ; 91C6
    PHA                         ; 91C7
    JSR StepPitchEnvelope       ; 91C8
    PLA                         ; 91CB
    TAY                         ; 91CC
B1BC_91CD:
    JSR WriteChannelPeriod      ; 91CD
    JMP SaveChannelReadPointer  ; 91D0
WriteChannelPeriod:
; ApplyPeriodOffset, then the period $9F (with length bit $08, only on a change) and $9E to the channel's SQ1_HI/LO
    CPX #$05                    ; 91D3
    BEQ WritePeriodRegisters    ; 91D5
    JSR ApplyPeriodOffset       ; 91D7
    CPX #$02                    ; 91DA
    BEQ WritePeriodRegisters    ; 91DC
    LDA $0E84,X                 ; 91DE
    AND #$10                    ; 91E1
    BEQ B1BC_91ED               ; 91E3
    LDA $0EBF,X                 ; 91E5
    CMP #$FF                    ; 91E8
    BNE B1BC_91ED               ; 91EA
    RTS                         ; 91EC
B1BC_91ED:
    LDA $9F                     ; 91ED
    CMP $0E67,X                 ; 91EF
    BNE B1BC_9206               ; 91F2
    LDA $0E25,X                 ; 91F4
    AND #$81                    ; 91F7
    CMP #$81                    ; 91F9
    BEQ WritePeriodRegisters    ; 91FB
    LDA $0E79,X                 ; 91FD
    AND #$10                    ; 9200
    BNE B1BC_9216               ; 9202
WritePeriodRegisters:
; entry inside WriteChannelPeriod that skips the change test: $9F (| $08) to SQ1_HI ($0E67,X kept) and $9E to SQ1_LO
    LDA $9F                     ; 9204
B1BC_9206:
    STA $0E67,X                 ; 9206
    ORA #$08                    ; 9209
    JSR GetChannelApuOffset     ; 920B
    BCS B1BC_9216               ; 920E
    STA SQ1_HI,X                ; 9210
    JSR SoundDelay              ; 9213
B1BC_9216:
    LDA $9E                     ; 9216
    LDX $0E6A                   ; 9218
    CPX #$02                    ; 921B
    BCS B1BC_9222               ; 921D
    STA $0EBB,X                 ; 921F
B1BC_9222:
    JSR GetChannelApuOffset     ; 9222
    BCS B1BC_922D               ; 9225
    STA SQ1_LO,X                ; 9227
    JSR SoundDelay              ; 922A
B1BC_922D:
    LDX $0E6A                   ; 922D
    RTS                         ; 9230
RecordPeriodHistory:
; stores the period $9E/$9F in the channel's 4-entry history ring, index + 1 mod 4
    STY $94                     ; 9231
    LDA $0ECF,X                 ; 9233
    CPX #$01                    ; 9236
    BNE B1BC_923C               ; 9238
    ORA #$04                    ; 923A
B1BC_923C:
    TAY                         ; 923C
    LDA $9F                     ; 923D
    STA $0EDB,Y                 ; 923F
    LDA $9E                     ; 9242
    STA $0ED3,Y                 ; 9244
    LDA $0ECD,X                 ; 9247
    AND #$40                    ; 924A
    BEQ B1BC_9269               ; 924C
    LDA $0ECD,X                 ; 924E
    AND #$BF                    ; 9251
    STA $0ECD,X                 ; 9253
    LDA #$03                    ; 9256
    STA $96                     ; 9258
B1BC_925A:
    INY                         ; 925A
    LDA $9F                     ; 925B
    STA $0EDB,Y                 ; 925D
    LDA $9E                     ; 9260
    STA $0ED3,Y                 ; 9262
    DEC $96                     ; 9265
    BNE B1BC_925A               ; 9267
B1BC_9269:
    LDY $94                     ; 9269
    INC $0ECF,X                 ; 926B
    LDA $0ECF,X                 ; 926E
    AND #$03                    ; 9271
    STA $0ECF,X                 ; 9273
    RTS                         ; 9276
ApplyPeriodOffset:
; period $9E/$9F plus or minus the channel's offset $0E98,X
    LDA $0E98,X                 ; 9277
    STA $94                     ; 927A
    BEQ B1BC_928F               ; 927C
    BPL B1BC_9290               ; 927E
    AND #$7F                    ; 9280
    STA $94                     ; 9282
    LDA $9E                     ; 9284
    CLC                         ; 9286
    ADC $94                     ; 9287
    STA $9E                     ; 9289
    BCC B1BC_928F               ; 928B
    INC $9F                     ; 928D
B1BC_928F:
    RTS                         ; 928F
B1BC_9290:
    LDA $9E                     ; 9290
    SEC                         ; 9292
    SBC $94                     ; 9293
    STA $9E                     ; 9295
    BCS B1BC_929B               ; 9297
    DEC $9F                     ; 9299
B1BC_929B:
    RTS                         ; 929B
B1BC_929C:
    JSR SaveChannelReadPointer  ; 929C
    DEY                         ; 929F
    JMP PlayDrumNote            ; 92A0
SetNoteLengthFromStream:
; low nibble of the stream byte ($92),Y, then SetNoteLength
    LDA ($92),Y                 ; 92A3
    AND #$0F                    ; 92A5
SetNoteLength:
; note time = A times the channel tempo $0E1F,X
    STA $94                     ; 92A7
    BEQ B1BC_92B8               ; 92A9
    LDA $0E1F,X                 ; 92AB
B1BC_92AE:
    CLC                         ; 92AE
    ADC $0E1F,X                 ; 92AF
    DEC $94                     ; 92B2
    BNE B1BC_92AE               ; 92B4
    BEQ B1BC_92BB               ; 92B6
B1BC_92B8:
    LDA $0E1F,X                 ; 92B8
B1BC_92BB:
    STA $0E13,X                 ; 92BB
    CPX #$02                    ; 92BE
    BCS B1BC_92DD               ; 92C0
    LDA $0E84,X                 ; 92C2
    AND #$10                    ; 92C5
    BEQ B1BC_92DD               ; 92C7
    LDA $0EBD,X                 ; 92C9
    STA $0EBF,X                 ; 92CC
    INC $0EBF,X                 ; 92CF
    LDA #$00                    ; 92D2
    STA $0EC5,X                 ; 92D4
    STA $0EC9,X                 ; 92D7
    STA $0EC7,X                 ; 92DA
B1BC_92DD:
    CPX #$02                    ; 92DD
    BEQ B1BC_92F3               ; 92DF
    CPX #$03                    ; 92E1
    BEQ B1BC_929C               ; 92E3
    LDA $0EB5,X                 ; 92E5
    JSR ScaleNoteLength         ; 92E8
    STA $0EB3,X                 ; 92EB
    LDA #$01                    ; 92EE
    STA $0EB9,X                 ; 92F0
B1BC_92F3:
    RTS                         ; 92F3
ScaleNoteLength:
; note time * (A & $0F) / 16
    AND #$0F                    ; 92F4
    STA $94                     ; 92F6
    LDA #$00                    ; 92F8
    STA $96                     ; 92FA
    STA $97                     ; 92FC
B1BC_92FE:
    DEC $94                     ; 92FE
    BMI B1BC_9310               ; 9300
    CLC                         ; 9302
    LDA $0E13,X                 ; 9303
    ADC $96                     ; 9306
    STA $96                     ; 9308
    BCC B1BC_92FE               ; 930A
    INC $97                     ; 930C
    BNE B1BC_92FE               ; 930E
B1BC_9310:
    ASL A                       ; 9310
    ROL $97                     ; 9311
    ASL A                       ; 9313
    ROL $97                     ; 9314
    ASL A                       ; 9316
    ROL $97                     ; 9317
    ASL A                       ; 9319
    ROL $97                     ; 931A
    LDA $97                     ; 931C
    RTS                         ; 931E
GetChannelApuOffset:
; X = APU register offset of channel X (0,4,8,C,0,C); carry set for channel 0 while channel 4 plays
    PHA                         ; 931F
    CPX #$00                    ; 9320
    BEQ B1BC_932B               ; 9322
B1BC_9324:
    CLC                         ; 9324
B1BC_9325:
    LDA B1BC_97C6,X             ; 9325
    TAX                         ; 9328
    PLA                         ; 9329
    RTS                         ; 932A
B1BC_932B:
    LDA $0E1D                   ; 932B
    BEQ B1BC_9324               ; 932E
    SEC                         ; 9330
    BNE B1BC_9325               ; 9331
B1BC_9333:
    JSR SetNoteLength           ; 9333
    LDA #$00                    ; 9336
    CPX #$02                    ; 9338
    BNE B1BC_9342               ; 933A
    JSR SilenceTriangle         ; 933C
    JMP B1BC_934F               ; 933F
B1BC_9342:
    LDA #$30                    ; 9342
    JSR GetChannelApuOffset     ; 9344
    BCS B1BC_934F               ; 9347
    STA SQ1_VOL,X               ; 9349
    JSR SoundDelay              ; 934C
B1BC_934F:
    LDX $0E6A                   ; 934F
    LDA $0E25,X                 ; 9352
    ORA #$40                    ; 9355
    STA $0E25,X                 ; 9357
    JMP SaveChannelReadPointer  ; 935A
B1BC_935D:
    STA $0E1F,X                 ; 935D
    INY                         ; 9360
    LDA ($92),Y                 ; 9361
    CPX #$02                    ; 9363
    BEQ B1BC_93BC               ; 9365
    AND #$F0                    ; 9367
    STA $0E79,X                 ; 9369
    LDA ($92),Y                 ; 936C
    AND #$0F                    ; 936E
    STA $0E73,X                 ; 9370
    INY                         ; 9373
    LDA ($92),Y                 ; 9374
    AND #$40                    ; 9376
    BNE B1BC_937F               ; 9378
    LDA ($92),Y                 ; 937A
    JMP B1BC_938B               ; 937C
B1BC_937F:
    LDA $0E84,X                 ; 937F
    ORA #$80                    ; 9382
    STA $0E84,X                 ; 9384
    LDA ($92),Y                 ; 9387
    AND #$BF                    ; 9389
B1BC_938B:
    STA $0EA9,X                 ; 938B
    BPL B1BC_9394               ; 938E
    LDA #$00                    ; 9390
    BEQ B1BC_9397               ; 9392
B1BC_9394:
    LDA $0E73,X                 ; 9394
B1BC_9397:
    STA $0E7F,X                 ; 9397
    INY                         ; 939A
    LDA ($92),Y                 ; 939B
    AND #$0F                    ; 939D
    STA $0EB5,X                 ; 939F
    LDA ($92),Y                 ; 93A2
    LSR A                       ; 93A4
    LSR A                       ; 93A5
    LSR A                       ; 93A6
    LSR A                       ; 93A7
    STA $0EB7,X                 ; 93A8
    LDA $0EB7,X                 ; 93AB
    BNE B1BC_93B5               ; 93AE
    LDA #$01                    ; 93B0
    STA $0EB7,X                 ; 93B2
B1BC_93B5:
    STA $0EB9,X                 ; 93B5
    INY                         ; 93B8
    JMP ParseCommandsFormat0    ; 93B9
B1BC_93BC:
    STA $0E75                   ; 93BC
    INY                         ; 93BF
    JMP ParseCommandsFormat0    ; 93C0
B1BC_93C3:
    STA $94                     ; 93C3
    LDA $0E84,X                 ; 93C5
    AND #$7F                    ; 93C8
    STA $0E84,X                 ; 93CA
    LDA $94                     ; 93CD
    CMP #$06                    ; 93CF
    BCS B1BC_93DA               ; 93D1
    STA $0E9D,X                 ; 93D3
    INY                         ; 93D6
    JMP ParseCommandsFormat0    ; 93D7
B1BC_93DA:
    AND #$0F                    ; 93DA
    SEC                         ; 93DC
    SBC #$06                    ; 93DD
    ASL A                       ; 93DF
    TAX                         ; 93E0
    LDA B1BC_93F2,X             ; 93E1
    STA $94                     ; 93E4
    INX                         ; 93E6
    LDA B1BC_93F2,X             ; 93E7
    STA $95                     ; 93EA
    LDX $0E6A                   ; 93EC
    JMP ($0094)                 ; 93EF
B1BC_93F2:
; data region $3793F2-$379405 (table): jump table of commands $E6-$EF, 10 words, read at $93E1 with (low nibble - 6) * 2
    .addr B1BC_9406             ; 93F2
    .addr B1BC_941D             ; 93F4
    .addr B1BC_942F             ; 93F6
    .addr B1BC_9433             ; 93F8
    .addr B1BC_9465             ; 93FA
    .addr B1BC_9478             ; 93FC
    .byte $C8,$94,$F8,$94,$05,$95,$F8,$94
B1BC_9406:
; data region $379406-$379432 (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $C8,$B1,$92,$9D,$1F,$0E,$BD,$84,$0E,$10,$08,$BD,$1F,$0E,$29,$0F
    .byte $9D,$1F,$0E,$C8,$4C,$AB,$8E
B1BC_941D:
    .byte $C8,$B1,$92,$9D,$A9,$0E,$BD,$84,$0E,$29,$7F,$9D,$84,$0E,$C8,$4C
    .byte $AB,$8E
B1BC_942F:
    .byte $C8,$4C,$9B,$93
B1BC_9433:
    INY                         ; 9433
    LDA ($92),Y                 ; 9434
    BEQ B1BC_944D               ; 9436
    AND #$0F                    ; 9438
    BEQ B1BC_945D               ; 943A
    LDA ($92),Y                 ; 943C
    STA $0ECB,X                 ; 943E
    LDA $0E84,X                 ; 9441
    ORA #$20                    ; 9444
    STA $0E84,X                 ; 9446
B1BC_9449:
    INY                         ; 9449
    JMP ParseCommandsFormat0    ; 944A
B1BC_944D:
    LDA $0E84,X                 ; 944D
    AND #$DF                    ; 9450
    STA $0E84,X                 ; 9452
    LDA #$00                    ; 9455
    STA $0ECB,X                 ; 9457
    JMP B1BC_9449               ; 945A
B1BC_945D:
    LDA ($92),Y                 ; 945D
    STA $0E79,X                 ; 945F
    JMP B1BC_9449               ; 9462
B1BC_9465:
    INY                         ; 9465
    LDA ($92),Y                 ; 9466
    BMI B1BC_9472               ; 9468
    ASL A                       ; 946A
B1BC_946B:
    STA $0EA0,X                 ; 946B
    INY                         ; 946E
    JMP ParseCommandsFormat0    ; 946F
B1BC_9472:
    ASL A                       ; 9472
    ORA #$80                    ; 9473
    JMP B1BC_946B               ; 9475
B1BC_9478:
; data region $379478-$379513 (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $C8,$B1,$92,$F0,$3F,$38,$E9,$50,$9D,$C3,$0E,$BD,$84,$0E,$09,$10
    .byte $9D,$84,$0E,$C8,$B1,$92,$29,$F0,$4A,$4A,$4A,$4A,$C9,$00,$F0,$16
    .byte $85,$94,$C6,$94,$F0,$0D,$BD,$1F,$0E,$18,$7D,$1F,$0E,$C6,$94,$D0
    .byte $F9,$F0,$03,$BD,$1F,$0E,$9D,$BD,$0E,$B1,$92,$29,$0F,$9D,$C1,$0E
    .byte $C8,$4C,$AB,$8E,$BD,$84,$0E,$29,$EF,$9D,$84,$0E,$C8,$4C,$AB,$8E
    .byte $C8,$BD,$84,$0E,$10,$08,$B1,$92,$29,$0F,$F0,$1D,$D0,$04,$B1,$92
    .byte $F0,$17,$C9,$04,$90,$05,$38,$E9,$03,$09,$10,$09,$40,$9D,$CD,$0E
    .byte $A9,$00,$9D,$CF,$0E,$C8,$4C,$AB,$8E,$A9,$80,$9D,$CD,$0E,$D0,$F5
    .byte $C8,$B1,$92,$9D,$98,$0E,$BD,$25,$0E,$C8,$4C,$AB,$8E,$C8,$B1,$92
    .byte $8D,$7C,$0E,$A9,$00,$8D,$82,$0E,$C8,$4C,$AB,$8E
B1BC_9514:
    LDA $0E43,X                 ; 9514
    STA $0E37,X                 ; 9517
    LDA $0E49,X                 ; 951A
    STA $0E3D,X                 ; 951D
    JMP B1BC_9556               ; 9520
B1BC_9523:
    INY                         ; 9523
    LDA ($92),Y                 ; 9524
    CMP #$FF                    ; 9526
    BNE B1BC_954C               ; 9528
    INY                         ; 952A
    LDA ($92),Y                 ; 952B
    STA $0E37,X                 ; 952D
    STA $94                     ; 9530
    INY                         ; 9532
    LDA ($92),Y                 ; 9533
    STA $0E3D,X                 ; 9535
    STA $93                     ; 9538
    LDA $94                     ; 953A
    STA $92                     ; 953C
    LDY #$00                    ; 953E
B1BC_9540:
    LDA $0E25,X                 ; 9540
    LSR A                       ; 9543
    BCS B1BC_9549               ; 9544
    JMP ParseCommandsFormat0    ; 9546
B1BC_9549:
    JMP ParseCommandsFormat1    ; 9549
B1BC_954C:
    INC $0E2B,X                 ; 954C
    CMP $0E2B,X                 ; 954F
    BEQ B1BC_9564               ; 9552
    BCS B1BC_9514               ; 9554
B1BC_9556:
    LDY #$00                    ; 9556
    LDA $0E37,X                 ; 9558
    STA $92                     ; 955B
    LDA $0E3D,X                 ; 955D
    STA $93                     ; 9560
    BNE B1BC_9540               ; 9562
B1BC_9564:
    LDA #$00                    ; 9564
    STA $0E2B,X                 ; 9566
    LDA $0E25,X                 ; 9569
    AND #$F7                    ; 956C
    STA $0E25,X                 ; 956E
    INY                         ; 9571
    TYA                         ; 9572
    CLC                         ; 9573
    ADC $92                     ; 9574
    STA $92                     ; 9576
    LDA #$00                    ; 9578
    TAY                         ; 957A
    ADC $93                     ; 957B
    STA $93                     ; 957D
    LDA $0E25,X                 ; 957F
    LSR A                       ; 9582
    BCS B1BC_9588               ; 9583
    JMP ParseCommandsFormat0    ; 9585
B1BC_9588:
    LDA $0E25,X                 ; 9588
    AND #$FB                    ; 958B
    STA $0E25,X                 ; 958D
    JMP ParseCommandsFormat1    ; 9590
RunStreamControl:
; sound driver: control commands $xB set loop point, $xC clear call flag, $xD call/return, $xE repeat or jump, $xF end (same code as RunStreamControl in the menu and other games); Smart Monkey bank 0EC $8B94
    CMP #$0E                    ; 9593
    BEQ B1BC_9523               ; 9595
    BCC B1BC_959C               ; 9597
    JMP B1BC_9618               ; 9599
B1BC_959C:
    CMP #$0D                    ; 959C
    BEQ B1BC_95D9               ; 959E
    CMP #$0C                    ; 95A0
    BEQ B1BC_95CD               ; 95A2
    CMP #$0B                    ; 95A4
    BEQ B1BC_95B3               ; 95A6
    LDA ($92),Y                 ; 95A8
    AND #$0F                    ; 95AA
    STA $0E7F,X                 ; 95AC
    INY                         ; 95AF
    JMP ParseCommandsFormat0    ; 95B0
B1BC_95B3:
    INY                         ; 95B3
    TYA                         ; 95B4
    CLC                         ; 95B5
    ADC $92                     ; 95B6
    STA $0E43,X                 ; 95B8
    LDA #$00                    ; 95BB
    ADC $93                     ; 95BD
    STA $0E49,X                 ; 95BF
    LDA $0E25,X                 ; 95C2
    ORA #$08                    ; 95C5
    STA $0E25,X                 ; 95C7
    JMP RunSoundStream          ; 95CA
B1BC_95CD:
    INY                         ; 95CD
    LDA $0E25,X                 ; 95CE
    AND #$DF                    ; 95D1
    STA $0E25,X                 ; 95D3
    JMP RunSoundStream          ; 95D6
B1BC_95D9:
    LDA $0E25,X                 ; 95D9
    AND #$20                    ; 95DC
    BEQ B1BC_95E3               ; 95DE
    JMP B1BC_9601               ; 95E0
B1BC_95E3:
    JSR LoadChannelReadPointer  ; 95E3
    INY                         ; 95E6
    TYA                         ; 95E7
    CLC                         ; 95E8
    ADC $92                     ; 95E9
    STA $0E5B,X                 ; 95EB
    LDA #$00                    ; 95EE
    TAY                         ; 95F0
    ADC $93                     ; 95F1
    STA $0E61,X                 ; 95F3
    LDA $0E25,X                 ; 95F6
    ORA #$20                    ; 95F9
    STA $0E25,X                 ; 95FB
    JMP B1BC_9556               ; 95FE
B1BC_9601:
    LDA $0E5B,X                 ; 9601
    STA $92                     ; 9604
    LDA $0E61,X                 ; 9606
    STA $93                     ; 9609
    LDA $0E25,X                 ; 960B
    AND #$DF                    ; 960E
    STA $0E25,X                 ; 9610
    LDY #$00                    ; 9613
    JMP RunSoundStream          ; 9615
B1BC_9618:
    LDA $0E19,X                 ; 9618
    STA $96                     ; 961B
    LDA #$00                    ; 961D
    STA $0E19,X                 ; 961F
    TXA                         ; 9622
    ASL A                       ; 9623
    TAX                         ; 9624
    LDA B1BC_97D4,X             ; 9625
    STA $94                     ; 9628
    INX                         ; 962A
    LDA B1BC_97D4,X             ; 962B
    STA $95                     ; 962E
    LDX $0E6A                   ; 9630
    JMP ($0094)                 ; 9633
B1BC_9636:
    LDA #$30                    ; 9636
    JSR GetChannelApuOffset     ; 9638
    BCS B1BC_9643               ; 963B
    STA SQ1_VOL,X               ; 963D
    JSR SoundDelay              ; 9640
B1BC_9643:
    LDX $0E6A                   ; 9643
    RTS                         ; 9646
SilenceTriangle:
; SND_CHN $0B, TRI_LINEAR 0, SND_CHN $0F
    LDA #$0B                    ; 9647
    STA SND_CHN                 ; 9649
    LDA #$00                    ; 964C
    STA TRI_LINEAR              ; 964E
    LDA #$0F                    ; 9651
    STA SND_CHN                 ; 9653
    RTS                         ; 9656
B1BC_9657:
    LDX $0E6F                   ; 9657
    LDA #$30                    ; 965A
    STA SQ1_VOL,X               ; 965C
    JSR SoundDelay              ; 965F
    LDA #$7F                    ; 9662
    STA SQ1_SWEEP,X             ; 9664
    JSR SoundDelay              ; 9667
    LDA $0E29                   ; 966A
    AND #$F9                    ; 966D
    STA $0E29                   ; 966F
    STX $0E9C                   ; 9672
    LDA $0E19,X                 ; 9675
    BEQ B1BC_9680               ; 9678
    LDY $0E6F                   ; 967A
    JSR RestoreChannelRegisters ; 967D
B1BC_9680:
    LDX $0E6A                   ; 9680
    RTS                         ; 9683
B1BC_9684:
    .byte $A9
; data region $379685-$37968C (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $30,$8D,$0C,$40,$20,$AA,$96,$60
SaveChannelReadPointer:
; stores the channel's data pointer ($92)+Y+1
    INY                         ; 968D
    TYA                         ; 968E
    CLC                         ; 968F
    ADC $92                     ; 9690
    STA $0E37,X                 ; 9692
    LDA #$00                    ; 9695
    ADC $93                     ; 9697
    STA $0E3D,X                 ; 9699
    RTS                         ; 969C
LoadChannelReadPointer:
; the next two stream bytes ($92),Y+1/+2 as the channel's data pointer $0E37/$0E3D
    INY                         ; 969D
    LDA ($92),Y                 ; 969E
    STA $0E37,X                 ; 96A0
    INY                         ; 96A3
    LDA ($92),Y                 ; 96A4
    STA $0E3D,X                 ; 96A6
    RTS                         ; 96A9
SoundDelay:
; ten NOPs between APU writes
    NOP                         ; 96AA
    NOP                         ; 96AB
    NOP                         ; 96AC
    NOP                         ; 96AD
    NOP                         ; 96AE
    NOP                         ; 96AF
    NOP                         ; 96B0
    NOP                         ; 96B1
    NOP                         ; 96B2
    NOP                         ; 96B3
    RTS                         ; 96B4
UpdateSound:
; sound driver entry, called by the NMI with this bank at $8000: CheckPowerOff, starts the requested sound ($FE stops all), UpdateSoundChannels
    JSR CheckPowerOff           ; 96B5
    LDA $0EDF                   ; 96B8
    CMP #$FF                    ; 96BB
    BEQ B1BC_96CB               ; 96BD
    CMP #$FE                    ; 96BF
    BEQ B1BC_96CF               ; 96C1
    JSR StartRequestedSound     ; 96C3
    LDA #$FF                    ; 96C6
    STA $0EDF                   ; 96C8
B1BC_96CB:
    JSR UpdateSoundChannels     ; 96CB
    RTS                         ; 96CE
B1BC_96CF:
    LDA #$00                    ; 96CF
    STA $0E19                   ; 96D1
    STA $0E1A                   ; 96D4
    STA $0E1B                   ; 96D7
    STA $0E1C                   ; 96DA
    STA $0E1D                   ; 96DD
    STA $0E1E                   ; 96E0
    JSR SilenceApu              ; 96E3
    JSR UpdateSoundChannels     ; 96E6
    LDA #$FF                    ; 96E9
    STA $0EDF                   ; 96EB
    RTS                         ; 96EE
StartRequestedSound:
; the request byte through the sound number table, PlaySound
    LDY $0EDF                   ; 96EF
    LDA B1BC_9A9B,Y             ; 96F2
    JSR PlaySound               ; 96F5
    RTS                         ; 96F8
    .byte $8D
; data region $3796FA-$37970A (code): sound driver code, reached from the jump tables at $97CC, $97D4, $97E0, $93F2 or from decoded driver code by branches and calls
    .byte $DD,$0E,$A9,$3D,$20,$0B,$97,$AD,$DD,$0E,$20,$44,$8A,$A8,$A9,$07
    .byte $60
SelectSoundStubY:
; Y = $31 if A is $32 or $36, else $3D; A = 7; called first thing by UpdateSoundChannel, which reloads A
    LDY #$31                    ; 970B
    CMP #$32                    ; 970D
    BEQ B1BC_9717               ; 970F
    CMP #$36                    ; 9711
    BEQ B1BC_9717               ; 9713
    LDY #$3D                    ; 9715
B1BC_9717:
    LDA #$07                    ; 9717
    RTS                         ; 9719
CheckPowerOff:
; CheckPowerInput, then CountIdleForPowerOff
    JSR CheckPowerInput         ; 971A
    JSR CountIdleForPowerOff    ; 971D
    RTS                         ; 9720
CheckPowerInput:
; $412C bit 7 against $0FF0: on a change, writes 4 to $411C and spoils the warm-boot signature $0FFC-$0FFF (power off), or jumps to ReturnToMenu while $0FF1 < $0FF4
    LDA $0FF0                   ; 9721
    EOR VT_412C                 ; 9724
    AND #$80                    ; 9727
    BEQ B1BC_975F               ; 9729
    LDA VT_412C                 ; 972B
    AND #$80                    ; 972E
    STA $0FF0                   ; 9730
    LDA $0FF0                   ; 9733
    AND #$80                    ; 9736
    BNE B1BC_9759               ; 9738
    LDA $0FF1                   ; 973A
    CMP $0FF4                   ; 973D
    BCS B1BC_9745               ; 9740
    JMP ReturnToMenu            ; 9742
B1BC_9745:
    LDA #$04                    ; 9745
    STA VT_411C                 ; 9747
    LDA #$00                    ; 974A
    STA $0FFC                   ; 974C
    STA $0FFD                   ; 974F
    STA $0FFE                   ; 9752
    STA $0FFF                   ; 9755
    RTS                         ; 9758
B1BC_9759:
    LDA #$00                    ; 9759
    STA $0FF1                   ; 975B
    RTS                         ; 975E
B1BC_975F:
    LDA $0FF0                   ; 975F
    BEQ B1BC_976E               ; 9762
    LDA $0FF1                   ; 9764
    CMP #$FF                    ; 9767
    BEQ B1BC_976E               ; 9769
    INC $0FF1                   ; 976B
B1BC_976E:
    RTS                         ; 976E
CountIdleForPowerOff:
; counts frames without a held button in $0FF2/$0FF3; when they reach $0FF6/$0FF7, writes 4 to $411C and spoils the signature
    LDA VT_412C                 ; 976F
    AND #$80                    ; 9772
    BNE B1BC_97B9               ; 9774
    LDA PadHeld                 ; 9776
    BEQ B1BC_9783               ; 9778
    LDA #$00                    ; 977A
    STA $0FF2                   ; 977C
    STA $0FF3                   ; 977F
    RTS                         ; 9782
B1BC_9783:
    LDA $0FF2                   ; 9783
    CLC                         ; 9786
    ADC #$01                    ; 9787
    STA $0FF2                   ; 9789
    LDA $0FF3                   ; 978C
    ADC #$00                    ; 978F
    STA $0FF3                   ; 9791
    LDA $0FF3                   ; 9794
    CMP $0FF7                   ; 9797
    BCC B1BC_97B9               ; 979A
    BNE B1BC_97A6               ; 979C
    LDA $0FF2                   ; 979E
    CMP $0FF6                   ; 97A1
    BCC B1BC_97B9               ; 97A4
B1BC_97A6:
    LDA #$04                    ; 97A6
    STA VT_411C                 ; 97A8
    LDA #$00                    ; 97AB
    STA $0FFC                   ; 97AD
    STA $0FFD                   ; 97B0
    STA $0FFE                   ; 97B3
    STA $0FFF                   ; 97B6
B1BC_97B9:
    RTS                         ; 97B9
    .byte $01
; data region $3797BB-$3797C5 (table): drum sound numbers for noise-channel notes 0-B, read at $8F27
    .byte $02,$03,$04,$05,$3A,$3A,$37,$38,$39,$3A,$3B
B1BC_97C6:
    .byte $00,$04,$08,$0C,$00,$0C
B1BC_97CC:
    .addr StartVolumeEnvelope   ; 97CC
; data region $3797CE-$3797CF (table): jump table, 4 words, read at $8BFD with the channel flags & 6
    .addr B1BC_8CF4             ; 97CE
    .addr B1BC_8D08             ; 97D0
    .addr B1BC_8D59             ; 97D2
B1BC_97D4:
; data region $3797D4-$3797DB (table): per-channel end-of-sound jump table, 6 words, read at $9625 with channel*2
    .addr B1BC_9636             ; 97D4
    .addr B1BC_9636             ; 97D6
    .addr SilenceTriangle       ; 97D8
    .addr B1BC_9684             ; 97DA
    .addr B1BC_9657             ; 97DC
    .addr B1BC_9636             ; 97DE
B1BC_97E0:
    .addr B1BC_9333             ; 97E0
    .addr B1BC_935D             ; 97E2
    .addr B1BC_93C3             ; 97E4
    .addr RunStreamControl      ; 97E6
B1BC_97E8:
; data region $3797E8-$3797FF (table): note period table: $911D reads it at $97E8 (note*2 - transpose + 24) and $9182 at $9800 (note*2 + transpose 0-24)
    .byte $5C,$0D,$9C,$0C,$E8,$0B,$3C,$0B,$9C,$0A,$02,$0A,$72,$09,$EC,$08
    .byte $6C,$08,$F2,$07,$80,$07,$14,$07
B1BC_9800:
    .byte $AE,$06,$4E,$06,$F4,$05,$9E,$05,$4E,$05,$01,$05,$B9,$04,$76,$04
    .byte $36,$04,$F9,$03,$C0,$03,$8A,$03,$57,$03,$27,$03,$FA,$02
; data region $37981E-$37982F (table): note period table: $911D reads it at $97E8 (note*2 - transpose + 24) and $9182 at $9800 (note*2 + transpose 0-24)
    .byte $CF,$02,$A7,$02,$81,$02,$5D,$02,$3B,$02,$1B,$02,$FD,$01,$E0,$01
    .byte $C5,$01
B1BC_9830:
; data region $379830-$379843 (sound): sound data read by the driver for sound drum 1 drum 2 drum 3 drum 4 drum 5 (pointer table $9ACB, $37 entries, CMP #$37 at $8A47)
    .byte $00,$05
    .addr B1BC_9A7E             ; 9832
B1BC_9834:
    .byte $00,$05
    .addr B1BC_9A7E             ; 9836
B1BC_9838:
    .byte $00,$05
    .addr B1BC_9A84             ; 983A
B1BC_983C:
    .byte $00,$05
    .addr B1BC_9A91             ; 983E
B1BC_9840:
    .byte $00,$05
    .addr B1BC_9A91             ; 9842
B1BC_9844:
; data region $379844-$3798A5 (table): volume envelope pointer table, 49 words up to the first envelope, read at $8C4D with the envelope number from a $Dx command
    .addr B1BC_98A6             ; 9844
    .addr B1BC_98AC             ; 9846
    .addr B1BC_98B2             ; 9848
    .addr B1BC_98B8             ; 984A
    .addr B1BC_98BE             ; 984C
    .addr B1BC_98C5             ; 984E
    .addr B1BC_98CB             ; 9850
    .addr B1BC_98D1             ; 9852
    .addr B1BC_98D7             ; 9854
    .addr B1BC_98DE             ; 9856
    .addr B1BC_98E2             ; 9858
    .addr B1BC_98E8             ; 985A
    .addr B1BC_98EE             ; 985C
    .addr B1BC_98F8             ; 985E
    .addr B1BC_98FE             ; 9860
    .addr B1BC_9904             ; 9862
    .addr B1BC_9909             ; 9864
    .addr B1BC_9910             ; 9866
    .addr B1BC_9917             ; 9868
    .addr B1BC_991D             ; 986A
    .addr B1BC_9922             ; 986C
    .addr B1BC_9928             ; 986E
    .addr B1BC_992F             ; 9870
    .addr B1BC_9935             ; 9872
    .addr B1BC_993C             ; 9874
    .addr B1BC_9942             ; 9876
    .addr B1BC_994B             ; 9878
    .addr B1BC_9950             ; 987A
    .addr B1BC_9957             ; 987C
    .addr B1BC_995D             ; 987E
    .addr B1BC_9964             ; 9880
    .addr B1BC_996A             ; 9882
    .addr B1BC_9970             ; 9884
    .addr B1BC_9979             ; 9886
    .addr B1BC_9981             ; 9888
    .addr B1BC_9987             ; 988A
    .addr B1BC_998C             ; 988C
    .addr B1BC_9992             ; 988E
    .addr B1BC_9999             ; 9890
    .addr B1BC_99A0             ; 9892
    .addr B1BC_99A6             ; 9894
    .addr B1BC_99AD             ; 9896
    .addr B1BC_99BC             ; 9898
    .addr B1BC_99CB             ; 989A
    .addr B1BC_99DA             ; 989C
    .addr B1BC_99E9             ; 989E
    .addr B1BC_99EE             ; 98A0
    .addr B1BC_99EF             ; 98A2
    .addr B1BC_99FF             ; 98A4
B1BC_98A6:
; data region $3798A6-$37999E (table): volume envelopes (each runs to $FF, or to $FE and its repeat count) pointed to by the 49 entries of the table at $9844, read by StepVolumeEnvelope $8C48
    .byte $14,$25,$34,$30,$11,$FF
B1BC_98AC:
    .byte $16,$25,$34,$30,$11,$FF
B1BC_98B2:
    .byte $15,$16,$15,$14,$13,$FF
B1BC_98B8:
    .byte $14,$25,$34,$43,$52,$FF
B1BC_98BE:
    .byte $18,$17,$16,$15,$14,$13,$FF
B1BC_98C5:
    .byte $14,$25,$36,$35,$34,$FF
B1BC_98CB:
    .byte $17,$28,$37,$30,$12,$FF
B1BC_98D1:
    .byte $17,$16,$15,$14,$13,$FF
B1BC_98D7:
    .byte $14,$15,$16,$15,$14,$13,$FF
B1BC_98DE:
    .byte $16,$25,$34,$FF
B1BC_98E2:
    .byte $16,$15,$34,$43,$52,$FF
B1BC_98E8:
    .byte $14,$14,$34,$43,$52,$FF
B1BC_98EE:
    .byte $17,$16,$25,$44,$63,$FB,$53,$52,$FE,$FF
B1BC_98F8:
    .byte $16,$15,$34,$43,$52,$FF
B1BC_98FE:
    .byte $1A,$24,$23,$12,$11,$FF
B1BC_9904:
    .byte $19,$25,$34,$43,$FF
B1BC_9909:
    .byte $1A,$16,$15,$44,$30,$11,$FF
B1BC_9910:
    .byte $1F,$17,$26,$35,$44,$53,$FF
B1BC_9917:
    .byte $16,$15,$24,$33,$43,$FF
B1BC_991D:
    .byte $17,$15,$14,$43,$FF
B1BC_9922:
    .byte $1B,$16,$25,$34,$43,$FF
B1BC_9928:
    .byte $1F,$18,$27,$36,$45,$54,$FF
B1BC_992F:
    .byte $19,$16,$25,$34,$43,$FF
B1BC_9935:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1BC_993C:
    .byte $16,$16,$15,$14,$13,$FF
B1BC_9942:
    .byte $1F,$19,$28,$37,$46,$55,$64,$73,$FF
B1BC_994B:
    .byte $18,$35,$24,$13,$FF
B1BC_9950:
    .byte $17,$16,$35,$34,$33,$12,$FF
B1BC_9957:
    .byte $15,$16,$15,$14,$13,$FF
B1BC_995D:
    .byte $1B,$17,$26,$35,$44,$53,$FF
B1BC_9964:
    .byte $1A,$18,$17,$16,$15,$FF
B1BC_996A:
    .byte $18,$16,$25,$34,$43,$FF
B1BC_9970:
    .byte $1F,$17,$26,$35,$44,$33,$20,$12,$FF
B1BC_9979:
    .byte $1B,$18,$26,$35,$44,$53,$62,$FF
B1BC_9981:
    .byte $16,$15,$24,$33,$42,$FF
B1BC_9987:
    .byte $14,$25,$34,$43,$FF
B1BC_998C:
    .byte $15,$27,$16,$15,$14,$FF
B1BC_9992:
    .byte $1D,$29,$28,$37,$46,$55,$FF
B1BC_9999:
    .byte $1C,$18,$17,$16,$15,$14,$FF
B1BC_99A0:
    .byte $14,$16,$15,$14,$13,$FF
B1BC_99A6:
    .byte $14,$14,$35,$44,$53,$42,$FF
B1BC_99AD:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1BC_99BC:
    .byte $FB,$11,$12,$23,$12,$11,$20,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1BC_99CB:
    .byte $FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1BC_99DA:
    .byte $FB,$11,$12,$13,$12,$11,$20,$1F,$1E,$1D,$1E,$1F,$20,$FE,$FF
B1BC_99E9:
    .byte $FB,$10,$17,$FE,$FF
B1BC_99EE:
    .byte $FF
B1BC_99EF:
    .byte $50,$FB,$11,$12,$13,$12,$11,$10,$1F,$1E,$1D,$1E,$1F,$10,$FE,$FF
B1BC_99FF:
    .byte $FB,$11,$12,$14,$12,$11,$10,$1F,$1E,$2D,$1E,$1F,$10,$FE,$FF
B1BC_9A0E:
    .byte $0F
B1BC_9A0F:
    .byte $00
B1BC_9A10:
    .byte $05
B1BC_9A11:
    .byte $20,$0C,$00,$00,$14,$0D,$00,$00,$14,$0E,$00,$00,$14,$0F,$00,$00
    .byte $14,$0F,$00,$05,$20,$09,$00,$0D,$01,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E,$2C,$0D,$00,$0E
    .byte $2C,$0D,$00,$0E,$2C,$0D,$00,$19,$2C,$0D,$00,$24,$2C,$0D,$00,$2F
    .byte $2C,$0D,$00,$3A,$2C,$0D,$00,$3A,$2C,$0D,$00,$45,$2C,$0D,$00,$50
    .byte $2C,$0D,$00,$5B,$2C,$0D,$00,$66,$2C,$0D,$00,$71,$2C
B1BC_9A7E:
    .byte $01,$45,$24,$21,$11,$FF
B1BC_9A84:
    .byte $01,$A2,$A1,$71,$61,$51,$50,$51,$50,$51,$50,$41,$FF
B1BC_9A91:
    .byte $01,$EE,$86,$34,$33,$24,$13,$12,$12,$FF
B1BC_9A9B:
    .byte $28
; data region $379A9C-$379ACA (table): sound request table, 48 bytes up to the pointer table, read at $96F2 with the request number ($0EDF)
    .byte $29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$06
    .byte $07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16
    .byte $17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22,$23,$24,$25
B1BC_9ACB:
; data region $379ACB-$379B24 (table): sound pointer table, $37 words (CMP #$37 at $8A47), read at $8A61
    .byte $00,$00
    .addr B1BC_9830             ; 9ACD
    .addr B1BC_9834             ; 9ACF
    .addr B1BC_9838             ; 9AD1
    .addr B1BC_983C             ; 9AD3
    .addr B1BC_9840             ; 9AD5
    .addr B1BC_9C81             ; 9AD7
    .addr B1BC_9C9F             ; 9AD9
    .addr B1BC_9CB7             ; 9ADB
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .addr B1BC_9B25             ; 9B1B
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B1BC_9B25:
    .byte $02,$00
    .addr B1BC_9B2F             ; 9B27
    .byte $01
    .addr B1BC_9B9A             ; 9B2A
    .byte $02
    .addr B1BC_9C17             ; 9B2D
B1BC_9B2F:
    .byte $E9,$30,$EA,$05,$D5,$B1,$17,$72,$E3,$41,$41,$53,$41,$41,$23,$41
    .byte $21,$01,$E4,$B1,$97,$E3,$21,$41,$53,$21,$51,$93,$B1,$91,$83,$47
    .byte $91,$91,$41,$41,$51,$51,$23,$81,$81,$41,$41,$21,$01,$E4,$B1,$91
    .byte $41,$41,$E3,$41,$41,$81,$81,$51,$41,$E4,$9F,$D5,$70,$02,$12,$41
    .byte $91,$E3,$01,$E4,$91,$B1,$91,$B1,$91,$41,$81,$B1,$81,$91,$81,$91
    .byte $81,$91,$E3,$01,$91,$81,$91,$81,$91,$41,$51,$21,$E4,$91,$E3,$21
    .byte $51,$21,$E4,$91,$E3,$21,$FE,$FF
    .addr B1BC_9B2F             ; 9B97
    .byte $FD
B1BC_9B9A:
    .byte $EA,$05,$D5,$B1,$17,$72,$E4,$91,$E3,$01,$21,$51,$E4,$91,$E3,$01
    .byte $21,$51,$E4,$B3,$E3,$41,$21,$41,$41,$E4,$91,$91,$E3,$21,$01,$21
    .byte $E4,$91,$E3,$21,$01,$21,$E4,$91,$E3,$41,$51,$81,$41,$91,$41,$01
    .byte $E4,$91,$41,$41,$91,$91,$21,$21,$51,$51,$41,$41,$81,$81,$51,$91
    .byte $E3,$21,$51,$81,$81,$E4,$B1,$B1,$E3,$41,$41,$21,$01,$E4,$91,$E3
    .byte $01,$41,$91,$41,$01,$E4,$91,$41,$91,$41,$91,$41,$41,$01,$41,$01
    .byte $81,$41,$81,$41,$41,$B1,$41,$B1,$41,$41,$41,$41,$41,$41,$41,$41
    .byte $21,$91,$51,$91,$21,$91,$51,$91,$FE,$FF
    .addr B1BC_9B9A             ; 9C14
    .byte $FD
B1BC_9C17:
    .byte $EA,$05,$D5,$02,$E3,$41,$C1,$51,$C1,$41,$C1,$21,$C1,$41,$C1,$41
    .byte $41,$01,$C1,$01,$C1,$21,$C1,$51,$C1,$21,$51,$91,$C1,$41,$C1,$41
    .byte $C1,$41,$41,$41,$C1,$41,$C1,$C1,$41,$21,$C1,$C1,$51,$41,$C1,$41
    .byte $41,$21,$C1,$21,$21,$41,$C1,$41,$C1,$41,$C1,$C1,$41,$41,$C1,$41
    .byte $C1,$41,$C1,$C1,$41,$41,$C1,$41,$C1,$41,$41,$41,$41,$41,$C1,$41
    .byte $C1,$41,$41,$41,$41,$41,$C1,$41,$C1,$41,$C1,$41,$C1,$21,$C1,$51
    .byte $C1,$21,$21,$C1,$51,$FE,$FF
    .addr B1BC_9C17             ; 9C7E
    .byte $FD
B1BC_9C81:
    .byte $01,$04
    .addr B1BC_9C88             ; 9C83
    .byte $05
    .addr B1BC_9C99             ; 9C86
B1BC_9C88:
    .byte $01,$30,$88,$40,$F0,$00,$00,$00,$00,$01,$F0,$88,$20,$0A,$10,$0B
    .byte $FF
B1BC_9C99:
    .byte $01,$AC,$00,$03,$32,$FF
B1BC_9C9F:
    .byte $00,$04
    .addr B1BC_9CA3             ; 9CA1
B1BC_9CA3:
    .byte $03,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF
B1BC_9CB7:
    .byte $00,$04
    .addr B1BC_9CBB             ; 9CB9
B1BC_9CBB:
    .byte $08,$B0,$8B,$A3,$FA,$B1,$7D,$70,$7F,$50,$5F,$40,$5F,$30,$5F,$20
    .byte $5F,$10,$5F,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00
