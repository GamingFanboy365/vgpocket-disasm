; RAM names of Sub Hunter, from data/ram/g49_sub_hunter.txt

HitHalfWidth = $10          ; HitCenterXOfX: (hitbox left + right extent) / 2 of object X; TestHitOverlap adds it to the other half-width
HitCenterY = $12            ; HitCenterYOfX: Y position - top extent + half height (16-bit); TestHitOverlap subtracts the other centre (2 bytes, to $0013)
HitCenterX = $14            ; HitCenterXOfX: X position - left extent + half width (16-bit); TestHitOverlap (2 bytes, to $0015)
CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject keeps the slot it found, InitObject copies it to EVTParent; also borrowed as a scratch index by map routines
ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index
IrqPpuAddrHi = $1C          ; default IRQ hook (installed by ProMain in IRQFunPtr) writes it to PPUADDR, then IrqPpuAddrLo
IrqPpuAddrLo = $1D          ; default IRQ hook: second PPUADDR write
IrqPPUCTRL = $20            ; default IRQ hook: written to PPUCTRL after the split
IrqPPUMASK = $21            ; default IRQ hook: written to PPUMASK after the split
IrqScrollX = $22            ; default IRQ hook: first PPUSCROLL write
IrqScrollY = $23            ; default IRQ hook: second PPUSCROLL write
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
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it)
MapHeaderWord78 = $78       ; LoadMap header word, stored only in the decoded code (never-run library code reads ($78),Y) (2 bytes, to $0079)
MapHeaderWord7C = $7C       ; LoadMap header word, stored only in the decoded code (never-run library code adds it as a base) (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them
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
SunkSubNumber = $0579       ; HitComSub0-3/HitPlayerSub0-3 store the submarine 0-3, DrawSunkSubUpright adds 4, DrawSunkPlayerSub and $BACD index the block tables with it; also the orientation code of a placed submarine in CheckSubOverlap/CheckSubCellRange (2/3) and the cell value (1-4) in MarkPlacedSubsOnBoard
DelayLo = $057A             ; CountDownDelay: low byte of a 16-bit delay with DelayHi ($A250 sets $0158); reused as a temporary: cell range end in CheckSubCellOverlap/MarkPlacedSubsOnBoard, segment count in HitPlayerSub0-3, board cell index in PlaceComSubsRandomly/TryPlaceComSubUpright
Unused057B = $057B          ; StateMajor2 0, never read (2 bytes, to $057C)
DelayHi = $057D             ; CountDownDelay: high byte of the delay; reused as a temporary: cell bounds in CheckSubCellOverlap, cell-table index in MarkPlacedSubsOnBoard/PlaceComSubsRandomly, column in HitPlayerSub0-3/MarkHitOnPlayerSubCell, cursor X - 8 in FirePlayerShot
DelayRunning = $057E        ; CountDownDelay: 1 while the delay runs, 0 when it reaches zero (StateMajor4 waits for 0); reused as a cell loop counter (PlaceComSubsRandomly, TryPlaceComSubUpright), the cell range end in CheckSubCells, row in HitPlayerSub0-3, cursor Y - 8 in FirePlayerShot
CursorRespawnSlot = $057F   ; RespawnCursor: object slot whose position the new cursor gets; no store in the module writes it
FreeCellCount = $0580       ; CheckSubCellOverlap adds 1 when the new submarine's cell clears the placed one; CheckSubOverlap tests it against 1; cleared at $A748 and by StateMajor2
ShotTargetY = $0581         ; Y where the falling shot (type 7) stops: SpawnType7AboveCell (cell Y + 8), SetShotStartAboveObject (object Y); compared at $A1BB
CursorPickX = $0583         ; CheckCursorPick: cursor object's X; FindSubUnderCursor, CheckCursorOnSub, PickUpPlacedSub, FirePlayerShot compare/read it
CursorPickY = $0584         ; CheckCursorPick: cursor object's Y; read with CursorPickX
SelectedSub = $0585         ; submarine 0-3 taken from the list (FindSubUnderCursor counts it up to 4, PickUpPlacedSub); read by CheckSubOnBoard, DrawPlacedSub, RecordSubPlacement, GetSubBoardCell, PickSubFromList, DrawSelectedListEntry; loop counter of MarkRandomComCells
MoveLimitLeft = $0586       ; StepObjectByDpad stops Left below it (PressedLeft); set by SetMoveLimits* ($1A-$3A) and $A0/$20 elsewhere
MoveLimitRight = $0587      ; StepObjectByDpad Right limit (PressedRight); SetMoveLimits* $58/$68, $F0
MoveLimitTop = $0588        ; StepObjectByDpad Up limit (PressedUp); SetMoveLimits* $56-$76, $50
MoveLimitBottom = $0589     ; StepObjectByDpad Down limit (PressedDown); SetMoveLimits* $98/$A8
Unused058A = $058A          ; StateMajor2 0, never read
ListIndex = $058B           ; counter: list entry for DrawSubListEntry (StateMajor2 0-3), row block 0-4 of DrawFiveRowBlocks, hit segment of MarkHitOnPlayerSubCell/MarkHitInSubList, cell count of the submarine in PlaceComSubsRandomly/TryPlaceComSubUpright (table $B6C5/$B6D4)
SubOrientation = $058C      ; 0 upright, 1 lying across: set by CheckCursorPick/CheckTurnSub (also EVTAction), read by CheckSubOnBoard, DrawPlacedSub, RecordPlacementSub0-3 (orientation code 2 or 3), GetSubBoardCell, CheckSubCells
SubLoop = $058D             ; index of the submarine or cell being worked on: CheckSubOnBoard, DrawPlacedSub(AtColumn), GetSubBoardCell, CheckSubCellOverlap, MarkPlacedSubsOnBoard (board cell), HitPlayerSub0-3 (submarine 0-3), FindPlacedSubUnderCursor, PlaceComSubsRandomly, RecordComSubPlacement
PlaceX = $058E              ; CheckPlaceSub: cursor X when A is pressed; CheckSubOnBoard, DrawPlacedSubAtColumn, GetSubBoardCell
PlaceY = $058F              ; CheckPlaceSub: cursor Y when A is pressed; CheckSubOnBoard, DrawPlacedSub, GetSubBoardCell
PlaceCheck = $0590          ; CheckSubOnBoard 1 = inside the board, CheckSubOverlaps 2 = no overlap; CheckPlaceSub tests 1/2 and clears it
WorkX = $0591               ; X-axis temporary: tile column / cell X (DrawPlacedSubAtColumn, GetSubBoardCell, CheckSubCellOverlap, DrawBoardMarkAtObject, CheckCursorOnSub, EraseSubTiles, HitComSub3, MarkRandomComCells, DrawSunkPlayerSub)
WorkY = $0592               ; Y-axis temporary: tile row / cell Y, used with WorkX by the same routines
PlaceRowAddOffset = $0593   ; DrawPlacedSub sets $80 when the row matches, DrawPlacedSubAtColumn adds it to the PPU address and clears it
PlaceRowSearch = $0594      ; DrawPlacedSub: row loop 0-4 over the tables at $A5CF-$A5D9
BoardColumn = $0597         ; board column of the cursor (DrawPlacedSubAtColumn, GetSubBoardCell = PlaceX - WorkX); RecordPlacementSub0-3 store it in SubColumn+1+n
SubRow = $0598              ; board row: entry 0 the submarine under test (CheckSubCells/MarkPlacedSubsOnBoard copy it from entry Y), entries 1-4 submarines 0-3 (RecordPlacementSub0-3 from BoardRow, read $0598,Y); StateMajor2 clears (5 bytes, to $059C)
SubColumn = $059D           ; board column, same layout as SubRow (RecordPlacementSub0-3 from BoardColumn) (5 bytes, to $05A1)
SubPlaceState = $05A2       ; per submarine 0-3: 0 not placed, 2 lying across, 3 upright (RecordPlacementSub0-3); CheckAllSubsPlaced, CheckSubOverlaps, FindPlacedSubUnderCursor, DrawSunkPlayerSub test it; PickUpPlacedSub clears (4 bytes, to $05A5)
BoardRow = $05A6            ; board row of the cursor (DrawPlacedSub, GetSubBoardCell = PlaceY - WorkY); RecordPlacementSub0-3 store it in SubRow+1+n
CellIndex = $05A7           ; board cell 0-48 picked at random (TakeComShot RandomSeed & $3F, PlaceComSubsRandomly/MarkRandomComCells & $2F, retried while >= $31); indexes PlayerBoard/ComBoard and the cell position tables
CellScreenX = $05A8         ; X of a board cell from $B82E/$B8F2 (TakeComShot, PlaceComSubsRandomly, MarkRandomComCells) or a size offset (CheckSubCellRange); SpawnType7AboveCell, RecordComSub0-3, MarkHitOnPlayerSubCell
CellScreenY = $05A9         ; Y of a board cell from $B82D/$B8F1, read with CellScreenX
TurnSign = $05AA            ; DrawTurnSigns: 1 before the computer shoots, 0 when the player's turn comes back ($A28F/$A29E); also the submarine index for CheckSubCells/CheckSubCellRange (CheckSubOverlap copies it from ($00),Y)
SubInBoard = $05AB          ; per submarine 0-3: 1 once placed (RecordPlacementSub0-3), PickListSub0-3 skip it; PickUpPlacedSub and StateMajor2 clear (4 bytes, to $05AE)
SubIndex = $05AF            ; submarine loop index 0-3 (CheckSubOverlaps, MarkPlacedSubsOnBoard, FindPlacedSubUnderCursor, CheckCursorOnSub, EraseSubFromBoard/EraseSubTiles, PlaceComSubsRandomly); board cell index in RecordHitOnComSub
BattlePhase = $05B0         ; 1 once all four submarines are placed (CheckAllSubsPlaced); the cursor handler and DrawSelectedListEntry test it; StateMajor2 0
ShotResult = $05B1          ; action of the falling shot at its target: 1 hit on the computer, 2 miss, 3 cell already shot, 4 hit on the player (FirePlayerShot, TakeComShot, LaunchShotFromObject); SetShotActionFromResult copies it to EVTAction
ComSubOrientation = $05B2   ; per computer submarine: 1 upright, 2 across (RecordComSub0-3); HitComSub3 path tests 1 for DrawSunkSubUpright (4 bytes, to $05B5)
ComSubY = $05B6             ; per computer submarine: screen Y of its first cell (RecordComSub0-3 from CellScreenY); read when it is sunk (4 bytes, to $05B9)
ComSubX = $05BA             ; per computer submarine: screen X of its first cell (from CellScreenX) (4 bytes, to $05BD)
ComSubCellMark = $05BE      ; value 1-4 written into ComBoard cells by PlaceComSubsRandomly/TryPlaceComSubUpright (table $B6D8)
ComSubHits = $05BF          ; hits on computer submarines 0-3 (HitComSub0-3 + 1; sunk at 4/3/3/2); SetShotActionFromResult compares them (4 bytes, to $05C2)
ComTurnNext = $05C3         ; 1 after the player's miss or a repeated cell (FirePlayerShot, LaunchShotFromObject), 0 after the computer's miss (TakeComShot); SetShotActionFromResult tests it to pass the turn
ComMissOnes = $05C5         ; IncrementComMissCount: ones digit, at 10 back to 0 and ComMissTens + 1
ComMissTens = $05C6         ; IncrementComMissCount: tens digit
ComMissStreak = $05C7       ; TakeComShot: empty cells hit in a row; at LevelMissLimit the shot is retried; 0 on a hit
ComHitTotal = $05C8         ; SetShotActionFromResult: hits on the player's submarines; at 12 the computer has won (SpawnType8Object)
PlayerSubHits = $05C9       ; hits on the player's submarines 0-3 (HitPlayerSub0-3; sunk at 4/3/3/2 -> DrawSunkPlayerSub) (4 bytes, to $05CC)
LevelNumber = $05CD         ; StartNextLevel + 1 and dispatches on it; DrawLevelNumber; StateMajor1 0, StateMajor4 compares with 5
LevelBlockedCells = $05CE   ; level setting (7/5/3/0/0): MarkRandomComCells marks this many random free cells of ComBoard
LevelMissLimit = $05CF      ; level setting (4/3/3/3/3): TakeComShot retries the shot when ComMissStreak reaches it
Unused05D2 = $05D2          ; StateMajor2 $F0, with the ComSubX group; never read
ComBoard = $05D4            ; computer's board, 50 cells (StateMajor2 clears 0-$31, using the first cell as its counter): 0 empty, 1-4 submarine, 5 shot or blocked (PlaceComSubsRandomly, FirePlayerShot, HitComSub0-3, MarkRandomComCells) (50 bytes, to $0605)
PlayerBoard = $0608         ; player's board, 50 cells (cleared with ComBoard): 1-4 submarine (MarkPlacedSubsOnBoard), 5 shot (TakeComShot, MarkHitOnPlayerSubCell); RecordHitOnPlayerSub dispatches on it (50 bytes, to $0639)
ObjAnimSet = $0820          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (16 bytes, to $082F)
ObjYFrac = $0830            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (16 bytes, to $083F)
ObjYHi = $0850              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (16 bytes, to $085F)
ObjXFrac = $0860            ; n=6: X position fraction, MoveObjectX (16 bytes, to $086F)
ObjXHi = $0880              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (16 bytes, to $088F)
ObjFrame = $08B0            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (16 bytes, to $08BF)
ObjFlags = $08C0            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (16 bytes, to $08CF)
ObjAnimTick = $08D0         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (16 bytes, to $08DF)
ObjAnimTicks = $08E0        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (16 bytes, to $08EF)
ObjAnimFrame = $08F0        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (16 bytes, to $08FF)
ObjAnimFrames = $0900       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (16 bytes, to $090F)
ObjSpeedYFrac = $0910       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (16 bytes, to $091F)
ObjSpeedYLo = $0920         ; n=18: Y speed, whole pixels (16 bytes, to $092F)
ObjSpeedYHi = $0930         ; n=19: Y speed, sign byte ($FF when negative) (16 bytes, to $093F)
ObjSpeedXFrac = $0940       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (16 bytes, to $094F)
ObjSpeedXLo = $0950         ; n=21: X speed, whole pixels (16 bytes, to $095F)
ObjSpeedXHi = $0960         ; n=22: X speed, sign byte (16 bytes, to $096F)
ObjHealth = $09B0           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (16 bytes, to $09BF)
ObjDamage = $09C0           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (16 bytes, to $09CF)
ObjHitClass = $09D0         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (16 bytes, to $09DF)
ObjHitBy = $09E0            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (16 bytes, to $09EF)
ObjAnimListLo = $0A00       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (16 bytes, to $0A0F)
ObjAnimListHi = $0A10       ; n=33: high byte of the same (16 bytes, to $0A1F)
ObjHandlerLo = $0A20        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (16 bytes, to $0A2F)
ObjHandlerHi = $0A30        ; n=35: high byte of the same (16 bytes, to $0A3F)
ObjDataPtrLo = $0A40        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by never-run library code next to the hit tests ($F0C8 in Free Throws: byte at offset from the hitbox sizes -> $0E) (16 bytes, to $0A4F)
ObjDataPtrHi = $0A50        ; n=37: high byte of the same (16 bytes, to $0A5F)
ObjHitTop = $0A60           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (16 bytes, to $0A6F)
ObjHitLeft = $0A70          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (16 bytes, to $0A7F)
ObjHitBottom = $0A80        ; n=40: hitbox extent below the position (16 bytes, to $0A8F)
ObjHitRight = $0A90         ; n=41: hitbox extent right of the position (16 bytes, to $0A9F)
ObjFrameBank = $0AB0        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (16 bytes, to $0ABF)
ObjSpriteAttr = $0AC0       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (16 bytes, to $0ACF)
ObjInitByte15 = $0AD0       ; n=45: InitObject record byte 15, stored only (16 bytes, to $0ADF)
ObjStepYLo = $0AF0          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (16 bytes, to $0AFF)
ObjStepYHi = $0B00          ; n=48: high byte of the same (16 bytes, to $0B0F)
ObjStepXLo = $0B20          ; n=50: this frame's X step, MoveObjectX (16 bytes, to $0B2F)
ObjStepXHi = $0B30          ; n=51: high byte of the same (16 bytes, to $0B3F)
ObjAccelYFrac = $0B40       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (16 bytes, to $0B4F)
ObjAccelYLo = $0B50         ; n=53 (16 bytes, to $0B5F)
ObjAccelYHi = $0B60         ; n=54 (16 bytes, to $0B6F)
ObjAccelXFrac = $0B70       ; n=55: X acceleration, MoveObjectX (16 bytes, to $0B7F)
ObjAccelXLo = $0B80         ; n=56 (16 bytes, to $0B8F)
ObjAccelXHi = $0B90         ; n=57 (16 bytes, to $0B9F)
ObjHitTop2 = $0BA0          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (16 bytes, to $0BAF)
ObjHitLeft2 = $0BB0         ; n=59 (16 bytes, to $0BBF)
ObjHitBottom2 = $0BC0       ; n=60 (16 bytes, to $0BCF)
ObjHitRight2 = $0BD0        ; n=61 (16 bytes, to $0BDF)
ObjClearMark = $0BE0        ; n=62: set to $FF by ClearObject (16 bytes, to $0BEF)
SpawnType = $0C02           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0C03         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0C04        ; byte 2 -> ObjAnimSet
SpawnAngle = $0C05          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0C06              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0C07            ; byte 5 -> ObjYHi
SpawnX = $0C08              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0C09            ; byte 7 -> ObjXHi
SpawnHitClass = $0C0A       ; byte 8 -> ObjHitClass
SpawnFlags = $0C0B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $0C0C         ; byte 10 -> ObjHealth
SpawnDamage = $0C0D         ; byte 11 -> ObjDamage
SpawnProBank = $0C0E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $0C0F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0C10     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0C11         ; byte 15 -> ObjInitByte15
SndNoteTimer = $0C13        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0C18)
SndChanSound = $0C19        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0C1E)
SndChanTempo = $0C1F        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0C24)
SndChanFlags = $0C25        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0C2A)
SndLoopCount = $0C2B        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0C30)
SndStreamLo = $0C37         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $0C3C)
SndStreamHi = $0C3D         ; per channel: stream position high byte (6 bytes, to $0C42)
SndLoopStartLo = $0C43      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0C48)
SndLoopStartHi = $0C49      ; per channel: $FB loop point high byte (6 bytes, to $0C4E)
SndReturnLo = $0C5B         ; per channel: return address low byte of a $FD call (6 bytes, to $0C60)
SndReturnHi = $0C61         ; per channel: return address high byte of a $FD call (6 bytes, to $0C66)
SndPeriodHiLast = $0C67     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0C69)
SndCurChannel = $0C6A       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0C6D       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0C6E)
SndCurRegOffset = $0C6F     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $0C70         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0C73        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0C75)
SndTriangleTick = $0C76     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0C79         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0C7A)
SndMuteFlag = $0C7B         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0C7C     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $0C7F      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $0C81)
SndFrameDivCount = $0C82    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0C84         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0C89)
SndSweepCh4 = $0C8C         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0C96    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0C98     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0C9A)
SndTriLinear = $0C9B        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $0C9C       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $0C9D           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $0C9F)
SndTranspose = $0CA0        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0CA2)
SndNotePeriodLo = $0CA3     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0CA5)
SndNotePeriodHi = $0CA6     ; per channel: note period high byte (3 bytes, to $0CA8)
SndVolEnvelope = $0CA9      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0CAA)
SndVolEnvDelay = $0CAB      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0CAC)
SndVolEnvStep = $0CAD       ; squares: position in the volume envelope (2 bytes, to $0CAE)
SndVolEnvLoopCount = $0CAF  ; squares: repeats done of an envelope $FE loop (2 bytes, to $0CB0)
SndVolEnvLoopStep = $0CB1   ; squares: envelope loop start ($FD mark) (2 bytes, to $0CB2)
SndReleaseTime = $0CB3      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0CB4)
SndReleaseFraction = $0CB5  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0CB6)
SndFadeRate = $0CB7         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0CB8)
SndFadeTimer = $0CB9        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0CBA)
SndPeriodLoLast = $0CBB     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0CBC)
SndPitchEnvDelaySet = $0CBD ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CBE)
SndPitchEnvDelay = $0CBF    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $0CC0)
SndPitchEnvScale = $0CC1    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC2)
SndPitchEnvelope = $0CC3    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC4)
SndPitchEnvStep = $0CC5     ; squares: position in the pitch envelope (2 bytes, to $0CC6)
SndPitchEnvLoopStep = $0CC7 ; squares: pitch envelope loop start (2 bytes, to $0CC8)
SndPitchEnvLoopCount = $0CC9; squares: repeats done of a pitch envelope loop (2 bytes, to $0CCA)
SndAltDuty = $0CCB          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0CCC)
SndEchoMode = $0CCD         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0CCE)
SndPeriodHistIndex = $0CCF  ; squares: next slot (0-3) of the period history ring (2 bytes, to $0CD0)
SndVolumeDrop = $0CD1       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $0CD2)
SndPeriodHistLo = $0CD3     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $0CDA)
SndPeriodHistHi = $0CDB     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $0CDE)
SndRequest = $0CDF          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
