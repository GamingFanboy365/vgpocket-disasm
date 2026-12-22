; RAM names of Jewels, from data/ram/g41_jewels.txt

HitHalfWidth = $10          ; HitCenterXOfX: (hitbox left + right extent) / 2 of object X; TestHitOverlap adds it to the other half-width
HitCenterY = $12            ; HitCenterYOfX: Y position - top extent + half height (16-bit); TestHitOverlap subtracts the other centre (2 bytes, to $0013)
HitCenterX = $14            ; HitCenterXOfX: X position - left extent + half width (16-bit); TestHitOverlap (2 bytes, to $0015)
CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject keeps the slot it found, InitObject copies it to EVTParent; also borrowed as a scratch index by map routines
ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index
IrqPPUCTRL = $20            ; default IRQ hook: written to PPUCTRL after the split
FrameCounterMid = $27       ; middle byte of the 24-bit FrameCounter (NMIAPPFun adds the carry)
FrameCounterHi = $28        ; high byte of the 24-bit FrameCounter
NmiClearedBytes = $29       ; [g5] set to 0 by NMIAPPFun at every NMI, read nowhere (Bulls-eye, Pool Pro ...) (3 bytes, to $002B)
OAMRotate = $38             ; OAM offset of the next sprite: DrawObjectSprites starts at it and adds $C4 per sprite, ClrACTFun adds $4C each frame (sprite rotation)
NmiSavedSP = $39            ; NmiVramBurst/NmiVramBurstColumn: TSX/STX before using the stack page as a source, TXS after
IRQFunPtrHi = $3B           ; high byte of IRQFunPtr (ProMain/SetVect)
NMIFunPtrHi = $3D           ; high byte of NMIFunPtr (ProMain/SetVect)
PauseState = $3F            ; [g5] HandlePause: Start toggles it ($00/$FF); while nonzero the objects are drawn but not run; some games store $80 in it
StageLayout = $4A           ; record byte 0: DrawStageNametables picks the nametable layout from bits 0-1
StageGfxBits = $4B          ; record byte 1: ORed into Reg2010_Shadow / $2010 by LoadStage
StageChrBank0 = $4C         ; record byte 4: plus LaunchChrBase, to ChrBank0000
StageChrBank1 = $4D         ; record byte 5: plus LaunchChrBase, to ChrBank0800
StageFirstScreen = $4E      ; record bytes 8-9: number of the stage's first 1 KB screen; DrawNametable takes bank (n+$17)/8 and offset ((n+$17)&7)*1KB; QueueScreenBlock and CopyScreenAttribute add it too (2 bytes, to $004F)
StagePalettePtr = $50       ; record bytes 10-11: palette data LoadStage copies to PaletteBuffer (2 bytes, to $0051)
StageNumber = $52           ; set by the game before LoadStage, indexes the stage record table
StageChrHiBits = $53        ; record byte 6: ORed into Reg2018_Shadow / $2018
StageRecordByte7 = $54      ; record byte 7, stored only
StageStartNametable = $55   ; set by the game; LoadStage puts bits 0-1 in PPUCTRL_Shadow
StageRecordByte3 = $56      ; record byte 3, stored only
StageRecordByte2 = $57      ; record byte 2, stored only
StageStartScrollY = $58     ; set by the game: LoadStage ScrollY = low nibble * 16, bit 4 selects the lower nametable
StageStartScrollX = $59     ; set by the game: LoadStage ScrollX = low nibble * 16, bit 4 selects the right nametable
MapNumber = $5C             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X
MapBank = $81               ; LoadMap header byte: bank of the map data, mapped at $8000 by UpdateMapScroll/SpawnMapObjects
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip ($0100), read by NmiVramBurst (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) (2 bytes, to $008F)
SndStreamPtr = $92          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 (2 bytes, to $0093)
SndPtr = $94                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) (2 bytes, to $0095)
SndScratch = $96            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory (2 bytes, to $0097)
SndTrackPtr = $98           ; StartSoundTracks: start of the track's stream, first byte tested for format (2 bytes, to $0099)
SndHeaderPtr = $9A          ; StartSoundTracks: sound header from the pointer table, ($F8),Y (2 bytes, to $009B)
SndTrackCount = $9C         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track
SndPeriod = $9E             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) (2 bytes, to $009F)
ReturnStub = $0100          ; ReturnToMenu copies its stub here (X loop) and JMPs to $0100 (only where the module's code uses $0100 for nothing else) (64 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 (256 bytes, to $04FF)
SplitScrollX = $056F        ; IRQ hook at $FA84: written to PPUSCROLL at the split, stepped down by 2 until it is 8 (slide-in); State40 0, read at $A14A
NextPiece = $0570           ; next piece, jewel kinds top to bottom: PickNextPiece (random from $A79C), TakeNextPiece copies it to FallingPiece, DrawNextPiece (3 bytes, to $0572)
FallingPiece = $0573        ; falling piece, kinds top to bottom: TakeNextPiece, RotatePiece, DrawPieceTop/Middle/BottomJewel, StorePieceInWell; AddMatchScore sets all three to 7 (bomb) (3 bytes, to $0575)
WellBlockPpuAddr = $0576    ; QueueWellBlock: PPU position for QueueScreenBlockX2 ($02/$03), from the cell table $A6E4 or set by DrawNextPiece/BlinkMessage0310 (2 bytes, to $0577)
WellBlockSource = $0578     ; QueueWellBlock: screen offset of the block ($04/$05), from the jewel block table $A78C or the cell table (background) (2 bytes, to $0579)
WellBlockWidth = $057A      ; QueueWellBlock: block width in tiles ($06), 2 for a cell
WellBlockHeight = $057B     ; QueueWellBlock: block height in tiles ($07)
PieceColumn = $057C         ; column 0-5 of the falling piece (State43 3, MovePieceRight/Left); FindMatches/NextWellCell reuse it as the scan column
PieceRow = $057D            ; row 0-13 of the piece's bottom jewel (State43 1, UpdateFallingPiece/MovePieceDown + 1); DrawFallingPiece, CheckPieceLanded; scan row in FindMatches
PieceCell = $057E           ; well cell of the piece's bottom jewel (State43 9, +6 per row, +-1 per column); StorePieceInWell, DrawPiece*; scan cell in FindMatches
FallTimer = $057F           ; UpdateFallingPiece: frames left before the piece drops a row, reloaded from FallDelay (State43, State44)
OldPieceCell = $0580        ; PieceCell before a move (MovePieceRight/Left) or rotation; EraseOldPieceCells redraws the cells from it upwards
BlockQueueCount = $0581     ; QueueWellBlock counts its calls to 3, then RunDrawingFrame and 0; State43 0
CursorColumn = $0582        ; match cursor column (LoadPieceCursor, CountMatch*, RecordMatch*); CollapseWellColumns 0-5
CursorRow = $0583           ; match cursor row (LoadPieceCursor, CountMatch*, GatherColumnJewels, StackColumnJewels, RedrawColumn); GetWellCellIndex indexes the row table with it
CursorCell = $0584          ; well cell of the cursor: GetWellCellIndex = row offset + column; read by CountMatch*, AddCellToMatchList, DrawWellCell, MatchAllCellsOfLandedKind
MatchListCount = $0585      ; entries in MatchCells/MatchKinds (AddCellToMatchList + 1, FindMatches/HandleBombPiece 0); AddMatchScore adds it to the jewel count
MatchKind = $0586           ; jewel kind being matched (CountMatch* take it from the cell, MatchAllCellsOfLandedKind); AddCellToMatchList stores it in MatchKinds
MatchSearch = $0587         ; FindCellInMatchList: entry index counted down from MatchListCount, $FF = cell not in the list (AddCellToMatchList tests it)
FlashCount = $0588          ; FlashMatchedJewels / FlashMatchedCellsBlock7: 10 flashes counted down
InputDelay = $0589          ; HandlePieceInput: 4 after a sideways move, counted down by CountDownInputDelay; BlinkMessage0310 uses it as its 8-frame timer
BlinkPhase = $058A          ; BlinkMessage0310: toggled (EOR 1) to pick one of the two blocks; ResetGameVariables 0
PointsDigits = $058B        ; AddMatchScore: the points of a match as digits (TakeDecimalDigit), the last two 0; the digit object handlers (from $A053) show them as frames (5 bytes, to $058F)
PointsShown = $0590         ; SpawnTypes1to5 sets 1 (the points objects are up); their handler clears it; State46 waits for 0 before FindMatches
DigitValue = $0591          ; TakeDecimalDigit: number being split into digits (16-bit), remainder written back; DrawHiScore/DrawScorePanel/AddMatchScore load it (2 bytes, to $0592)
DigitDivisor = $0593        ; TakeDecimalDigit: divisor 10000/1000/100/10 for Divide32by16 (2 bytes, to $0594)
HiScore = $0595             ; high score (16-bit, shown with two zeros); UpdateHiScore copies Score into it when higher; DrawHiScore (2 bytes, to $0596)
Score = $0597               ; score (16-bit, shown with two zeros): AddMatchScore adds the table $B3BB[count]; ResetGameVariables 0; DrawScorePanel (2 bytes, to $0598)
JewelCount = $0599          ; jewels cleared (16-bit): AddMatchScore adds MatchListCount; DrawScorePanel (2 bytes, to $059A)
LevelNumber = $059B         ; level: ResetGameVariables 1, AdvanceLevel + 1 (compared with 10); DrawScorePanel, SetLevelBackgroundColor
BombPending = $059E         ; AddMatchScore 1 every 80 jewels (next piece is a bomb); PickNextPiece/TakeNextPiece skip while set; HandleBombPiece clears
JewelsToBomb = $059F        ; AddMatchScore: jewels counted toward the next bomb, $50 subtracted when reached
FallDelay = $05A1           ; frames per row: ResetGameVariables $28, AdvanceLevel from $B398 (2 from level 10); copied to FallTimer
RunCount = $05A2            ; equal jewels counted by CountMatch* (compared with 2), counted down by RecordMatch*; GatherColumnJewels' jewel count; loop counter of the flash and list routines
MatchCells = $05A3          ; match list, well cell of each entry (32 bytes cleared by ClearMatchCellList): AddCellToMatchList, HandleBombPiece, MatchAllCellsOfLandedKind; read by the flash/clear routines (32 bytes, to $05C2)
MatchKinds = $05C3          ; match list, jewel kind of each entry (ClearMatchKindList); also the column stack of GatherColumnJewels/StackColumnJewels (32 bytes, to $05E2)
Well = $05E3                ; the well, 6 columns x 14 rows of jewel kinds (0 empty, 1-7): StorePieceInWell, CountMatch*, CheckPieceLanded, ClearMatchedCells, StackColumnJewels; ClearWell clears 84 (84 bytes, to $0636)
ObjAction = $0818           ; EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (24 bytes, to $082F)
ObjAnimSet = $0830          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (24 bytes, to $0847)
ObjYFrac = $0848            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (24 bytes, to $085F)
ObjYLo = $0860              ; EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (24 bytes, to $0877)
ObjYHi = $0878              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (24 bytes, to $088F)
ObjXFrac = $0890            ; n=6: X position fraction, MoveObjectX (24 bytes, to $08A7)
ObjXLo = $08A8              ; EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (24 bytes, to $08BF)
ObjXHi = $08C0              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (24 bytes, to $08D7)
ObjDispY = $08D8            ; EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (24 bytes, to $08EF)
ObjDispX = $08F0            ; EVTDispX: screen X = position minus camera (DrawObjects) (24 bytes, to $0907)
ObjFrame = $0908            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (24 bytes, to $091F)
ObjFlags = $0920            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (24 bytes, to $0937)
ObjAnimTick = $0938         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (24 bytes, to $094F)
ObjAnimTicks = $0950        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (24 bytes, to $0967)
ObjAnimFrame = $0968        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (24 bytes, to $097F)
ObjAnimFrames = $0980       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (24 bytes, to $0997)
ObjSpeedYFrac = $0998       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (24 bytes, to $09AF)
ObjSpeedYLo = $09B0         ; n=18: Y speed, whole pixels (24 bytes, to $09C7)
ObjSpeedYHi = $09C8         ; n=19: Y speed, sign byte ($FF when negative) (24 bytes, to $09DF)
ObjSpeedXFrac = $09E0       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (24 bytes, to $09F7)
ObjSpeedXLo = $09F8         ; n=21: X speed, whole pixels (24 bytes, to $0A0F)
ObjSpeedXHi = $0A10         ; n=22: X speed, sign byte (24 bytes, to $0A27)
ObjConvert = $0A28          ; EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (24 bytes, to $0A3F)
ObjParent = $0A40           ; EVTParent: slot of the spawning object ($16 in InitObject) (24 bytes, to $0A57)
ObjMoveMask = $0A58         ; EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0; bit 7: DrawObjects takes ObjDispY/X as set by the handler (no camera subtraction) (24 bytes, to $0A6F)
ObjAngle = $0A70            ; EVTAngle: InitObject byte 3 (24 bytes, to $0A87)
ObjHealth = $0A88           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (24 bytes, to $0A9F)
ObjDamage = $0AA0           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (24 bytes, to $0AB7)
ObjHitClass = $0AB8         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (24 bytes, to $0ACF)
ObjHitBy = $0AD0            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (24 bytes, to $0AE7)
ObjAnimListLo = $0B00       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (24 bytes, to $0B17)
ObjAnimListHi = $0B18       ; n=33: high byte of the same (24 bytes, to $0B2F)
ObjHandlerLo = $0B30        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (24 bytes, to $0B47)
ObjHandlerHi = $0B48        ; n=35: high byte of the same (24 bytes, to $0B5F)
ObjHitTop = $0B90           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (24 bytes, to $0BA7)
ObjHitLeft = $0BA8          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (24 bytes, to $0BBF)
ObjHitBottom = $0BC0        ; n=40: hitbox extent below the position (24 bytes, to $0BD7)
ObjHitRight = $0BD8         ; n=41: hitbox extent right of the position (24 bytes, to $0BEF)
ObjProBank = $0BF0          ; EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (24 bytes, to $0C07)
ObjFrameBank = $0C08        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (24 bytes, to $0C1F)
ObjSpriteAttr = $0C20       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (24 bytes, to $0C37)
ObjInitByte15 = $0C38       ; n=45: InitObject record byte 15, stored only (24 bytes, to $0C4F)
ObjStepYLo = $0C68          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (24 bytes, to $0C7F)
ObjStepYHi = $0C80          ; n=48: high byte of the same (24 bytes, to $0C97)
ObjStepXLo = $0CB0          ; n=50: this frame's X step, MoveObjectX (24 bytes, to $0CC7)
ObjStepXHi = $0CC8          ; n=51: high byte of the same (24 bytes, to $0CDF)
ObjAccelYFrac = $0CE0       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (24 bytes, to $0CF7)
ObjAccelYLo = $0CF8         ; n=53 (24 bytes, to $0D0F)
ObjAccelYHi = $0D10         ; n=54 (24 bytes, to $0D27)
ObjAccelXFrac = $0D28       ; n=55: X acceleration, MoveObjectX (24 bytes, to $0D3F)
ObjAccelXLo = $0D40         ; n=56 (24 bytes, to $0D57)
ObjAccelXHi = $0D58         ; n=57 (24 bytes, to $0D6F)
ObjHitTop2 = $0D70          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (24 bytes, to $0D87)
ObjHitLeft2 = $0D88         ; n=59 (24 bytes, to $0D9F)
ObjHitBottom2 = $0DA0       ; n=60 (24 bytes, to $0DB7)
ObjHitRight2 = $0DB8        ; n=61 (24 bytes, to $0DCF)
ObjClearMark = $0DD0        ; n=62: set to $FF by ClearObject (24 bytes, to $0DE7)
MapObjectIndex = $0E00      ; SpawnMapListObjects: index of the next entry of the map's object list (INC); only used by dead code
SpawnType = $0E02           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0E03         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0E04        ; byte 2 -> ObjAnimSet
SpawnAngle = $0E05          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0E06              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0E07            ; byte 5 -> ObjYHi
SpawnX = $0E08              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0E09            ; byte 7 -> ObjXHi
SpawnHitClass = $0E0A       ; byte 8 -> ObjHitClass
SpawnFlags = $0E0B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $0E0C         ; byte 10 -> ObjHealth
SpawnDamage = $0E0D         ; byte 11 -> ObjDamage
SpawnProBank = $0E0E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $0E0F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0E10     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0E11         ; byte 15 -> ObjInitByte15
SndNoteTimer = $0E13        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0E18)
SndChanSound = $0E19        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0E1E)
SndChanTempo = $0E1F        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0E24)
SndChanFlags = $0E25        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0E2A)
SndLoopCount = $0E2B        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0E30)
SndStreamLo = $0E37         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $0E3C)
SndStreamHi = $0E3D         ; per channel: stream position high byte (6 bytes, to $0E42)
SndLoopStartLo = $0E43      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0E48)
SndLoopStartHi = $0E49      ; per channel: $FB loop point high byte (6 bytes, to $0E4E)
SndReturnLo = $0E5B         ; per channel: return address low byte of a $FD call (6 bytes, to $0E60)
SndReturnHi = $0E61         ; per channel: return address high byte of a $FD call (6 bytes, to $0E66)
SndPeriodHiLast = $0E67     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0E69)
SndCurChannel = $0E6A       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0E6D       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0E6E)
SndCurRegOffset = $0E6F     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $0E70         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0E73        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0E75)
SndTriangleTick = $0E76     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0E79         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0E7A)
SndMuteFlag = $0E7B         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0E7C     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $0E7F      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $0E81)
SndFrameDivCount = $0E82    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0E84         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0E89)
SndSweepCh4 = $0E8C         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0E96    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0E98     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0E9A)
SndTriLinear = $0E9B        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $0E9C       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $0E9D           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $0E9F)
SndTranspose = $0EA0        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0EA2)
SndNotePeriodLo = $0EA3     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0EA5)
SndNotePeriodHi = $0EA6     ; per channel: note period high byte (3 bytes, to $0EA8)
SndVolEnvelope = $0EA9      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0EAA)
SndVolEnvDelay = $0EAB      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0EAC)
SndVolEnvStep = $0EAD       ; squares: position in the volume envelope (2 bytes, to $0EAE)
SndVolEnvLoopCount = $0EAF  ; squares: repeats done of an envelope $FE loop (2 bytes, to $0EB0)
SndVolEnvLoopStep = $0EB1   ; squares: envelope loop start ($FD mark) (2 bytes, to $0EB2)
SndReleaseTime = $0EB3      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0EB4)
SndReleaseFraction = $0EB5  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0EB6)
SndFadeRate = $0EB7         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0EB8)
SndFadeTimer = $0EB9        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0EBA)
SndPeriodLoLast = $0EBB     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0EBC)
SndPitchEnvDelaySet = $0EBD ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EBE)
SndPitchEnvDelay = $0EBF    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $0EC0)
SndPitchEnvScale = $0EC1    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EC2)
SndPitchEnvelope = $0EC3    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EC4)
SndPitchEnvStep = $0EC5     ; squares: position in the pitch envelope (2 bytes, to $0EC6)
SndPitchEnvLoopStep = $0EC7 ; squares: pitch envelope loop start (2 bytes, to $0EC8)
SndPitchEnvLoopCount = $0EC9; squares: repeats done of a pitch envelope loop (2 bytes, to $0ECA)
SndAltDuty = $0ECB          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0ECC)
SndEchoMode = $0ECD         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0ECE)
SndPeriodHistIndex = $0ECF  ; squares: next slot (0-3) of the period history ring (2 bytes, to $0ED0)
SndVolumeDrop = $0ED1       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $0ED2)
SndPeriodHistLo = $0ED3     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $0EDA)
SndPeriodHistHi = $0EDB     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $0EDE)
SndRequest = $0EDF          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
