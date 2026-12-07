; Fungi -- bank $025, file $04A000-$04BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_025"

    .incbin "baserom.bin", $04A000, $2000   ; 25% read by CPU
