; Target Shoot -- bank $193, file $326000-$327FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_193"

    .incbin "baserom.bin", $326000, $2000   ; never accessed in recorded play
