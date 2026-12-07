; Leap -- bank $099, file $132000-$133FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_099"

    .incbin "baserom.bin", $132000, $2000   ; never accessed in recorded play
