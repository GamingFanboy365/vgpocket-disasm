; Earth'sstarfighter -- bank $051, file $0A2000-$0A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7940, untouched 252
.segment "BANK_051"

    .incbin "baserom.bin", $0A2000, $2000   ; 96% drawn as graphics
