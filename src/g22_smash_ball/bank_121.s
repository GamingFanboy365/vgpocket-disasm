; Smash Ball -- bank $121, file $242000-$243FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_121"

    .incbin "baserom.bin", $242000, $2000   ; never accessed in recorded play
