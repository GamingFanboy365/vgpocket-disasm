; RAM names of Surfs Up, from data/ram/g46_surfs_up.txt

HitHalfWidth = $10          ; HitCenterXOfX: (hitbox left + right extent) / 2 of object X; TestHitOverlap adds it to the other half-width [shared hit-test names]
SlopeTileTop = $11          ; slope snap code after GetCollisionAtPoint ($F24E/$F269): object Y AND #$F8 (top of its tile); new Y = it + 7 - (X AND 7) or + (X AND 7), X AND 7 kept in $10
HitCenterY = $12            ; HitCenterYOfX: Y position - top extent + half height (16-bit); TestHitOverlap subtracts the other centre [shared hit-test names] (2 bytes, to $0013)
HitCenterX = $14            ; HitCenterXOfX: X position - left extent + half width (16-bit); TestHitOverlap [shared hit-test names] (2 bytes, to $0015)
CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject keeps the slot it found, InitObject copies it to EVTParent; also borrowed as a scratch index by map routines [shared kernel-misc names]
ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index [shared kernel-misc names]
IrqPpuAddrHi = $1C          ; default IRQ hook (installed by ProMain in IRQFunPtr) writes it to PPUADDR, then IrqPpuAddrLo [shared kernel-misc names]
IrqPpuAddrLo = $1D          ; default IRQ hook: second PPUADDR write [shared kernel-misc names]
IrqPPUCTRL = $20            ; default IRQ hook: written to PPUCTRL after the split [shared kernel-misc names]
IrqPPUMASK = $21            ; default IRQ hook: written to PPUMASK after the split [shared kernel-misc names]
IrqScrollX = $22            ; default IRQ hook: first PPUSCROLL write [shared kernel-misc names]
IrqScrollY = $23            ; default IRQ hook: second PPUSCROLL write [shared kernel-misc names]
FrameCounterMid = $27       ; middle byte of the 24-bit FrameCounter (NMIAPPFun adds the carry) [shared kernel-misc names]
FrameCounterHi = $28        ; high byte of the 24-bit FrameCounter [shared kernel-misc names]
NmiClearedBytes = $29       ; [g5] set to 0 by NMIAPPFun at every NMI, read nowhere (Bulls-eye, Pool Pro ...) [shared kernel-misc names] (3 bytes, to $002B)
OAMRotate = $38             ; OAM offset of the next sprite: DrawObjectSprites starts at it and adds $C4 per sprite, ClrACTFun adds $4C each frame (sprite rotation) [shared kernel-misc names]
NmiSavedSP = $39            ; NmiVramBurst/NmiVramBurstColumn: TSX/STX before using the stack page as a source, TXS after [shared kernel-misc names]
IRQFunPtrHi = $3B           ; high byte of IRQFunPtr (ProMain/SetVect) [shared kernel-misc names]
NMIFunPtrHi = $3D           ; high byte of NMIFunPtr (ProMain/SetVect) [shared kernel-misc names]
PauseState = $3F            ; [g5] HandlePause: Start toggles it ($00/$FF); while nonzero the objects are drawn but not run; some games store $80 in it [shared kernel-misc names]
StageLayout = $4A           ; record byte 0: DrawStageNametables picks the nametable layout from bits 0-1 [shared load-stage names]
StageGfxBits = $4B          ; record byte 1: ORed into Reg2010_Shadow / $2010 by LoadStage [shared load-stage names]
StageChrBank0 = $4C         ; record byte 4: plus LaunchChrBase, to ChrBank0000 [shared load-stage names]
StageChrBank1 = $4D         ; record byte 5: plus LaunchChrBase, to ChrBank0800 [shared load-stage names]
StageFirstScreen = $4E      ; record bytes 8-9: number of the stage's first 1 KB screen; DrawNametable takes bank (n+$17)/8 and offset ((n+$17)&7)*1KB; QueueScreenBlock and CopyScreenAttribute add it too [shared load-stage names] (2 bytes, to $004F)
StagePalettePtr = $50       ; record bytes 10-11: palette data LoadStage copies to PaletteBuffer [shared load-stage names] (2 bytes, to $0051)
StageNumber = $52           ; set by the game before LoadStage, indexes the stage record table [shared load-stage names]
StageChrHiBits = $53        ; record byte 6: ORed into Reg2018_Shadow / $2018 [shared load-stage names]
StageRecordByte7 = $54      ; record byte 7, stored only [shared load-stage names]
StageStartNametable = $55   ; set by the game; LoadStage puts bits 0-1 in PPUCTRL_Shadow [shared load-stage names]
StageRecordByte3 = $56      ; record byte 3, stored only [shared load-stage names]
StageRecordByte2 = $57      ; record byte 2, stored only [shared load-stage names]
StageStartScrollY = $58     ; set by the game: LoadStage ScrollY = low nibble * 16, bit 4 selects the lower nametable [shared load-stage names]
StageStartScrollX = $59     ; set by the game: LoadStage ScrollX = low nibble * 16, bit 4 selects the right nametable [shared load-stage names]
MapNumber = $5C             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records [shared map-scroller names]
CamScreenRow = $5E          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow [shared map-scroller names]
CamScreenCol = $5F          ; camera: screen column (compared with MapWidth) [shared map-scroller names]
MapScreenRow = $60          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*) [shared map-scroller names]
MapScreenCol = $61          ; map position: screen column [shared map-scroller names]
CamMetaRow = $62            ; camera: metatile row inside the screen [shared map-scroller names]
CamMetaCol = $63            ; camera: metatile column inside the screen [shared map-scroller names]
MapMetaRow = $64            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it) [shared map-scroller names]
MapMetaCol = $65            ; map position: metatile column (BuildMapRow steps it) [shared map-scroller names]
CamTileRow = $66            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0) [shared map-scroller names]
CamTileCol = $67            ; camera: nametable tile column [shared map-scroller names]
MapTileRow = $68            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0) [shared map-scroller names]
MapTileCol = $69            ; map position: tile column [shared map-scroller names]
MapHeight = $6E             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom) [shared map-scroller names]
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it) [shared map-scroller names]
MapBottomLimit = $70        ; LoadMap header bytes 2-3: CheckMapBottomEdge subtracts it [shared map-scroller names] (2 bytes, to $0071)
MapScreenTable = $72        ; LoadMap header: pointer to the screen table (GetMapMetatile) [shared map-scroller names] (2 bytes, to $0073)
MapMetatileTable = $74      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it [shared map-scroller names] (2 bytes, to $0075)
MapPalettePtr = $76         ; LoadMap header: palette data copied to PaletteBuffer by LoadMap [shared map-scroller names] (2 bytes, to $0077)
MapHeaderWord78 = $78       ; LoadMap header word, stored only in the decoded code (never-run library code reads ($78),Y) [shared map-scroller names] (2 bytes, to $0079)
MapScreenInfoTable = $7A    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($7A),Y (scroll bits for UpdateScreenScrollFlags) [shared map-scroller names] (2 bytes, to $007B)
MapHeaderWord7C = $7C       ; LoadMap header word, stored only in the decoded code (never-run library code adds it as a base) [shared map-scroller names] (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y [shared map-scroller names]
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X [shared map-scroller names]
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them [shared map-scroller names]
MapBank = $81               ; LoadMap header byte: bank of the map data, mapped by UpdateMapScroll/SpawnMapObjects [shared map-scroller names]
MapGfxBits = $82            ; LoadMap: ORed into Reg2010_Shadow [shared map-scroller names]
MapChrBank0 = $83           ; LoadMap: plus LaunchChrBase, to ChrBank0000 [shared map-scroller names]
MapChrBank1 = $84           ; LoadMap: plus LaunchChrBase, to ChrBank0800 [shared map-scroller names]
MapChrHiBits = $85          ; LoadMap: ORed into Reg2018_Shadow [shared map-scroller names]
MapHeaderByte = $86         ; LoadMap header byte after MapChrHiBits, stored only [shared map-scroller names]
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0 [shared map-scroller names]
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip ($0100), read by NmiVramBurst [shared map-scroller names] (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn [shared map-scroller names] (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it [shared map-scroller names] (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) [shared map-scroller names] (2 bytes, to $008F)
MapRightLimit = $90         ; LoadMap header bytes 4-5: CheckMapRightEdge subtracts it [shared map-scroller names] (2 bytes, to $0091)
SndStreamPtr = $92          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by -$5E] (2 bytes, to $0093)
SndPtr = $94                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by -$5E] (2 bytes, to $0095)
SndScratch = $96            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory [shared sound-driver names] (2 bytes, to $0097)
SndTrackPtr = $98           ; StartSoundTracks: start of the track's stream, first byte tested for format [shared sound-driver names] (2 bytes, to $0099)
SndHeaderPtr = $9A          ; StartSoundTracks: sound header from the pointer table, ($F8),Y [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by -$5E] (2 bytes, to $009B)
SndTrackCount = $9C         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track [shared sound-driver names]
SndPeriod = $9E             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) [shared sound-driver names] (2 bytes, to $009F)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by NmiVramBurst through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips [shared map-scroller names] (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here (UploadMapColumn) [shared map-scroller names] (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) [shared map-scroller names] (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow [shared kernel-misc names]
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase [shared kernel-misc names]
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame [shared kernel-misc names]
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index [shared kernel-misc names] (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 [shared kernel-misc names] (256 bytes, to $04FF)
MapWrap = $0500             ; map wrap flags: bit 6 wrap horizontally (MoveMapCamera wraps CamScreenCol, LimitMapScrollX skips the X limit), bit 7 vertically; State30 writes 0, nothing else sets it
NegSpeedEighth = $0550      ; never-run library code after SilenceSquare1 ($D569): negated 16-bit Y speed of object 0 divided by 8 (low byte) is stored here
Sq1VolCopy = $0556          ; SilenceSquare1: copy of the SQ1_VOL write ($30); written only
Sq1SweepCopy = $0557        ; SilenceSquare1: copy of the SQ1_SWEEP write ($7F); written only
Sq1LoCopy = $0558           ; SilenceSquare1: copy of the SQ1_LO write (0); written only
Sq1HiCopy = $0559           ; SilenceSquare1: copy of the SQ1_HI write (0); written only
ResetRoundUnused = $056F    ; zeroed by ResetRoundVars with the spawn timers; no other use
Type2Timer = $0570          ; spawn timer of object type 2 (hit class 2): +1 every 16 frames once Difficulty > 0; at Type2Interval it restarts from 0 and the object enters at Y $F0, X random $70-$EF; ResetRoundVars 0
Type3Timer = $0571          ; spawn timer of object type 3 (hit class 3): +1 per frame; at Type3Interval 0 and the object enters at Y $F0 with X and the next interval from the table at $A780
Type4Timer = $0572          ; spawn timer of object type 4 (hit class 4): +1 per frame; at Type4Interval 0, X and next interval from the table at $A78C
Type5Timer = $0573          ; spawn timer of object type 5 (hit class 5): +1 per frame; at Type5Interval 0 and the object enters at X $F0, Y random $50-$EF, moving left
Bonus200Timer = $0574       ; spawn timer of object type 1 (SpawnBonus200, hit class 6): +1 per frame; at Bonus200Interval 0 and it enters at Y $F0, X random $60-$EF
Type6Timer = $0575          ; spawn timer of object type 6 (hit class 7): +1 per frame; at Type6Interval 0 and it enters at Y $30, X random $20-$EF
Type7Timer = $0576          ; spawn timer of object type 7 (hit class 8): +1 per frame; at Type7Interval 0 and it enters at Y $F0, X random $20-$EF
Type3Interval = $0577       ; frames between type-3 spawns: second byte of the random entry of the table at $A780 (Type3Timer is compared with it); never set before the first spawn (RAM clear 0)
Type4Interval = $0578       ; frames between type-4 spawns: second byte of the entry of the table at $A78C
PlayerHit = $0579           ; HandlePlayerHit: 1 when the player touched a hazard (a life lost, sound $14), then no more hits are taken; 0 for the bonus classes 6/9; the player handler stops and starts its crash action when set; ResetRoundVars 0
PaletteCycleFlag = $057A    ; CyclePalette toggles it every 16 frames and copies one of two colour sets to the palette; ResetRoundVars 0
Lives = $057B               ; lives: State40 3, HandlePlayerHit -1; DrawLives shows it; State42 restarts the round while non-zero, else game over
ScoreDigits = $057C         ; four score digits 0-9 (thousands first): SetScoreDigits fills them, AddScore adds ScoreAdd with decimal carry (9999 at most), DrawScore shows them, UpdateDifficulty picks Difficulty from them (4 bytes, to $057F)
ScoreAdd = $0580            ; units to add to the score: 2 for the type-1 bonus, 5 for the type-8 bonus; AddScore counts it down to 0
Bonus200Touched = $0581     ; HandlePlayerHit 1 when the player touches hit class 6; the type-1 object's handler then adds 2 to the score and clears it (also when it leaves the screen); ResetRoundVars 0
Bonus500Timer = $0582       ; spawn timer of object type 8 (SpawnBonus500, hit class 9): +1 per frame; at Bonus500Interval 0 and it enters at Y $F0, X random $20-$BF
Bonus500Touched = $0583     ; HandlePlayerHit 1 when the player touches hit class 9; the type-8 handler adds 5 to the score and clears it
Type9Timer = $0584          ; spawn timer of object type 9: +1 per frame, at $FF it restarts and the object enters at X $F0, Y $30
Type2Interval = $0585       ; LoadDifficulty: byte 0 of the difficulty entry; Type2Timer limit (in 16-frame units)
Type5Interval = $0588       ; LoadDifficulty byte 1; Type5Timer limit
Type6Interval = $0589       ; LoadDifficulty byte 2; Type6Timer limit
Type7Interval = $058A       ; LoadDifficulty byte 3; Type7Timer limit
Bonus200Interval = $058B    ; LoadDifficulty byte 4; Bonus200Timer limit
Bonus500Interval = $058C    ; LoadDifficulty byte 5; Bonus500Timer limit
Difficulty = $058D          ; level 0-4 set by UpdateDifficulty from ScoreDigits; LoadDifficulty indexes its 8-byte entries with it; types 2 and 11 do not spawn at 0
CrashDone = $058E           ; set to 1 when the player's crash animation ends (CheckAnimLastTick); State42 then clears the objects and restarts the round or ends the game; ResetRoundVars 0
Type11Timer = $058F         ; spawn timer of object type 11 (hit class 5): +1 every 16 frames once Difficulty > 0; at Type11Interval 0 and it enters at X 8, Y $88
Type11Interval = $0590      ; LoadDifficulty byte 6; Type11Timer limit
PausedPlayerAction = $0591  ; the player's EVTAction saved when PauseState is set (the player shows its pause action 3); put back when the pause ends
ReturnDelay = $0592         ; WaitThenReturnToMenu counts it up to $40, then ReturnToMenu
PlayerCrashing = $0593      ; 1 while the player's crash action runs; State42 skips HandlePause then; ResetRoundVars 0
ObjAnimSet = $0820          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 [shared kernel-objects names] (16 bytes, to $082F)
ObjYFrac = $0830            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac [shared kernel-objects names] (16 bytes, to $083F)
ObjYHi = $0850              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) [shared kernel-objects names] (16 bytes, to $085F)
ObjXFrac = $0860            ; n=6: X position fraction, MoveObjectX [shared kernel-objects names] (16 bytes, to $086F)
ObjXHi = $0880              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects [shared kernel-objects names] (16 bytes, to $088F)
ObjFrame = $08B0            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it [shared kernel-objects names] (16 bytes, to $08BF)
ObjFlags = $08C0            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects [shared kernel-objects names] (16 bytes, to $08CF)
ObjAnimTick = $08D0         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks [shared kernel-objects names] (16 bytes, to $08DF)
ObjAnimTicks = $08E0        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) [shared kernel-objects names] (16 bytes, to $08EF)
ObjAnimFrame = $08F0        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames [shared kernel-objects names] (16 bytes, to $08FF)
ObjAnimFrames = $0900       ; n=16: length of the animation list, from the animation header (EVTCVTFun) [shared kernel-objects names] (16 bytes, to $090F)
ObjSpeedYFrac = $0910       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) [shared kernel-objects names] (16 bytes, to $091F)
ObjSpeedYLo = $0920         ; n=18: Y speed, whole pixels [shared kernel-objects names] (16 bytes, to $092F)
ObjSpeedYHi = $0930         ; n=19: Y speed, sign byte ($FF when negative) [shared kernel-objects names] (16 bytes, to $093F)
ObjSpeedXFrac = $0940       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) [shared kernel-objects names] (16 bytes, to $094F)
ObjSpeedXLo = $0950         ; n=21: X speed, whole pixels [shared kernel-objects names] (16 bytes, to $095F)
ObjSpeedXHi = $0960         ; n=22: X speed, sign byte [shared kernel-objects names] (16 bytes, to $096F)
ObjHealth = $09B0           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable [shared kernel-objects names] (16 bytes, to $09BF)
ObjDamage = $09C0           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit [shared kernel-objects names] (16 bytes, to $09CF)
ObjHitClass = $09D0         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 [shared kernel-objects names] (16 bytes, to $09DF)
ObjHitBy = $09E0            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 [shared kernel-objects names] (16 bytes, to $09EF)
ObjAnimListLo = $0A00       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) [shared kernel-objects names] (16 bytes, to $0A0F)
ObjAnimListHi = $0A10       ; n=33: high byte of the same [shared kernel-objects names] (16 bytes, to $0A1F)
ObjHandlerLo = $0A20        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there [shared kernel-objects names] (16 bytes, to $0A2F)
ObjHandlerHi = $0A30        ; n=35: high byte of the same [shared kernel-objects names] (16 bytes, to $0A3F)
ObjDataPtrLo = $0A40        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by never-run library code next to the hit tests ($F0C8 in Free Throws: byte at offset from the hitbox sizes -> $0E) [shared kernel-objects names] (16 bytes, to $0A4F)
ObjDataPtrHi = $0A50        ; n=37: high byte of the same [shared kernel-objects names] (16 bytes, to $0A5F)
ObjHitTop = $0A60           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX [shared kernel-objects names] (16 bytes, to $0A6F)
ObjHitLeft = $0A70          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) [shared kernel-objects names] (16 bytes, to $0A7F)
ObjHitBottom = $0A80        ; n=40: hitbox extent below the position [shared kernel-objects names] (16 bytes, to $0A8F)
ObjHitRight = $0A90         ; n=41: hitbox extent right of the position [shared kernel-objects names] (16 bytes, to $0A9F)
ObjFrameBank = $0AB0        ; n=43: InitObject byte 13; DrawObjects maps it before DrawObject (frame table) [shared kernel-objects names] (16 bytes, to $0ABF)
ObjSpriteAttr = $0AC0       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects [shared kernel-objects names] (16 bytes, to $0ACF)
ObjInitByte15 = $0AD0       ; n=45: InitObject record byte 15, stored only [shared kernel-objects names] (16 bytes, to $0ADF)
ObjStepYLo = $0AF0          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY [shared kernel-objects names] (16 bytes, to $0AFF)
ObjStepYHi = $0B00          ; n=48: high byte of the same [shared kernel-objects names] (16 bytes, to $0B0F)
ObjStepXLo = $0B20          ; n=50: this frame's X step, MoveObjectX [shared kernel-objects names] (16 bytes, to $0B2F)
ObjStepXHi = $0B30          ; n=51: high byte of the same [shared kernel-objects names] (16 bytes, to $0B3F)
ObjAccelYFrac = $0B40       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 [shared kernel-objects names] (16 bytes, to $0B4F)
ObjAccelYLo = $0B50         ; n=53 [shared kernel-objects names] (16 bytes, to $0B5F)
ObjAccelYHi = $0B60         ; n=54 [shared kernel-objects names] (16 bytes, to $0B6F)
ObjAccelXFrac = $0B70       ; n=55: X acceleration, MoveObjectX [shared kernel-objects names] (16 bytes, to $0B7F)
ObjAccelXLo = $0B80         ; n=56 [shared kernel-objects names] (16 bytes, to $0B8F)
ObjAccelXHi = $0B90         ; n=57 [shared kernel-objects names] (16 bytes, to $0B9F)
ObjHitTop2 = $0BA0          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) [shared kernel-objects names] (16 bytes, to $0BAF)
ObjHitLeft2 = $0BB0         ; n=59 [shared kernel-objects names] (16 bytes, to $0BBF)
ObjHitBottom2 = $0BC0       ; n=60 [shared kernel-objects names] (16 bytes, to $0BCF)
ObjHitRight2 = $0BD0        ; n=61 [shared kernel-objects names] (16 bytes, to $0BDF)
ObjClearMark = $0BE0        ; n=62: set to $FF by ClearObject [shared kernel-objects names] (16 bytes, to $0BEF)
MapObjectIndex = $0C00      ; SpawnMapObjects: index of the next 16-byte object record of the map (INC); LoadMap 0
MapObjectIndexHi = $0C01    ; cleared by LoadMap next to MapObjectIndex, not read
SpawnType = $0C02           ; record byte 0 -> EVTType (InitObject) [shared spawn-record names]
SpawnAction = $0C03         ; byte 1 -> EVTAction / ObjAction [shared spawn-record names]
SpawnAnimSet = $0C04        ; byte 2 -> ObjAnimSet [shared spawn-record names]
SpawnAngle = $0C05          ; byte 3 -> EVTAngle / ObjAngle [shared spawn-record names]
SpawnY = $0C06              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites [shared spawn-record names]
SpawnYHi = $0C07            ; byte 5 -> ObjYHi [shared spawn-record names]
SpawnX = $0C08              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites [shared spawn-record names]
SpawnXHi = $0C09            ; byte 7 -> ObjXHi [shared spawn-record names]
SpawnHitClass = $0C0A       ; byte 8 -> ObjHitClass [shared spawn-record names]
SpawnFlags = $0C0B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites) [shared spawn-record names]
SpawnHealth = $0C0C         ; byte 10 -> ObjHealth [shared spawn-record names]
SpawnDamage = $0C0D         ; byte 11 -> ObjDamage [shared spawn-record names]
SpawnProBank = $0C0E        ; byte 12 -> EVTPROBank / ObjProBank [shared spawn-record names]
SpawnFrameBank = $0C0F      ; byte 13 -> ObjFrameBank [shared spawn-record names]
SpawnSpriteAttr = $0C10     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites [shared spawn-record names]
SpawnByte15 = $0C11         ; byte 15 -> ObjInitByte15 [shared spawn-record names]
SndNoteTimer = $0C13        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 [shared sound-driver names] (6 bytes, to $0C18)
SndChanSound = $0C19        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C1E)
SndChanTempo = $0C1F        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it [shared sound-driver names] (6 bytes, to $0C24)
SndChanFlags = $0C25        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C2A)
SndLoopCount = $0C2B        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C30)
SndStreamLo = $0C37         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C3C)
SndStreamHi = $0C3D         ; per channel: stream position high byte [shared sound-driver names] (6 bytes, to $0C42)
SndLoopStartLo = $0C43      ; per channel: $FB loop point low byte, restored by $FE n [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C48)
SndLoopStartHi = $0C49      ; per channel: $FB loop point high byte [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C4E)
SndReturnLo = $0C5B         ; per channel: return address low byte of a $FD call [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C60)
SndReturnHi = $0C61         ; per channel: return address high byte of a $FD call [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (6 bytes, to $0C66)
SndPeriodHiLast = $0C67     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (3 bytes, to $0C69)
SndCurChannel = $0C6A       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver [shared sound-driver names]
SndChanVolume = $0C6D       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by the driver [shared sound-driver names] (2 bytes, to $0C6E)
SndCurRegOffset = $0C6F     ; APU register offset of the channel being updated (UpdateSoundChannels from the table); read by the stop handler [shared sound-driver names]
SndCurSound = $0C70         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks [shared sound-driver names]
SndNoteLevel = $0C73        ; per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and the driver [shared sound-driver names] (3 bytes, to $0C75)
SndTriangleTick = $0C76     ; cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40 [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712]
SndChanDuty = $0C79         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data [shared sound-driver names] (2 bytes, to $0C7A)
SndMuteFlag = $0C7B         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712]
SndFrameDivider = $0C7C     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code [shared sound-driver names]
SndVolumeLimit = $0C7F      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (3 bytes, to $0C81)
SndFrameDivCount = $0C82    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0C84         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 [shared sound-driver names] (6 bytes, to $0C89)
SndSweepCh4 = $0C8C         ; sweep byte of channel 4 kept (format-1 data); written only [shared sound-driver names]
SndDrumKitOffset = $0C96    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712]
SndPeriodOffset = $0C98     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 [shared sound-driver names] (3 bytes, to $0C9A)
SndTriLinear = $0C9B        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712]
SndStoppedReg = $0C9C       ; register offset stored by the stop handler; written only [shared sound-driver names]
SndOctave = $0C9D           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 [shared sound-driver names] (3 bytes, to $0C9F)
SndTranspose = $0CA0        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command [shared sound-driver names] (3 bytes, to $0CA2)
SndNotePeriodLo = $0CA3     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) [shared sound-driver names] (3 bytes, to $0CA5)
SndNotePeriodHi = $0CA6     ; per channel: note period high byte [shared sound-driver names] (3 bytes, to $0CA8)
SndVolEnvelope = $0CA9      ; squares: volume envelope number (table), bit 7 = none; from the $D command [shared sound-driver names] (2 bytes, to $0CAA)
SndVolEnvDelay = $0CAB      ; squares: frames until the next envelope step (high nibble of the envelope byte) [shared sound-driver names] (2 bytes, to $0CAC)
SndVolEnvStep = $0CAD       ; squares: position in the volume envelope [shared sound-driver names] (2 bytes, to $0CAE)
SndVolEnvLoopCount = $0CAF  ; squares: repeats done of an envelope $FE loop [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (2 bytes, to $0CB0)
SndVolEnvLoopStep = $0CB1   ; squares: envelope loop start ($FD mark) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (2 bytes, to $0CB2)
SndReleaseTime = $0CB3      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) [shared sound-driver names] (2 bytes, to $0CB4)
SndReleaseFraction = $0CB5  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength [shared sound-driver names] (2 bytes, to $0CB6)
SndFadeRate = $0CB7         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer [shared sound-driver names] (2 bytes, to $0CB8)
SndFadeTimer = $0CB9        ; squares: counts down to the next fade step [shared sound-driver names] (2 bytes, to $0CBA)
SndPeriodLoLast = $0CBB     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume [shared sound-driver names] (2 bytes, to $0CBC)
SndPitchEnvDelaySet = $0CBD ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $0CBE)
SndPitchEnvDelay = $0CBF    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (2 bytes, to $0CC0)
SndPitchEnvScale = $0CC1    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $0CC2)
SndPitchEnvelope = $0CC3    ; squares: pitch envelope number (table), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $0CC4)
SndPitchEnvStep = $0CC5     ; squares: position in the pitch envelope [shared sound-driver names] (2 bytes, to $0CC6)
SndPitchEnvLoopStep = $0CC7 ; squares: pitch envelope loop start [shared sound-driver names] (2 bytes, to $0CC8)
SndPitchEnvLoopCount = $0CC9; squares: repeats done of a pitch envelope loop [shared sound-driver names] (2 bytes, to $0CCA)
SndAltDuty = $0CCB          ; squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode [shared sound-driver names] (2 bytes, to $0CCC)
SndEchoMode = $0CCD         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (2 bytes, to $0CCE)
SndPeriodHistIndex = $0CCF  ; squares: next slot (0-3) of the period history ring [shared sound-driver names] (2 bytes, to $0CD0)
SndVolumeDrop = $0CD1       ; squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start [shared sound-driver names] (2 bytes, to $0CD2)
SndPeriodHistLo = $0CD3     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo [shared sound-driver names] (8 bytes, to $0CDA)
SndPeriodHistHi = $0CDB     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712] (4 bytes, to $0CDE)
SndRequest = $0CDF          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$712]
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button) [shared sound-driver names]
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu [shared sound-driver names]
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld [shared sound-driver names] (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only [shared sound-driver names]
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only [shared sound-driver names] (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write [shared sound-driver names] (4 bytes, to $0FFF)
