; RAM names of Chuck Holes, from data/ram/g26_chuck_holes.txt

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
MapScreenTable = $72        ; LoadMap header: pointer to the screen table (GetMapMetatile) (2 bytes, to $0073)
MapMetatileTable = $74      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it (2 bytes, to $0075)
MapHeaderWord78 = $78       ; LoadMap header word, stored only in the decoded code (never-run library code reads ($78),Y) (2 bytes, to $0079)
MapHeaderWord7C = $7C       ; LoadMap header word, stored only in the decoded code (never-run library code adds it as a base) (2 bytes, to $007D)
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
ClockOnes = $056F           ; UpdateClock: ones digit of the clock, DEC (9 after 0); DrawClock; State42 0
ClockFrames = $0570         ; UpdateClock: frame counter up to $60 (6 while LevelDone = 1, counting the bonus) before the clock steps
ProbeRow = $0571            ; grid row of the cell probe: ReadCellsAbove/BelowPlayer step it, ReadNearCell/ReadFarCellResetCursor read it and reset it to PlayerRow; SpawnPlayerObject
ProbeColumn = $0572         ; grid column of the cell probe (ReadCellsLeft/RightOfPlayer step it), reset to PlayerColumn
CellRow = $0573             ; row of the cell ReadGridCell/WriteGridCell and the DrawCell* routines work on; the handlers copy an object's row into it
CellColumn = $0574          ; column of the same cell
GridOffset = $0575          ; ReadGridCell/WriteGridCell: CellRow * 16 + CellColumn as a 16-bit offset into LevelGrid; DrawLevelGridSlowly walks it from $30 to $DE (2 bytes, to $0576)
CellValue = $0577           ; ReadGridCell result (0 wall, 1 open, $11 the level's spot; low nibble 3/4/6 object cells); tested by the handlers and CountOpenCellsBelow*
PlayerStepCount = $0578     ; StartPlayerStep*: 0, ContinuePlayerStep counts it to $0F (one cell); InitLevelFlags $0F (standing)
PlayerStepDir = $0579       ; StartPlayerStep*: 8 up, 4 down, 2 left, 1 right; ContinuePlayerStep, CountOpenCellsBelowType1/5, CheckFallingObjectHit read it; InitLevelFlags 0
PlayerRow = $057A           ; player's grid row (SpawnPlayerObject from table $A679, StartPlayerStepUp/Down); compared by CountOpenCellsBelow*, CheckPlayerAtTargetCell, ChooseTypeCVerticalDirection
PlayerColumn = $057B        ; player's grid column (StartPlayerStepLeft/Right); compared by the same routines
LevelIndex = $057C          ; level 1-$0B: State41 1, AdvanceLevelNumber + 1, State43 compares with $0B; indexes every level table (SpawnObjectType*, LoadLevelGrid, CheckPlayerTouchOpensCell)
TypeBGridColumn = $057D     ; type B object: grid column from table $A5F4 (SpawnObjectTypeB); its handler compares it with its Y
TypeBGridRow = $057E        ; type B object: from table $A5F5, compared by its handler
Type1Column = $057F         ; type 1 object's grid column (SpawnObjectType1, its handler), CountOpenCellsBelowType1
Type1Row = $0580            ; type 1 object's grid row
LivesLeft = $0581           ; State40 3, State43 DEC; DrawLives draws it
ClockTens = $0582           ; tens digit of the clock: State42 from table $A5E5 by level, UpdateClock DEC, DrawClock
TypeBBlinkTimer = $0584     ; handler at $AC40: frames counted to $60, then action 1 or 2 (SetObjectAction) and 0 again; InitLevelFlags 0
LevelRunning = $0585        ; set to 1 by the handler at $AC8C (start of play); State43 and the handlers at $A03E/$ACA9/$AD69 do nothing until it is set; InitLevelFlags 0
NearCell = $0586            ; ReadNearCell: grid cell next to the player in the pressed direction; the player handler tests 0/1/$11 and the object cells $03-$34; StopObject writes it via CellWrite
FarCell = $0587             ; ReadFarCellResetCursor: the cell two steps away, tested for 1/$11
PlayerPushing = $0588       ; player handler: 1 when it starts a step into an object cell, 0 otherwise; StopObject tests it at step $0D
Type1FallCells = $058A      ; CountOpenCellsBelowType1: open cells under the type 1 object (+1 each); its handler adds it to Type1Row
Type1FallPixels = $058B     ; CountOpenCellsBelowType1: 16 per open cell; its handler counts the fall with it
Type5Column = $058C         ; type 5 object's grid column (SpawnObjectType5), CountOpenCellsBelowType5
Type5Row = $058D            ; type 5 object's grid row
Type5FallCells = $058E      ; CountOpenCellsBelowType5: open cells under it
Type5FallPixels = $058F     ; CountOpenCellsBelowType5: 16 per cell
ScanColumn = $0590          ; CountOpenCellsBelow*: copy of the object's column for the scan
ScanRow = $0591             ; CountOpenCellsBelow*: row being scanned, +1 per cell
TargetColumn = $0592        ; grid column for PlaceObjectAtCell (X = n * 16 + 8) and the handlers; ReadCellsAbove/Below/Left/RightOfPlayer store the far probe column
TargetRow = $0593           ; grid row for PlaceObjectAtCell (Y = n * 16 + 8); the far probe row
CellWrite = $0594           ; value WriteGridCell stores (DrawCellType1 1, ClearCellOrMarkLevelSpot $11, the handlers $03-$34, StopObject NearCell)
Type2Column = $0595         ; type 2 object's grid column (SpawnObjectType2), CountOpenCellsBelowType2
Type2Row = $0596            ; type 2 object's grid row
Type3Column = $0597         ; type 3 object's grid column (SpawnObjectType3)
Type3Row = $0598            ; type 3 object's grid row
Type4Column = $0599         ; type 4 object's grid column (SpawnObjectType4)
Type4Row = $059A            ; type 4 object's grid row
Type2FallCells = $059B      ; CountOpenCellsBelowType2: open cells under the type 2 object
Type2FallPixels = $059C     ; CountOpenCellsBelowType2: 16 per cell
Type3FallCells = $059D      ; CountOpenCellsBelowType3
Type3FallPixels = $059E     ; CountOpenCellsBelowType3
Type4FallCells = $059F      ; CountOpenCellsBelowType4
Type4FallPixels = $05A0     ; CountOpenCellsBelowType4
BlinkTimer = $05A1          ; UpdateBlinkToggle: frames counted to $10; State44 counts it to $60 as a delay; State40 0
BlinkState = $05A2          ; UpdateBlinkToggle toggles 0/1; DrawBlinkingTitleText picks the text by it
ScoreDigits = $05A3         ; score, thousands to ones (AddScore100 +1 at +1, AddScoreOneWithSound at +3, capped at 9999; DrawScore, DrawScoreCopy, SetAllScoreDigits) (4 bytes, to $05A6)
LevelDone = $05A7           ; CheckPlayerHitObject 1 (the level's goal reached), UpdateClock 2 at time 0; State43 and DrawGameOverBox test it; InitLevelFlags 0
Type6Column = $05A8         ; type 6 object's grid column (SpawnObjectType6), CountOpenCellsBelowType6
Type6Row = $05A9            ; type 6 object's grid row
Type6FallCells = $05AA      ; CountOpenCellsBelowType6
Type6FallPixels = $05AB     ; CountOpenCellsBelowType6
Type7Column = $05AC         ; type 7 object's grid column (SpawnObjectType7)
Type7Row = $05AD            ; type 7 object's grid row
Type7FallCells = $05AE      ; CountOpenCellsBelowType7
Type7FallPixels = $05AF     ; CountOpenCellsBelowType7
Type8Column = $05B0         ; type 8 object's grid column (SpawnObjectType8)
Type8Row = $05B1            ; type 8 object's grid row
Type8FallCells = $05B2      ; CountOpenCellsBelowType8
Type8FallPixels = $05B3     ; CountOpenCellsBelowType8
LifeLost = $05B4            ; 1 when the player is caught (CheckPlayerHitObject, CheckPlayerHitClass6, CheckPlayerAtTargetCell, CheckFallingObjectHit, the handlers); State43 tests it; InitLevelFlags 0
SideCellColumn = $05B5      ; CheckHitClearSideCells: column of the side cell being cleared (object X / 16, then -1 / +2); ClearSideCell
SideCellRow = $05B6         ; CheckHitClearSideCells: row of the same (object Y / 16); ClearSideCell
TypeDColumn = $05B7         ; type D object's grid column (SpawnObjectTypeD), CountOpenCellsBelowTypeD, CheckCellBelowIsTypeDtoF
TypeDRow = $05B8            ; type D object's grid row
TypeDFallCells = $05B9      ; CountOpenCellsBelowTypeD
TypeDFallPixels = $05BA     ; CountOpenCellsBelowTypeD
TypeEColumn = $05BB         ; type E object's grid column (SpawnObjectTypeE)
TypeERow = $05BC            ; type E object's grid row
TypeEFallCells = $05BD      ; CountOpenCellsBelowTypeE
TypeEFallPixels = $05BE     ; CountOpenCellsBelowTypeE
TypeFColumn = $05BF         ; type F object's grid column (SpawnObjectTypeF)
TypeFRow = $05C0            ; type F object's grid row
TypeFFallCells = $05C1      ; CountOpenCellsBelowTypeF
TypeFFallPixels = $05C2     ; CountOpenCellsBelowTypeF
TargetCellColumn = $05C3    ; CheckCellBelowIsTypeDtoF: column of the type D/E/F object found below; ClearCellsAroundTarget steps around it, CheckPlayerAtTargetCell compares with PlayerColumn
TargetCellRow = $05C4       ; row of the same, compared with PlayerRow
TypeDtoFBelow = $05C5       ; CheckCellBelowIsTypeDtoF: 1 when the cell below has low nibble 6, else 0; the falling-object handlers test it
TypeCColumn = $05C6         ; type C (chaser) grid column: SpawnObjectTypeC (table $A620), StartTypeCStepLeft/Right; ChooseTypeCChaseDirection compares with PlayerColumn
TypeCRow = $05C7            ; type C grid row (StartTypeCStepUp/Down), compared with PlayerRow
TypeCSavedColumn = $05C8    ; StopObjectSaveTypeCCell: copy of TypeCColumn; LoadSavedTypeCCell puts it in CellColumn; the type C handler steps it
TypeCSavedRow = $05C9       ; copy of TypeCRow (StopObjectSaveTypeCCell, LoadSavedTypeCCell)
TypeCStepCount = $05CA      ; StartTypeCStep*: 0, ContinueTypeCStep counts it to $1F; InitLevelFlags $1F
TypeCStepDir = $05CB        ; type C direction: 8 up, 4 down, 2 left, 1 right (StartTypeCStep*, ChooseTypeCChase/VerticalDirection); ContinueTypeCStep
CellTypeFound6 = $05CC      ; RecordCellTypeAndClear / CheckCellBelowIsTypeDtoF: the cell value with low nibble 6 ($06/$16/$26); the type C handler compares it
LevelNoExitCheck = $05CD    ; from table $A5DA by level (State42); CheckPlayerHitObject only ends the level on class 5 when it is 0
LevelTens = $05CE           ; shown level, tens digit (State41 0, AdvanceLevelNumber, DrawLevelNumber)
LevelOnes = $05CF           ; shown level, ones digit (State41 1, AdvanceLevelNumber wraps 9 -> 0 into LevelTens)
HitCause = $05D0            ; CheckFallingObjectHit: 1 or 2 (hit by class 4 or 6); CheckHitClearSideCells clears the side cells when it is set
SideClearMode = $05D1       ; set before CheckHitClearSideCells by the handlers ($ACB0/$ACEA 0, $AD70 1); CheckHitClearSideCells tests it first
CellTypeFound3 = $05D2      ; RecordCellTypeAndClear: the cell value with low nibble 3; the handlers compare it with $03-$33
PauseBlocked = $05D3        ; set to 1 by the handler at $A217 (with sound $16); while set the state at $A0DD skips HandlePause; InitLevelFlags 0
CellTypeFound4 = $05D4      ; RecordCellTypeAndClear: the cell value with low nibble 4; the handlers compare it with $04-$34
GridCellPpuAddr = $05D6     ; DrawLevelGridSlowly: PPU position of the cell being drawn ($0180 start, +4 per cell, +$40 per row); GetCellBlockSource reads it (2 bytes, to $05D7)
LevelGrid = $0600           ; level grid, 16 cells per row: LoadLevelGrid copies $E8 bytes from the level table; ReadGridCell/WriteGridCell through GridOffset; DrawLevelGridSlowly draws $0630-$06DE (232 bytes, to $06E7)
ObjAction = $081A           ; EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (26 bytes, to $0833)
ObjAnimSet = $0834          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (26 bytes, to $084D)
ObjYFrac = $084E            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (26 bytes, to $0867)
ObjYLo = $0868              ; EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (26 bytes, to $0881)
ObjYHi = $0882              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (26 bytes, to $089B)
ObjXFrac = $089C            ; n=6: X position fraction, MoveObjectX (26 bytes, to $08B5)
ObjXLo = $08B6              ; EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (26 bytes, to $08CF)
ObjXHi = $08D0              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (26 bytes, to $08E9)
ObjDispY = $08EA            ; EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (26 bytes, to $0903)
ObjDispX = $0904            ; EVTDispX: screen X = position minus camera (DrawObjects) (26 bytes, to $091D)
ObjFrame = $091E            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (26 bytes, to $0937)
ObjFlags = $0938            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (26 bytes, to $0951)
ObjAnimTick = $0952         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (26 bytes, to $096B)
ObjAnimTicks = $096C        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (26 bytes, to $0985)
ObjAnimFrame = $0986        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (26 bytes, to $099F)
ObjAnimFrames = $09A0       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (26 bytes, to $09B9)
ObjSpeedYFrac = $09BA       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (26 bytes, to $09D3)
ObjSpeedYLo = $09D4         ; n=18: Y speed, whole pixels (26 bytes, to $09ED)
ObjSpeedYHi = $09EE         ; n=19: Y speed, sign byte ($FF when negative) (26 bytes, to $0A07)
ObjSpeedXFrac = $0A08       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (26 bytes, to $0A21)
ObjSpeedXLo = $0A22         ; n=21: X speed, whole pixels (26 bytes, to $0A3B)
ObjSpeedXHi = $0A3C         ; n=22: X speed, sign byte (26 bytes, to $0A55)
ObjConvert = $0A56          ; EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (26 bytes, to $0A6F)
ObjParent = $0A70           ; EVTParent: slot of the spawning object ($16 in InitObject) (26 bytes, to $0A89)
ObjMoveMask = $0A8A         ; EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0; bit 7: DrawObjects takes ObjDispY/X as set by the handler (no camera subtraction) (26 bytes, to $0AA3)
ObjAngle = $0AA4            ; EVTAngle: InitObject byte 3 (26 bytes, to $0ABD)
ObjHealth = $0ABE           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (26 bytes, to $0AD7)
ObjDamage = $0AD8           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (26 bytes, to $0AF1)
ObjHitClass = $0AF2         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (26 bytes, to $0B0B)
ObjHitBy = $0B0C            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (26 bytes, to $0B25)
ObjAnimListLo = $0B40       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (26 bytes, to $0B59)
ObjAnimListHi = $0B5A       ; n=33: high byte of the same (26 bytes, to $0B73)
ObjHandlerLo = $0B74        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (26 bytes, to $0B8D)
ObjHandlerHi = $0B8E        ; n=35: high byte of the same (26 bytes, to $0BA7)
ObjHitTop = $0BDC           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (26 bytes, to $0BF5)
ObjHitLeft = $0BF6          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (26 bytes, to $0C0F)
ObjHitBottom = $0C10        ; n=40: hitbox extent below the position (26 bytes, to $0C29)
ObjHitRight = $0C2A         ; n=41: hitbox extent right of the position (26 bytes, to $0C43)
ObjProBank = $0C44          ; EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (26 bytes, to $0C5D)
ObjFrameBank = $0C5E        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (26 bytes, to $0C77)
ObjSpriteAttr = $0C78       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (26 bytes, to $0C91)
ObjInitByte15 = $0C92       ; n=45: InitObject record byte 15, stored only (26 bytes, to $0CAB)
ObjStepYLo = $0CC6          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (26 bytes, to $0CDF)
ObjStepYHi = $0CE0          ; n=48: high byte of the same (26 bytes, to $0CF9)
ObjStepXLo = $0D14          ; n=50: this frame's X step, MoveObjectX (26 bytes, to $0D2D)
ObjStepXHi = $0D2E          ; n=51: high byte of the same (26 bytes, to $0D47)
ObjAccelYFrac = $0D48       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (26 bytes, to $0D61)
ObjAccelYLo = $0D62         ; n=53 (26 bytes, to $0D7B)
ObjAccelYHi = $0D7C         ; n=54 (26 bytes, to $0D95)
ObjAccelXFrac = $0D96       ; n=55: X acceleration, MoveObjectX (26 bytes, to $0DAF)
ObjAccelXLo = $0DB0         ; n=56 (26 bytes, to $0DC9)
ObjAccelXHi = $0DCA         ; n=57 (26 bytes, to $0DE3)
ObjHitTop2 = $0DE4          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (26 bytes, to $0DFD)
ObjHitLeft2 = $0DFE         ; n=59 (26 bytes, to $0E17)
ObjHitBottom2 = $0E18       ; n=60 (26 bytes, to $0E31)
ObjHitRight2 = $0E32        ; n=61 (26 bytes, to $0E4B)
ObjClearMark = $0E4C        ; n=62: set to $FF by ClearObject (26 bytes, to $0E65)
SpawnType = $0E82           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0E83         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0E84        ; byte 2 -> ObjAnimSet
SpawnAngle = $0E85          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0E86              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0E87            ; byte 5 -> ObjYHi
SpawnX = $0E88              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0E89            ; byte 7 -> ObjXHi
SpawnHitClass = $0E8A       ; byte 8 -> ObjHitClass
SpawnFlags = $0E8B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $0E8C         ; byte 10 -> ObjHealth
SpawnDamage = $0E8D         ; byte 11 -> ObjDamage
SpawnProBank = $0E8E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $0E8F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0E90     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0E91         ; byte 15 -> ObjInitByte15
SndNoteTimer = $0E93        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0E98)
SndChanSound = $0E99        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0E9E)
SndChanTempo = $0E9F        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0EA4)
SndChanFlags = $0EA5        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0EAA)
SndLoopCount = $0EAB        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0EB0)
SndStreamLo = $0EB7         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $0EBC)
SndStreamHi = $0EBD         ; per channel: stream position high byte (6 bytes, to $0EC2)
SndLoopStartLo = $0EC3      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0EC8)
SndLoopStartHi = $0EC9      ; per channel: $FB loop point high byte (6 bytes, to $0ECE)
SndReturnLo = $0EDB         ; per channel: return address low byte of a $FD call (6 bytes, to $0EE0)
SndReturnHi = $0EE1         ; per channel: return address high byte of a $FD call (6 bytes, to $0EE6)
SndPeriodHiLast = $0EE7     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0EE9)
SndCurChannel = $0EEA       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0EED       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0EEE)
SndCurRegOffset = $0EEF     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $0EF0         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0EF3        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0EF5)
SndTriangleTick = $0EF6     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0EF9         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0EFA)
SndMuteFlag = $0EFB         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0EFC     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $0EFF      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $0F01)
SndFrameDivCount = $0F02    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0F04         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0F09)
SndSweepCh4 = $0F0C         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0F16    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0F18     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0F1A)
SndTriLinear = $0F1B        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $0F1C       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $0F1D           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $0F1F)
SndTranspose = $0F20        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0F22)
SndNotePeriodLo = $0F23     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0F25)
SndNotePeriodHi = $0F26     ; per channel: note period high byte (3 bytes, to $0F28)
SndVolEnvelope = $0F29      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0F2A)
SndVolEnvDelay = $0F2B      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0F2C)
SndVolEnvStep = $0F2D       ; squares: position in the volume envelope (2 bytes, to $0F2E)
SndVolEnvLoopCount = $0F2F  ; squares: repeats done of an envelope $FE loop (2 bytes, to $0F30)
SndVolEnvLoopStep = $0F31   ; squares: envelope loop start ($FD mark) (2 bytes, to $0F32)
SndReleaseTime = $0F33      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0F34)
SndReleaseFraction = $0F35  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0F36)
SndFadeRate = $0F37         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0F38)
SndFadeTimer = $0F39        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0F3A)
SndPeriodLoLast = $0F3B     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0F3C)
SndPitchEnvDelaySet = $0F3D ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0F3E)
SndPitchEnvDelay = $0F3F    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $0F40)
SndPitchEnvScale = $0F41    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0F42)
SndPitchEnvelope = $0F43    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0F44)
SndPitchEnvStep = $0F45     ; squares: position in the pitch envelope (2 bytes, to $0F46)
SndPitchEnvLoopStep = $0F47 ; squares: pitch envelope loop start (2 bytes, to $0F48)
SndPitchEnvLoopCount = $0F49; squares: repeats done of a pitch envelope loop (2 bytes, to $0F4A)
SndAltDuty = $0F4B          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0F4C)
SndEchoMode = $0F4D         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0F4E)
SndPeriodHistIndex = $0F4F  ; squares: next slot (0-3) of the period history ring (2 bytes, to $0F50)
SndVolumeDrop = $0F51       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $0F52)
SndPeriodHistLo = $0F53     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $0F5A)
SndPeriodHistHi = $0F5B     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $0F5E)
SndRequest = $0F5F          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
