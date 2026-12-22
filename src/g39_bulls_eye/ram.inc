; RAM names of Bulls-eye, from data/ram/g39_bulls_eye.txt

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
MapWrap = $0500             ; bits 6/7 tested by MoveMapCamera and LimitMapScrollX(_2) as the map wrap flags (MAP-SCROLLER MapWrap, $95 elsewhere); StateMajor4 also indexes its bank table and JumpTableA with it; only the RAM clear in ProMain writes it (always 0)
ProductDump = $056D         ; written three times (product bytes, then $00/$FF sign) by the library code after HandlePause ($E6A4-$E6B4), never read
WindTimer = $056E           ; State43 counts it to 6, then StepWind and back to 0; State42 0
ArcherReady = $056F         ; 1 = the archer may aim: set by State44 and when the target reaches the bottom ($A0C3); the archer handler ($A024) clears it and starts the shot animation when A is held
TryQualified = $0570        ; StoreTryScore: 1 when the try score reaches the qualify digits QualifyDigits, else 0; copied to RoundQualified ($A65E)
RoundQualified = $0571      ; 0 at the round start ($A594); takes TryQualified after a try when still 0; State47 picks the result message, State49 goes to the next round when set, else ReturnToMenu
ResultAnimDone = $0572      ; set to 1 by the try-result object handlers ($A284/$A2A0/$A2BC) at the end of their animation; State46/State47 wait for it and clear it
TargetAtBottom = $0573      ; target handler ($A08E): 0 while moving, 1 when it reaches Y $B0 (arrow over: sound $13, ArrowsShot + 1); the object at $A319 frees itself when set
NewObjX = $0574             ; X for the next SpawnArrow/SpawnHitMarker/SpawnType8Object/SpawnTryPointer (archer X, $A8 + hit offset, $BC, try pointer table)
NewObjY = $0575             ; Y for the same spawns (archer Y, $38 - AimOffset, $80, try pointer table)
ArrowStuck = $0576          ; 1 after an arrow hits the target ($A182, the arrow then moves with it); the arrow handler stops while set; cleared with the stuck arrow at the next shot ($A0C3)
StuckArrowSlot = $0577      ; slot of the arrow stuck in the target ($A182), freed by ClearObject at $A0C3
WindDirection = $0578       ; bit 0 picks the wind push direction on the arrow ($A111); State40 3, StepWind toggles it
WindStrength = $0579        ; 0-7: arrow acceleration $0B40 = -strength or strength/2 ($A111); StepWind steps it, State42 0
HitPosition = $057A         ; where the arrow met the target: Y difference (+20 below) from $A165; ScoreHitPosition makes it |value - 20| / 2
AimOffset = $057B           ; ConvertAngleToOffset: angle digits as a number * 10 / 25; hit marker Y = $38 - it; ScoreHitPosition takes |value - 20| / 2
HitDelta = $057C            ; Y distance of the arrow from the target centre ($A165, +20 when below); ScoreHitPosition: the larger of the two halved distances, index of the points table
RoundNumber = $057D         ; round 0-6 (State40 0, $A710 + 1 after a qualified round); DrawQualifyScore and DrawRoundBlock pick by it, 7 = the round-7 block
MessageDone = $057E         ; set to 1 by the message object at the end of its animation ($A216); State42 waits for it
MessageAnimSet = $057F      ; animation set of the message/result objects (SpawnMessageObject, SpawnTryResultObject, SpawnFinalResultObject): 0, 1 or 2 by the result; HandlePause 1
TryNumber = $0580           ; try 0-2 of the round (DrawTryScore, StoreTryScore pick the row by it); after try 3 the round ends ($A67E)
ArrowsShot = $0581          ; arrows used in this try, 0-8 (target handler + 1, State44 0); at 8 the try ends (State45); DrawQuiverTile picks the tile by it
FinalResultDone = $0582     ; set by the final-result object handlers ($A2E0/$A2FC) at the end of the animation; State49 waits for it
AltDigitTiles = $0583       ; QueueDigitTiles takes the digit tiles from screen offset $0E00 instead of $0800 when set (DrawBestTryScore sets it around its call)
FinalDelay = $0584          ; State48 counts it to $F0 before the final result ($A6D2 0)
RoundSetupStep = $0585      ; State41 counts it: 1 ResetTryScores, 2 QueueBlockAt00CA, 3 start the round; State40/$A710 0
WindStarted = $0586         ; 1 after the first wind step in State43 (State42 0); B starts the round only when set
AngleDigits = $066C         ; four decimal digits of the aiming angle (0.00 to 10.00): StepAimAngle adds 0.28 while A is held, DrawAngleDigits, ConvertAngleToOffset; reset at each shot ($A0C3) (4 bytes, to $066F)
QualifyDigits = $0670       ; qualify score digits from a table by RoundNumber (DrawQualifyScore); StoreTryScore compares the try score with them (4 bytes, to $0673)
PointsDigits = $0674        ; points of the last arrow (ScoreHitPosition from a table, three digits drawn by DrawArrowPoints); AddPointsToTryScore adds four digits (the fourth is never written) (4 bytes, to $0677)
TotalDigits = $0678         ; total score digits: AddBestTryToTotal adds BestTryDigits with decimal carry (into +4) and draws five (5 bytes, to $067C)
TryScoreDigits = $067D      ; score digits of the current try: AddPointsToTryScore, DrawTryScore; State44/ResetTryScores 0; StoreTryScore copies them to TryScores (4 bytes, to $0680)
TryScores = $0681           ; the three tries' scores, four digits each ($0681, $0685, $0689; StoreTryScore through the table at $ABF7); FindBestTry compares them; ClearTryTables 0 (12 bytes, to $068C)
BestTryDigits = $068D       ; the best try's four digits (FindBestTry copies it), DrawBestTryScore, AddBestTryToTotal; ClearTryTables 0 (4 bytes, to $0690)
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
MapObjectIndex = $0C00      ; SpawnMapObjects: index of the next 16-byte object record of the map; LoadMap 0
MapObjectIndexHi = $0C01    ; cleared by LoadMap next to MapObjectIndex, not read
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
