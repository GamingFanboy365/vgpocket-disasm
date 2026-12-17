; Free Throws -- bank $139, file $272000-$273FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_139"

    .incbin "baserom.bin", $272000, $0400   ; 100% read by CPU
; data region $272400-$2729FF (unused): leftover PC memory, not 6502 data: stored as two byte streams interleaved in 16-byte blocks like the documented range $272A00-$272CFF after it (tools/leftovers.py deint(..., 16)); decoded it holds the dialog texts of a DOS debugger ("Call Stack", "Breakpoint List", "Condition", "Pass Count", "File Name", "Line Number", "Modify", "New", "Cancel", "Help", "Breakpoint At Function", "Symbol Name") in 16-bit text-mode cells, then the start of the DOS error messages ("Write fault error", "Read fault error", "General failure"); it follows the 1 KB nametable $8000-$83FF that the game reads; no code maps bank $139 at an address that reaches $8400-$89FF (no operand, word or immediate pair for it in banks 138-13F)
    .incbin "baserom.bin", $272400, $0900   ; never accessed in recorded play
; data region $272D00-$272DDC (unused): leftover PC memory: the end of the MS-DOS extended error message table that starts in the documented leftover $272A00-$272CFF (16-byte interleave): "... Too many redirections", "Duplicate redirection", "Invalid password", "Invalid parameter", "Network data fault", "Function not supported by network", "Required system component not installed" (the last in plain 16-bit characters), then the $00 fill; no operand, word or immediate pair for $8D00-$8DDC in banks 138-13F
    .incbin "baserom.bin", $272D00, $04A7   ; never accessed in recorded play
; data region $2731A7-$273FFF (unused): leftover PC memory to the end of bank $139 after the $00 fill: 16-byte interleaved like the leftovers before it; de-interleaved it is x86 real-mode code with 73 INT 21h calls (CD 21), an "MZ" signature test (3D 4D 5A) and the texts "[Options]", "LoadTop=0" and "CMD", a DOS program image; no operand, word or immediate pair for $91A7-$9FFF in banks 138-13F
    .incbin "baserom.bin", $2731A7, $0E59   ; never accessed in recorded play
