; Leap -- bank $09D, file $13A000-$13BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09D"

    .incbin "baserom.bin", $13A000, $2000   ; never accessed in recorded play
