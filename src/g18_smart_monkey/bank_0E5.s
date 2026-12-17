; Smart Monkey -- bank $0E5, file $1CA000-$1CBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E5"

; data region $1CA000-$1CA000 (unused): bank 0E5 $8000: bank ID byte ($05, see $1C2000); nothing reads it
    .incbin "baserom.bin", $1CA000, $2000   ; never accessed in recorded play
