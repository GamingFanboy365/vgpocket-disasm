; Egg Catcher -- bank $182, file $304000-$305FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4, untouched 8188
.segment "BANK_182"

    .incbin "baserom.bin", $304000, $1A00   ; 0% drawn as graphics
; data region $305A00-$305FFF (unused): a piece of an MP3 file left in the memory of the PC that built the image, in the same 16-byte interleave as the kernel source text before it (tools/leftovers.py, deint(data, 16)). After undoing the interleave three MPEG-1 Layer III frame headers (128 kbit/s, 44.1 kHz, joint stereo, padding bit set) stand at offsets $16E, $310 and $4B2 of the block, 418 bytes apart, which is the frame length that header gives (144 * 128000 / 44100 + 1); ffmpeg decodes the de-interleaved block as MP3 (three frames; the two that have their main data give audio) and rejects the bytes as stored and random bytes. Nothing refers to it: the stage record's background banks are at $302000-$303FFF and $306000-$307FFF, the 33 frame records of bank $184 (table $8001) use the sprite banks at $300000-$301FFF only (CHR addresses $0000-$00C0), no recording executed or read anything in bank $182, and none fetched this block (also a 12,000-frame run with a PPU fetch log)
    .incbin "baserom.bin", $305A00, $0600   ; never accessed in recorded play
