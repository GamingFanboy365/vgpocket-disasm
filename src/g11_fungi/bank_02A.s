; Fungi -- bank $02A, file $054000-$055FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_02A"

    .incbin "baserom.bin", $054000, $2000   ; never accessed in recorded play
