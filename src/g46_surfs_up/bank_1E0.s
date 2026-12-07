; Surfs Up -- bank $1E0, file $3C0000-$3C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1, graphics 3748, untouched 4443
.segment "BANK_1E0"

    .incbin "baserom.bin", $3C0000, $2000   ; 45% drawn as graphics, 0% read by CPU
