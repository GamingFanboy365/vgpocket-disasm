; Fire Fight -- bank $077, file $0EE000-$0EFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_077"

    .incbin "baserom.bin", $0EE000, $2000   ; never accessed in recorded play
