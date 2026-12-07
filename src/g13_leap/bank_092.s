; Leap -- bank $092, file $124000-$125FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_092"

    .incbin "baserom.bin", $124000, $2000   ; never accessed in recorded play
