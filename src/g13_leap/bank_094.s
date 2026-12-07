; Leap -- bank $094, file $128000-$129FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2370, graphics 0, untouched 5822
.segment "BANK_094"

    .incbin "baserom.bin", $128000, $2000   ; 28% read by CPU
