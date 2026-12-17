; Jewels -- bank $1BB, file $376000-$377FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1BB"

; data region $376000-$37717D (unused): 4bpp tiles in the 16-bit layout, a byte-for-byte copy of $374000-$37517D (bank $1BA, the background picture whose tiles the PPU fetched); no code selects bank $1BB and no recording fetched or read it (docs/unused.md, duplicated banks)
    .incbin "baserom.bin", $376000, $2000   ; never accessed in recorded play
