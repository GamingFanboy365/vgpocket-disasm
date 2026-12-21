; Leap -- bank $09D, file $13A000-$13BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09D"

; data region $13A000-$13A477 (chr): bank 09D $8000-$8477: sprite tiles $00-$23 of sprite CHR page $74 (36 VT09 16-colour tiles, 32 bytes each), drawn by frame records $8913 (entry 43, CHR word $0100, tiles $00-$11) and $896F (entry 44, CHR word $0112, tiles $12-$23) of the bank 096 frame table $8001, which DrawObject reads: SetObjectChrBanks ($F585) turns the CHR word into sprite banks $74-$77 (word >> 6 plus (LaunchChrBase*2+6)*8), and page $274 ($2018 bits 4-6 = 2) is file $13A000; the rest of tile $23 ($13A478-$13A47F) is zero and counted as padding
    .incbin "baserom.bin", $13A000, $0801   ; never accessed in recorded play
; data region $13A801-$13ACFA (chr): bank 09D $A801-$ACFA: the digits 0-9 as italic 16x16 sprites (2x2 tiles each, 32-byte VT09 16-colour tiles); entries 45-54 of the bank 096 sprite frame table $8001 are frame records that draw them (DrawObject, SetObjectChrBanks as for entries 43-44); no recording fetched the tiles, and which object uses frames 45-54 has not been traced
    .incbin "baserom.bin", $13A801, $17FF   ; never accessed in recorded play
