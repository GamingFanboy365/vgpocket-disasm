; Sky Fighter -- bank $0AA, file $154000-$155FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 768, untouched 7424
.segment "BANK_0AA"

; data region $154000-$1543FF (unused): not tiles: a screen layout of 32 x 30 tile numbers (252 different values in the 960 bytes) followed by 64 attribute bytes, all $00. The game's one stage record ($C003, bank 0AE) gives it as screen 0, but the record is never read: LoadStage ($E662) is called only from the uncalled routine at $E4A8. No tile set in the ROM fits the layout, and no recording reads or fetches it. It lies inside the tiles of sprite frame $62 (record $158D39), which the explosion's frame list skips. tools/unseen.py counts 23 tiles of it as never-displayed graphics
    .incbin "baserom.bin", $154000, $2000   ; 9% drawn as graphics
