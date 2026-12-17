; Leap -- bank $099, file $132000-$133FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_099"

; data region $132000-$133FFF (unused): bank 099: leftover x86 (16-bit DOS/Windows) machine code stored with a 16-byte interleave: de-interleaved it holds 77 function prologues (push bp / mov bp,sp) and C++ library type names (std::ios, std::istream, std::codecvt); no recording reads or fetches any byte of it and nothing in Leap maps it (docs/unused.md)
    .incbin "baserom.bin", $132000, $2000   ; never accessed in recorded play
