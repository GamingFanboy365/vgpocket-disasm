; RAM names of Lawn Gems, from data/ram/g47_lawn_gems.txt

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
MapNumber = $5C             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records
CamScreenRow = $5E          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow
CamScreenCol = $5F          ; camera: screen column (compared with MapWidth)
MapScreenRow = $60          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*)
MapScreenCol = $61          ; map position: screen column
CamMetaRow = $62            ; camera: metatile row inside the screen
CamMetaCol = $63            ; camera: metatile column inside the screen
MapMetaRow = $64            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it)
MapMetaCol = $65            ; map position: metatile column (BuildMapRow steps it)
CamTileRow = $66            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0)
CamTileCol = $67            ; camera: nametable tile column
MapTileRow = $68            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0)
MapTileCol = $69            ; map position: tile column
MapHeight = $6E             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom)
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it)
MapBottomLimit = $70        ; LoadMap header bytes 2-3: CheckMapBottomEdge subtracts it (2 bytes, to $0071)
MapScreenTable = $72        ; LoadMap header: pointer to the screen table (GetMapMetatile) (2 bytes, to $0073)
MapMetatileTable = $74      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it (2 bytes, to $0075)
MapPalettePtr = $76         ; LoadMap header: palette data copied to PaletteBuffer by LoadMap (2 bytes, to $0077)
MapHeaderWord78 = $78       ; LoadMap header word, stored only in the decoded code (never-run library code reads ($78),Y) (2 bytes, to $0079)
MapScreenInfoTable = $7A    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($7A),Y (scroll bits for UpdateScreenScrollFlags) (2 bytes, to $007B)
MapHeaderWord7C = $7C       ; LoadMap header word, stored only in the decoded code (never-run library code adds it as a base) (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them
MapBank = $81               ; LoadMap header byte: bank of the map data, mapped at $8000 by UpdateMapScroll/SpawnMapObjects
MapGfxBits = $82            ; LoadMap: ORed into Reg2010_Shadow
MapChrBank0 = $83           ; LoadMap: plus LaunchChrBase, to ChrBank0000
MapChrBank1 = $84           ; LoadMap: plus LaunchChrBase, to ChrBank0800
MapChrHiBits = $85          ; LoadMap: ORed into Reg2018_Shadow
MapHeaderByte = $86         ; LoadMap header byte after MapChrHiBits, stored only
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip ($0100), read by NmiVramBurst (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) (2 bytes, to $008F)
MapRightLimit = $90         ; LoadMap header bytes 4-5: CheckMapRightEdge subtracts it (2 bytes, to $0091)
SndStreamPtr = $92          ; sound driver: pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($92),Y by ParseCommandsFormat0/1 (2 bytes, to $0093)
SndPtr = $94                ; sound driver: scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($0094) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) (2 bytes, to $0095)
SndScratch = $96            ; sound driver: StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory (2 bytes, to $0097)
SndTrackPtr = $98           ; sound driver: StartSoundTracks: start of the track's stream, first byte tested for format (2 bytes, to $0099)
SndHeaderPtr = $9A          ; sound driver: StartSoundTracks: sound header from the pointer table, ($9A),Y (2 bytes, to $009B)
SndTrackCount = $9C         ; sound driver: StartSoundTracks: header byte 0 (tracks - 1), counted down per track
SndPeriod = $9E             ; sound driver: period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) (2 bytes, to $009F)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by NmiVramBurst through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here (UploadMapColumn) (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 (256 bytes, to $04FF)
PlayerYSaved = $0570        ; FindPlayerTargetCell: player Y when the step starts; the player step-end handler ($A0A7) respawns the player 16 px lower from it
BlockBelowRemoved = $0571   ; set 1 by the handlers that remove a released block ($A69A when SecondBlockFound is set, $D8D3); the type-15 object (the block two cells above, $DBA7) then tests cell TwoAboveMowCell + 14 and sets Type15RowBehind; StateMajor2 0
MowerCell = $0572           ; cell of the first mower object (type 5): SetUpLevelCells0-4 start cell ($60/$61/$62/$53/$70); its handler ($D188...) moves it a row (14) up/down; LookupCellXY0572, MowAroundCell0572
MowerStepTimer = $0573      ; first mower: INC per frame, a cell every $11 frames; StepCell0572 moves the cell only below 8; StateMajor2 0
PushDropCellB = $0574       ; PlacePushedBlock (second slot): cell below the pushed block; read by slot B's own fall handler ($AAD1, reached from action record $A8AA via $A8B6)
PushSlotToggle = $0575      ; PlacePushedBlock alternates the two drop slots (1 / 0); StateMajor2 1
PushFallTimerB = $0576      ; PlacePushedBlock (second slot) 0; stepped by slot B's fall handler ($A8B6 INC, then $AAD1)
FallingBlockListIndex = $0577; PlacePushedBlock: type-4 list index of the falling pushed block ($05C6); SettleOrDropFallingBlock stores its final X/Y there
PushListIndexB = $0578      ; PlacePushedBlock (second slot): $05C6; read by slot B's fall handler ($AAD1)
CellLoopIndex = $0579       ; loop index: StateMajor2 cell clear (0-$8C), the Draw/MarkCellsType* position loops (StoreCellType INC), DrawCellsType5 start
PlayerStepDir = $057A       ; player step in progress: 1 left, 2 right, 3 up, 4 down (StepPlayer*), 0 none (step end, StateMajor2); the player handler ($A041) and the pushed-block handler ($A836) branch on it
CellIndex = $057B           ; cell index found by MarkCellAtPosition (INC from $FF over the coordinate tables), used by StoreCellType; also the end position for DrawCellsType5 (SetUpLevelCells $06/$0A)
CellPosX = $057C            ; X of the cell position being marked or drawn (MarkCellsType*, DrawCellsType*); QueueCellBlockAndWait, CheckCellAtPosition compare it
CellPosY = $057D            ; Y of the same
TargetX = $057E             ; FindPlayerTargetCell: player X minus the direction offset ($A4AD); compared with the coordinate tables and the type-4 list; DrawMowedCellAtPlayer
TargetY = $057F             ; FindPlayerTargetCell: player Y minus the direction offset ($A4AC)
StepBlocked = $0580         ; 1 when the target cell is a wall (type 1/3, $A3CC) or a block that cannot be pushed ($A440); 0 from AllowStepNoMowDraw / MowTargetCell; HeldLeft/Right/Up/Down do not step while 1
StepFrameCount = $0582      ; StepPlayer*: INC per frame, the step ends after 16; FindPlayerTargetCell only at 0; released objects compare it (4 / 9)
CellScanIndex = $0583       ; CheckCellAtPosition: cell index (INC from $FF); past $7E also the index into the second coordinate table (FindPlayerTargetCell, MarkCellAtPosition)
MarkCellType = $0584        ; type stored by StoreCellType (MarkCellsType1-8 set 1-8)
PlayerFacing = $0585        ; HeldLeft 0, HeldRight 1, HeldUp 2, HeldDown 3; index into the direction offsets $A4AC (FindPlayerTargetCell, SpawnType2AheadOfObject)
NoMowDraw = $0586           ; AllowStepNoMowDraw / $A440 1: the step end draws no mowed block; MowTargetCell 0; StepPlayer* test it
CellAnimPhase = $0587       ; StateMajor3 flips it to pick block $0984 or $0988 for the animated cells (DrawCellsType5/6, FlipType7Cells)
CellAnimTimer = $0588       ; StateMajor3: INC per frame, at $10/$20/$30/$40 another cell group is redrawn, reset at $40
CellCovered = $0589         ; CheckCellCovered: 1 when the cell's type is 0, 2, 4 or 8 (DrawCellsType5 then skips it), else 0
CellScanIndex2 = $058A      ; CheckCellAtPosition: CellScanIndex - $7E for the second coordinate table
TargetCell = $058B          ; FindPlayerTargetCell: cell index of TargetX/Y; CheckPlayerTargetCell, ScoreAndMowTarget, MowTargetCell (set type 2), FindType4AbovePlayer, SpawnExitWhenGemsDone avoid it
BlockListIndex = $058C      ; FindType4AbovePlayer: index into the type-4 list (INC from $FF up to BlockCount); ReleaseType4AsType1/13Object copy it
BlockPixelY = $058D         ; QueueBlockAtPixel: pixel Y of the 2x2 block to draw (Release*, DrawPushedBlockMove, DrawType4BlockAtObject)
BlockPixelX = $058E         ; QueueBlockAtPixel: pixel X
BlockAboveFound = $058F     ; FindType4AbovePlayer 1 when a type-4 block sits above the target; CheckPlayerTargetCell / $A426 then release it and clear it
Type1FallCell = $0590       ; ReleaseType4AsType1Object: cell of the released type-1 object; SettleOrDropType1Object moves it down a row (14) or makes it type 4
ReleaseX = $05AB            ; FindType4AbovePlayer: TargetX of the block to release; ReleaseType4AsType1/13Object spawn there
ReleaseY = $05AC            ; FindType4AbovePlayer: TargetY
ScratchCell = $05AD         ; scratch cell index / Y: FindType4AbovePlayer (list Y + 16), MowCell* (neighbour cell), CheckSecondType4Above, LookupCellXY0572 (index - $7E), SpawnExitWhenGemsDone (random cell)
FallStepTimer = $05AE       ; falling pushed block ($A88C): INC per frame, a cell every 9; PlacePushedBlock / SettleOrDropFallingBlock 0
PushDirection = $05AF       ; SetPushedBlockSpeedLeft 0 / Right 1; never read
Type15FallTimer = $05B0     ; released type-15 object ($DBA7): INC per frame, next cell at 9; also borrowed there as the index of the cell to test; StateMajor2 0
BlockListIndex2 = $05B1     ; FindType4TwoAbovePlayer: type-4 list index of the block two cells above; ReleaseType4AsType15Object uses it
PushStepTimer = $05B2       ; pushed-block handler ($A836): INC per frame, the push ends at 9 ($A822 0)
PushDir = $05B3             ; HeldLeft 1, HeldRight 2, HeldUp/Down 0: a block can only be pushed sideways ($A3E4); CheckPushDestination uses it; $A822 0
Type1FallTimer = $05B4      ; released type-1 object ($A63A): INC per frame, SettleOrDropType1Object at 9
Type1BelowCell = $05B5      ; SettleOrDropType1Object: Type1FallCell + 14
Type1OldCell = $05B6        ; ReleaseType4AsType1Object: cell the block left (made type 2 when it settles)
BlockAboveCell = $05B7      ; FindType4AbovePlayer: TargetCell (cell of the block above, after - 14); CheckSecondType4Above, ReleaseType4AsType1/13Object
Type1ListIndex = $05B8      ; ReleaseType4AsType1Object: type-4 list entry of the released block; SettleOrDropType1Object writes its new X/Y there
Type13FallTimer = $05B9     ; released type-$0D object ($D8A6): as Type1FallTimer
ReleaseAsType13 = $05BA     ; FindType4AbovePlayer toggles it: 0 releases the next block as object type 1, 1 as type $0D
Type13BelowCell = $05BB     ; SettleOrDropType13Object: as Type1BelowCell
Type13OldCell = $05BC       ; ReleaseType4AsType13Object: as Type1OldCell
Type13FallCell = $05BD      ; ReleaseType4AsType13Object: as Type1FallCell
Type13ListIndex = $05BE     ; ReleaseType4AsType13Object: as Type1ListIndex
PushCell = $05BF            ; CheckPushDestination: cell beside the target in the push direction; FindCellAtXY05C4 result; PlacePushedBlock / FinishBlockPush ($FF start)
PushCellScan = $05C0        ; FindCellAtXY05C4: PushCell - $7E for the second coordinate table; DrawPushedBlockMove
SecondBlockAbove = $05C1    ; FindType4TwoAbovePlayer 1; ReleaseType4AsType1/13Object then also ReleaseType4AsType15Object and clear it
SpawnedBlockX = $05C2       ; SpawnType2AheadOfObject / ReleaseType4AboveLeft/Right: X of the new object; FindType4AtPosition compares the list with it
SpawnedBlockY = $05C3       ; the same for Y
PushedBlockX = $05C4        ; FinishBlockPush: X of the pushed block; FindCellAtXY05C4 looks it up
PushedBlockY = $05C5        ; FinishBlockPush: Y of the pushed block
FindResult = $05C6          ; FindType4AtPosition: type-4 list index found (BlockCount when none); CheckCellMowed / CheckPushDestination: 1 mowed, 0 not
TwoAboveCell = $05C7        ; CheckSecondType4Above: BlockAboveCell - 28
PlayerHitCount = $05C8      ; SetPlayerHitPartnerAction1/3 INC; 2 = player lost (CheckPlayerBButton, SetPlayerHitPartnerAction2, $AB62 two blocks above); CheckPlayerTargetCell and the step-end handler test 2; StateMajor2 0
FallListIndexCopy = $05C9   ; released-object handlers copy Type1ListIndex / Type13ListIndex here each frame; StateMajor2 0; never read
PlayerXSaved = $05CA        ; FindPlayerTargetCell: player X when the step starts; the step-end handler respawns the player there
MowerCellX = $05CB          ; LookupCellXY0572 / LookupCellXY061B: X of the mower's cell; MowCell* and ReleaseType4AboveLeft/Right spawn around it
MowerCellY = $05CC          ; Y of the same
MowBlockX = $05CD           ; MowCell*: pixel X of the cell mowed (DrawMowedCellAt)
MowBlockY = $05CE           ; MowCell*: pixel Y (DrawMowedCellAt)
MowerDirection = $05CF      ; first mower: 0 up, 1 down (its handlers); StepCell0572
ClockFrameCounter = $05D0   ; CountDownClock: INC, a second every $2C frames; StateMajor2 $3B
ClockDigits = $05D1         ; time left: seconds ones, seconds tens, minutes (StartLevel0-4 set them; CountDownClock/Tens/Minutes DEC and draw); DecrementCounter05D1 takes a second per hit (3 bytes, to $05D3)
GemsLeftDigits = $05D4      ; gems left ones, tens (StartLevel*; DecrementGemsLeft/Tens, $0A = blank/0); SpawnExitWhenGemsDone waits for both $0A (2 bytes, to $05D5)
GemsTakenDigits = $05D6     ; gems taken ones, tens (StateMajor2 $FF, IncrementGemsTaken/Tens) (2 bytes, to $05D7)
ScoreDigits = $05D8         ; score digits ones to thousands (ScoreTargetCell adds to the ones; DrawCounterDigit05D8-05DB carry and draw); StateMajor1 0 (4 bytes, to $05DB)
LevelEndState = $05DC       ; 0 playing, 1 exit spawned (SpawnExitWhenGemsDone), 2 time up or player lost (CountDownClock, FinishPlayerGameOver, CheckPlayerHitByClass5); StateMajor3 and the player handler test it
SecondsPlayed = $05DD       ; CountDownClock INC up to $1E; CheckPlayerBButton allows B only from $1E
MowedBlockCol = $05DE       ; DrawMowedCellAtPlayer: (TargetX - 8) / 4, added to the row part into the screen offset
MowedBlockRow = $05DF       ; DrawMowedCellAtPlayer: row part of the screen offset from TargetY - 8
Type11SpawnCount = $05E0    ; StateMajor1 0; the type 11 end handler ($CB48) INC and spawns the next type 11 at X $78/$B8/$F0
Type1Released = $05E1       ; ReleaseType4AsType1Object 1; the type 1 handler ($A611) clears it once the player's step has gone far enough
Type13Released = $05E2      ; ReleaseType4AsType13Object 1; cleared the same way ($D87D)
Type15Released = $05E3      ; ReleaseType4AsType15Object 1; the type-15 handler ($DBA7) waits while it is 1 until the player's step is far enough on (StepFrameCount), then 0
PlayerHitFlag = $05E4       ; SetPlayerHitPartnerAction1/3 1, the step-end handler / StateMajor2 0; never read
Level = $05E5               ; StateMajor1 $FF, StateMajor4 INC; AND 7 picks SetUpLevelCells*/StartLevel*; the level tables of Draw/MarkCellsType* and DrawLevelNumber index by it; DEC when a life is lost (the level is replayed)
ExitDelay = $05E6           ; SpawnExitWhenGemsDone: INC, the exit appears after 60 frames
BlockCount = $05E7          ; number of entries in the type-4 block list (SetUpLevelCells: $0D/$15); the list searches stop at it
BlockListX = $05E8          ; type-4 block list, X per entry (MarkCellsType4 from the level table, updated when a block moves or settles, 0 when released); up to 22 entries before BlockListY (22 bytes, to $05FD)
BlockListY = $05FE          ; type-4 block list, Y per entry (parallel to BlockListX) (22 bytes, to $0613)
CellListCount = $0614       ; SetUpLevelCells: number of positions for the next Draw/MarkCellsType* loop
Type6Count = $0615          ; SetUpLevelCells: number of type 6 cells (DrawCellsType6)
Type7Count = $0616          ; SetUpLevelCells: number of type 7 cells (DrawCellsType7)
Type5FirstEnd = $0617       ; SetUpLevelCells: end of the first type 5 group (DrawType5CellsFirstGroup)
Type5End = $0618            ; SetUpLevelCells: end of the second type 5 group (DrawType5CellsSecondGroup)
Mower2StepTimer = $0619     ; second mower: as MowerStepTimer (StepCell061B)
Mower2Direction = $061A     ; second mower: 0 up, 1 down
Mower2Cell = $061B          ; second mower's cell: SetUpLevelCells2-4 ($5D/$73/$6C); StepCell061B, LookupCellXY061B, MowAroundCell061B
MowCenterCell = $061C       ; MowAroundCell0572/061B: the mower's cell; MowCellBelow/Left/Right/Above mow around it
LivesLeft = $061E           ; StateMajor1 2; the player death handler ($CBB7) DEC (game over at 0); DrawStatusIcon06AC, StateMajor3
ReleaseAboveCell = $061F    ; ReleaseType4AboveLeft/Right: cell above the mown cell; SettleOrDropReleasedAbove moves it on by rows of 14 as the block falls
ReleaseAboveIndex = $0620   ; ReleaseType4AboveLeft/Right: FindType4AtPosition result; SettleOrDropReleasedAbove writes the block's new X/Y to that list entry
ReleaseAboveTimer = $0621   ; block released by ReleaseType4AboveLeft/Right (object type 1, action 4, $DA03): INC per frame, SettleOrDropReleasedAbove at 9; StateMajor2 0
TwoAboveMowCell = $0622     ; CheckSecondType4Above: the cell made type 2
FallingBlockCell = $0623    ; PlacePushedBlock: cell below the pushed block; SettleOrDropFallingBlock moves it down a row or makes it type 4
Type15RowBehind = $0624     ; type-15 object ($DBA7): 1 after BlockBelowRemoved was seen: it tests cell TwoAboveMowCell + 14 instead of + 28; 0 when it settles; StateMajor2 0
SecondBlockFound = $0625    ; FindType4TwoAbovePlayer 1; the released-block handler ($A69A) clears it (and sets $0571)
PlayerStepEnded = $0626     ; step-end handler ($A0A7) 1, CheckSecondType4Above / StateMajor2 0; the type-15 object ($DBA7) falls on without a test when it is 1, and clears it
CellTypes = $066D           ; type per grid cell, 14 per row (StateMajor2 clears $8D bytes): 0 lawn, 1/3 walls, 2 mowed, 4 block, 5-8 gems and items (StoreCellType, MowTargetCell, MowCell*); read by CheckPlayerTargetCell and the block code (141 bytes, to $06F9)
ObjType = $0800             ; object type per slot (EVTType is slot 0), $FF = free slot (SpawnObject); n=0 of the 16-slot object table (16 bytes, to $080F)
ObjAction = $0810           ; n=1: EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (16 bytes, to $081F)
ObjAnimSet = $0820          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (16 bytes, to $082F)
ObjYFrac = $0830            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (16 bytes, to $083F)
ObjYLo = $0840              ; n=4: EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (16 bytes, to $084F)
ObjYHi = $0850              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (16 bytes, to $085F)
ObjXFrac = $0860            ; n=6: X position fraction, MoveObjectX (16 bytes, to $086F)
ObjXLo = $0870              ; n=7: EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (16 bytes, to $087F)
ObjXHi = $0880              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (16 bytes, to $088F)
ObjDispY = $0890            ; n=9: EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (16 bytes, to $089F)
ObjDispX = $08A0            ; n=10: EVTDispX: screen X = position minus camera (DrawObjects) (16 bytes, to $08AF)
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
ObjConvert = $0970          ; n=23: EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (16 bytes, to $097F)
ObjParent = $0980           ; n=24: EVTParent: slot of the spawning object ($16 in InitObject) (16 bytes, to $098F)
ObjMoveMask = $0990         ; n=25: EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0 (16 bytes, to $099F)
ObjAngle = $09A0            ; n=26: EVTAngle: InitObject byte 3 (16 bytes, to $09AF)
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
ObjProBank = $0AA0          ; n=42: EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (16 bytes, to $0AAF)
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
SndMuteRequest = $0C12      ; sound driver: compared with SndMuteFlag only in never-run code (JSR ApplySoundMute when they differ); no write besides the RAM clear
SndNoteTimer = $0C13        ; sound driver: per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0C18)
SndChanSound = $0C19        ; sound driver: per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $A0 clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0C1E)
SndChanTempo = $0C1F        ; sound driver: per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0C24)
SndChanFlags = $0C25        ; sound driver: per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $9F call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0C2A)
SndLoopCount = $0C2B        ; sound driver: per channel: repeats done for $A0 n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0C30)
SndStreamLo = $0C37         ; sound driver: per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $92 by UpdateSoundChannel) (6 bytes, to $0C3C)
SndStreamHi = $0C3D         ; sound driver: per channel: stream position high byte (6 bytes, to $0C42)
SndLoopStartLo = $0C43      ; sound driver: per channel: $9D loop point low byte, restored by $A0 n (6 bytes, to $0C48)
SndLoopStartHi = $0C49      ; sound driver: per channel: $9D loop point high byte (6 bytes, to $0C4E)
SndReturnLo = $0C5B         ; sound driver: per channel: return address low byte of a $9F call (6 bytes, to $0C60)
SndReturnHi = $0C61         ; sound driver: per channel: return address high byte of a $9F call (6 bytes, to $0C66)
SndPeriodHiLast = $0C67     ; sound driver: per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $9A from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0C6B/$0C6C) (3 bytes, to $0C69)
SndCurChannel = $0C6A       ; sound driver: channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0C6D       ; sound driver: squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0C6E)
SndCurRegOffset = $0C6F     ; sound driver: APU register offset of the channel being updated (UpdateSoundChannels from the; read by the stop handler
SndCurSound = $0C70         ; sound driver: sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0C73        ; sound driver: per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and $821D (3 bytes, to $0C75)
SndTriangleTick = $0C76     ; sound driver: cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0C79         ; sound driver: squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0C7A)
SndMuteFlag = $0C7B         ; sound driver: nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0C7C     ; sound driver: cleared by StopAllSound; compared with SndFrameDivCount only in never-run code
SndVolumeLimit = $0C7F      ; sound driver: per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $9C command, $D command (= SndNoteLevel) (3 bytes, to $0C81)
SndFrameDivCount = $0C82    ; sound driver: counted up to SndFrameDivider in never-run code
SndChanMode = $0C84         ; sound driver: per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0C89)
SndSweepCh4 = $0C8C         ; sound driver: sweep byte of channel 4 kept (format-1 data); written only
SndDrumKitOffset = $0C96    ; sound driver: $E command: 3, $0F or $1B; added to the drum number for DMC kit notes
SndPeriodOffset = $0C98     ; sound driver: per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0C9A)
SndTriLinear = $0C9B        ; sound driver: last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames
SndStoppedReg = $0C9C       ; sound driver: register offset stored by the stop handler; written only
SndOctave = $0C9D           ; sound driver: per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 (3 bytes, to $0C9F)
SndTranspose = $0CA0        ; sound driver: per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command (3 bytes, to $0CA2)
SndNotePeriodLo = $0CA3     ; sound driver: per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0CA5)
SndNotePeriodHi = $0CA6     ; sound driver: per channel: note period high byte (3 bytes, to $0CA8)
SndVolEnvelope = $0CA9      ; sound driver: squares: volume envelope number, bit 7 = none; from the $D command (2 bytes, to $0CAA)
SndVolEnvDelay = $0CAB      ; sound driver: squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0CAC)
SndVolEnvStep = $0CAD       ; sound driver: squares: position in the volume envelope (2 bytes, to $0CAE)
SndVolEnvLoopCount = $0CAF  ; sound driver: squares: repeats done of an envelope $A0 loop (2 bytes, to $0CB0)
SndVolEnvLoopStep = $0CB1   ; sound driver: squares: envelope loop start ($9F mark) (2 bytes, to $0CB2)
SndReleaseTime = $0CB3      ; sound driver: squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0CB4)
SndReleaseFraction = $0CB5  ; sound driver: squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0CB6)
SndFadeRate = $0CB7         ; sound driver: squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0CB8)
SndFadeTimer = $0CB9        ; sound driver: squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0CBA)
SndPeriodLoLast = $0CBB     ; sound driver: squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0CBC)
SndPitchEnvDelaySet = $0CBD ; sound driver: squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CBE)
SndPitchEnvDelay = $0CBF    ; sound driver: squares: frames until the next pitch envelope step, $A1 = ended (UpdatePitchEnvelope) (2 bytes, to $0CC0)
SndPitchEnvScale = $0CC1    ; sound driver: squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC2)
SndPitchEnvelope = $0CC3    ; sound driver: squares: pitch envelope number, UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC4)
SndPitchEnvStep = $0CC5     ; sound driver: squares: position in the pitch envelope (2 bytes, to $0CC6)
SndPitchEnvLoopStep = $0CC7 ; sound driver: squares: pitch envelope loop start (2 bytes, to $0CC8)
SndPitchEnvLoopCount = $0CC9; sound driver: squares: repeats done of a pitch envelope loop (2 bytes, to $0CCA)
SndAltDuty = $0CCB          ; sound driver: squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0CCC)
SndEchoMode = $0CCD         ; sound driver: squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0CCE)
SndPeriodHistIndex = $0CCF  ; sound driver: squares: next slot (0-3) of the period history ring (2 bytes, to $0CD0)
SndVolumeDrop = $0CD1       ; sound driver: squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start (2 bytes, to $0CD2)
SndPeriodHistLo = $0CD3     ; sound driver: period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo (8 bytes, to $0CDA)
SndPeriodHistHi = $0CDB     ; sound driver: period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $0CDF-$0CE2) (4 bytes, to $0CDE)
SndRequest = $0CDF          ; sound driver: sound request written by the game: $A1 none, $A0 stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; sound driver: CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; sound driver: CheckPowerSwitch: frames the button is held, up to $A1; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; sound driver: UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; sound driver: compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; sound driver: UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; sound driver: cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
