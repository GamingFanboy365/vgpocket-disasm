; Fungi -- bank $026, file $04C000-$04DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 670, graphics 0, untouched 7522
.segment "BANK_026"

    .incbin "baserom.bin", $04C000, $2000   ; 8% read by CPU
