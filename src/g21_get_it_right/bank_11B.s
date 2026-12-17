; Get it Right -- bank $11B, file $236000-$237FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_11B"

; data region $236000-$236000 (unused): bank 11B $8000: bank number byte ($0B, the bank's index in the module; $11D, $11E and $11F start with $0D, $0E and $0F the same way, as in Bird Craze and Wake the Baby); nothing reads it
    .incbin "baserom.bin", $236000, $2000   ; never accessed in recorded play
