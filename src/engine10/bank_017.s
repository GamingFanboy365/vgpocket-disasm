; Shared engine (10 games) -- bank $017, file $02E000-$02FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1790, graphics 0, untouched 6402
.segment "BANK_017"

    .incbin "baserom.bin", $02E000, $2000   ; 21% read by CPU
