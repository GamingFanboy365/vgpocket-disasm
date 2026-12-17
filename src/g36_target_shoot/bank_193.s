; Target Shoot -- bank $193, file $326000-$327FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_193"

; data region $326000-$326000 (unused): bank 193 $8000: bank number byte $06 (twice the bank's place in the module, the value the game stores in Addr8000Bank/AddrA000Bank, which MapRom8000/MapRomA000 halve; like $0A at 195:$A000, $0C at 196:$C000 and $0E at 197:$E000), the only non-zero byte of bank 193 (the rest is $00); never read in the recordings and no absolute operand for $8000 in banks 195-197 (only byte pairs inside other instructions, such as LDA #$00 / LDA #$80)
    .incbin "baserom.bin", $326000, $2000   ; never accessed in recorded play
