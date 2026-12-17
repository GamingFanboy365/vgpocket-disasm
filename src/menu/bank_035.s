; Boot menu -- bank $035, file $06A000-$06BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_035"

; data region $06A000-$06A000 (unused): bank 035 $8000: bank number byte ($05, the bank's index within banks 030-03F, as $0E at bank 03E $C000); no instruction or recording reads it
    .incbin "baserom.bin", $06A000, $2000   ; never accessed in recorded play
