; Leap -- bank $09A, file $134000-$135FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1216, untouched 6976
.segment "BANK_09A"

    .incbin "baserom.bin", $134000, $2000   ; 14% drawn as graphics
