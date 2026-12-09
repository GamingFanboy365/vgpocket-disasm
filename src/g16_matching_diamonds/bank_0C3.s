; Matching Diamonds -- bank $0C3, file $186000-$187FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1600, untouched 6592
.segment "BANK_0C3"

    .incbin "baserom.bin", $186000, $2000   ; 19% drawn as graphics
