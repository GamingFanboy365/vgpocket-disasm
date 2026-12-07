; Fire Fight -- bank $07D, file $0FA000-$0FBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5120, graphics 0, untouched 3072
.segment "BANK_07D"

    .incbin "baserom.bin", $0FA000, $2000   ; 62% read by CPU
