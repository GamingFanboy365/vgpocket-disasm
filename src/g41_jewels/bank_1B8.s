; Jewels -- bank $1B8, file $370000-$371FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 20, graphics 7904, untouched 285
.segment "BANK_1B8"

    .incbin "baserom.bin", $370000, $07E0   ; 100% drawn as graphics, 0% read by CPU
; data region $3707E0-$3707ED (other): $00 fill (a blank tile) to the 2 KB boundary at $370800 in graphics bank $1B8 (the CPU read $3707EE once)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; data region $3707EF-$3707FF (other): $00 fill (a blank tile) to the 2 KB boundary at $370800 in graphics bank $1B8
    .incbin "baserom.bin", $3707EF, $07D1   ; 99% drawn as graphics, 0% read by CPU
; data region $370FC0-$370FE3 (other): $00 fill (blank tiles) to the 2 KB boundary at $371000 in graphics bank $1B8 (the CPU read $370FE4 and $370FF0 once)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $370FF1-$370FFF (other): $00 fill (blank tiles) to the 2 KB boundary at $371000 in graphics bank $1B8
    .incbin "baserom.bin", $370FF1, $07AF   ; 99% drawn as graphics, 0% read by CPU
; data region $3717A0-$3717FF (other): $00 fill (three blank tiles) to the 2 KB boundary at $371800 in graphics bank $1B8
    .incbin "baserom.bin", $3717A0, $0800   ; 95% drawn as graphics
; data region $371FA0-$371FFF (other): $00 fill (three blank tiles) to the end of graphics bank $1B8
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
