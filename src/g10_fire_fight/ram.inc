; RAM names of Fire Fight, from data/ram/g10_fire_fight.txt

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
GameProgram = $0500         ; StateMajor0 stores $02; StateMajor4 maps the bank from table $CAAB by it and jumps (JumpTableA) by its low nibble; CheckHitsSlot0vs1to7 doubles slot 0's X when the low nibble is 0
Div8ResultLo = $0550        ; library code after SilenceSquare1: ($01:$00) shifted right 3 times, low byte stored here; never read (code not called in this module)
Sq1RegCopy = $0556          ; SilenceSquare1: copies of the values written to SQ1_VOL ($30), SQ1_SWEEP ($7F), SQ1_LO/HI (0); never read (SilenceSquare1 is not called here) (4 bytes, to $0559)
Type0AnimDone = $0570       ; type 0 action 1 handler ($A073) sets $FF at its animation end; the type 1 handler ($A10B) waits for it, then action 2; ResetStageVariables 0
Type7TurnTimer = $0571      ; SpawnType07 2, FlipActionBit0/$AFE1 random $20-$5F; the type 7 handlers ($A3AD...) DEC it while in the area and turn (FlipActionBit0) at 0
WindowCount = $0572         ; LoadWindowList: end index of the stage's window records (X at the $FF end mark); SpawnWindowObject/SpawnType05InColumn pick windows below it
GravityPhase = $0573        ; ApplyGravityEvery3rdFrame: INC, at 3 back to 0 and Y acceleration 2
ScoreChanged = $0574        ; $FF from AddScorePoint, State44, ResetStageVariables; DrawScoreIfChanged redraws and clears it
LivesChanged = $0575        ; $FF from LoseLife, State44, ResetStageVariables; DrawLivesIfChanged redraws and clears it
Item0DTaken = $0576         ; CheckType0DHit $FF; SpawnRandomItemAtObject ($B24B/$B259) offers types $0C/$0D only while it and $0577 are 0
Item0CTaken = $0577         ; CheckType0CHit $FF; same test in SpawnRandomItemAtObject
ArrivalOnes = $0578         ; IncrementArrivalCount ones digit (0-9, held at 99); type $14 action 1 shows it as frame ($AAA9); State4A path ($A119) clears it
ArrivalTens = $0579         ; IncrementArrivalCount tens digit; type $14 action 2 shows it ($AAB7)
Type15SpawnTimer = $057A    ; type $13 action 1 handler ($AA6C): INC per frame, every $20 frames a type $15 is spawned while WindowCountLeft is non-zero
WindowCountLeft = $057B     ; SumState4UpWindowCounts: sum of the window counts ($0682) of windows in state 4+; the type $13 handler moves one per spawn to Type15Pending; State4A reads it, EndStageIfNoState4UpWindows 0
Type15Pending = $057C       ; INC per type $15 spawned, CheckType15Arrived DEC; at 0 the type $13 object drives off
PaletteBlinkTimer = $057D   ; BlinkPaletteEntry0460: INC, every 32 frames toggles $0460
SwayTimer = $057E           ; SwayObjectEvery64Frames: INC, at 64 back to 0 and a sway
SwayDirection = $057F       ; SwayObjectEvery64Frames: alternates the X speed +5 / -5
BouncerLost = $0580         ; CheckBouncerFell $FF (bouncer Y >= $D8); the launch handler ($A234) 0; while set MoveObjectByPad, the CheckType*Hit routines and CheckType3Hit do nothing, ClearObjectIf0580 clears carried objects
EndScreenPart = $0581       ; DrawEndScreenPart: block number 0-3 of the end screen (State4C 0)
EndScreenTimer = $0582      ; State4D: INC per frame, state $40 when it wraps to 0 (State4C 0)
Unused0583 = $0583          ; cleared by the launch handler ($A234) and ResetStageVariables, never read
WindowTogglesThisFrame = $0584; QueueWindowToggleA/B/C: INC, at most 3 per frame; State47 clears it each frame
CurrentStage = $05AF        ; 0-9: ResetScoreAndLives 0, AdvanceStage/AdvanceStageAlt INC (state $4C at 10); indexes the stage tables (LoadWindowList, SpawnStageWindowObjects, SpawnType08InWindow), SetObjectFixedFrame uses it as frame
PadObjSlot = $05B0          ; slot of the pad-moved type 3 object (its handlers STX); the launch handler copies its position to the bouncer; CheckType0EHit sets it to action 5
BouncerSlot = $05B1         ; slot of the type 4 bouncer (its handlers STX); DeflectBouncer, LaunchBouncer(Wide), PlaceObjectBesideObject05B1 use it
Type15Slot = $05B2          ; slot of the type-15 object (its handler $A8FE stores X); the type-16 object ($A940) takes its place 16 pixels below it; ResetScoreAndLives 0
TruckSlot = $05B3           ; slot of the type $13 end-of-stage object (its handlers STX); CheckType15Arrived sets its action 2 when Type15Pending reaches 0
ScoreDigits = $05BF         ; 4 decimal score digits (AddScorePoint through AddDecimalDigits, $00/$01/$04/$05), drawn by DrawScoreIfChanged; ResetScoreAndLives 0 (4 bytes, to $05C2)
PointsCount = $05C3         ; AddScorePoint: 16-bit +1 per point (low, high); ResetScoreAndLives 0; nothing else reads it (2 bytes, to $05C4)
Lives = $05C5               ; ResetScoreAndLives 5, LoseLife DEC (state $4E at 0); DrawLivesIfChanged
BouncerHitWindow = $0672    ; CheckType5Hit $FF (one window hit per launch), CheckType3Hit / the launch handler 0
CarriedObject = $0673       ; bit 7 + slot of the object carried beside the bouncer (type 8 handlers $A5E7...); DropCarriedObject launches it and clears it; CheckType8Hit waits for 0
Unused0674 = $0674          ; cleared by the launch handler ($A234), never read
WindowRecords = $067F       ; 16-byte window records (ClearWindowTables clears $067F-$077E): +0 state (0 free, 1-3 type 5, 4+ type 8), +1 X, +2 Y (LoadWindowList, $FF end mark), +3 count (CountType5Action*, CheckType8Hit), +4 toggle frame (QueueWindowToggle*), +5/+6 screen offset (GetWindowScreenOffset), +7 pending toggle ($FF, QueueWindowBlock 0) (256 bytes, to $077E)
ObjType = $0800             ; object type per slot (EVTType is slot 0), $FF = free slot (SpawnObject); n=0 of the 24-slot object table (24 bytes, to $0817)
ObjAction = $0818           ; n=1: EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (24 slots) (24 bytes, to $082F)
ObjAnimSet = $0830          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (24 slots) (24 bytes, to $0847)
ObjYFrac = $0848            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (24 slots) (24 bytes, to $085F)
ObjYLo = $0860              ; n=4: EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (24 slots) (24 bytes, to $0877)
ObjYHi = $0878              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (24 slots) (24 bytes, to $088F)
ObjXFrac = $0890            ; n=6: X position fraction, MoveObjectX (24 slots) (24 bytes, to $08A7)
ObjXLo = $08A8              ; n=7: EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (24 slots) (24 bytes, to $08BF)
ObjXHi = $08C0              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (24 slots) (24 bytes, to $08D7)
ObjDispY = $08D8            ; n=9: EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (24 slots) (24 bytes, to $08EF)
ObjDispX = $08F0            ; n=10: EVTDispX: screen X = position minus camera (DrawObjects) (24 slots) (24 bytes, to $0907)
ObjFrame = $0908            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (24 slots) (24 bytes, to $091F)
ObjFlags = $0920            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (24 slots) (24 bytes, to $0937)
ObjAnimTick = $0938         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (24 slots) (24 bytes, to $094F)
ObjAnimTicks = $0950        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (24 slots) (24 bytes, to $0967)
ObjAnimFrame = $0968        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (24 slots) (24 bytes, to $097F)
ObjAnimFrames = $0980       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (24 slots) (24 bytes, to $0997)
ObjSpeedYFrac = $0998       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (24 slots) (24 bytes, to $09AF)
ObjSpeedYLo = $09B0         ; n=18: Y speed, whole pixels (24 slots) (24 bytes, to $09C7)
ObjSpeedYHi = $09C8         ; n=19: Y speed, sign byte ($FF when negative) (24 slots) (24 bytes, to $09DF)
ObjSpeedXFrac = $09E0       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (24 slots) (24 bytes, to $09F7)
ObjSpeedXLo = $09F8         ; n=21: X speed, whole pixels (24 slots) (24 bytes, to $0A0F)
ObjSpeedXHi = $0A10         ; n=22: X speed, sign byte (24 slots) (24 bytes, to $0A27)
ObjConvert = $0A28          ; n=23: EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (24 slots) (24 bytes, to $0A3F)
ObjParent = $0A40           ; n=24: EVTParent: slot of the spawning object ($16 in InitObject) (24 slots) (24 bytes, to $0A57)
ObjMoveMask = $0A58         ; n=25: EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0 (24 slots) (24 bytes, to $0A6F)
ObjAngle = $0A70            ; n=26: EVTAngle: InitObject byte 3 (24 slots) (24 bytes, to $0A87)
ObjHealth = $0A88           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (24 slots) (24 bytes, to $0A9F)
ObjDamage = $0AA0           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (24 slots) (24 bytes, to $0AB7)
ObjHitClass = $0AB8         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (24 slots) (24 bytes, to $0ACF)
ObjHitBy = $0AD0            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (24 slots) (24 bytes, to $0AE7)
ObjAnimListLo = $0B00       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (24 slots) (24 bytes, to $0B17)
ObjAnimListHi = $0B18       ; n=33: high byte of the same (24 slots) (24 bytes, to $0B2F)
ObjHandlerLo = $0B30        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (24 slots) (24 bytes, to $0B47)
ObjHandlerHi = $0B48        ; n=35: high byte of the same (24 slots) (24 bytes, to $0B5F)
ObjDataPtrLo = $0B60        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by never-run library code next to the hit tests ($F0C8 in Free Throws: byte at offset from the hitbox sizes -> $0E) (24 slots) (24 bytes, to $0B77)
ObjDataPtrHi = $0B78        ; n=37: high byte of the same (24 slots) (24 bytes, to $0B8F)
ObjHitTop = $0B90           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (24 slots) (24 bytes, to $0BA7)
ObjHitLeft = $0BA8          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (24 slots) (24 bytes, to $0BBF)
ObjHitBottom = $0BC0        ; n=40: hitbox extent below the position (24 slots) (24 bytes, to $0BD7)
ObjHitRight = $0BD8         ; n=41: hitbox extent right of the position (24 slots) (24 bytes, to $0BEF)
ObjProBank = $0BF0          ; n=42: EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (24 slots) (24 bytes, to $0C07)
ObjFrameBank = $0C08        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (24 slots) (24 bytes, to $0C1F)
ObjSpriteAttr = $0C20       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (24 slots) (24 bytes, to $0C37)
ObjInitByte15 = $0C38       ; n=45: InitObject record byte 15, stored only (24 slots) (24 bytes, to $0C4F)
ObjStepYLo = $0C68          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (24 slots) (24 bytes, to $0C7F)
ObjStepYHi = $0C80          ; n=48: high byte of the same (24 slots) (24 bytes, to $0C97)
ObjStepXLo = $0CB0          ; n=50: this frame's X step, MoveObjectX (24 slots) (24 bytes, to $0CC7)
ObjStepXHi = $0CC8          ; n=51: high byte of the same (24 slots) (24 bytes, to $0CDF)
ObjAccelYFrac = $0CE0       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (24 slots) (24 bytes, to $0CF7)
ObjAccelYLo = $0CF8         ; n=53 (24 slots) (24 bytes, to $0D0F)
ObjAccelYHi = $0D10         ; n=54 (24 slots) (24 bytes, to $0D27)
ObjAccelXFrac = $0D28       ; n=55: X acceleration, MoveObjectX (24 slots) (24 bytes, to $0D3F)
ObjAccelXLo = $0D40         ; n=56 (24 slots) (24 bytes, to $0D57)
ObjAccelXHi = $0D58         ; n=57 (24 slots) (24 bytes, to $0D6F)
ObjHitTop2 = $0D70          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (24 slots) (24 bytes, to $0D87)
ObjHitLeft2 = $0D88         ; n=59 (24 slots) (24 bytes, to $0D9F)
ObjHitBottom2 = $0DA0       ; n=60 (24 slots) (24 bytes, to $0DB7)
ObjHitRight2 = $0DB8        ; n=61 (24 slots) (24 bytes, to $0DCF)
ObjClearMark = $0DD0        ; n=62: set to $FF by ClearObject (24 slots) (24 bytes, to $0DE7)
MapObjectIndex = $0E00      ; SpawnMapListObjects: index into the map object list of map $5C, INC per spawned entry (16-byte entries copied to the spawn record)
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
SndMuteRequest = $0E12      ; sound driver: compared with SndMuteFlag only in never-run code (JSR ApplySoundMute when they differ); no write besides the RAM clear
SndNoteTimer = $0E13        ; sound driver: per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0E18)
SndChanSound = $0E19        ; sound driver: per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $A0 clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0E1E)
SndChanTempo = $0E1F        ; sound driver: per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0E24)
SndChanFlags = $0E25        ; sound driver: per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $9F call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0E2A)
SndLoopCount = $0E2B        ; sound driver: per channel: repeats done for $A0 n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0E30)
SndStreamLo = $0E37         ; sound driver: per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $92 by UpdateSoundChannel) (6 bytes, to $0E3C)
SndStreamHi = $0E3D         ; sound driver: per channel: stream position high byte (6 bytes, to $0E42)
SndLoopStartLo = $0E43      ; sound driver: per channel: $9D loop point low byte, restored by $A0 n (6 bytes, to $0E48)
SndLoopStartHi = $0E49      ; sound driver: per channel: $9D loop point high byte (6 bytes, to $0E4E)
SndReturnLo = $0E5B         ; sound driver: per channel: return address low byte of a $9F call (6 bytes, to $0E60)
SndReturnHi = $0E61         ; sound driver: per channel: return address high byte of a $9F call (6 bytes, to $0E66)
SndPeriodHiLast = $0E67     ; sound driver: per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $9A from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0E6B/$0E6C) (3 bytes, to $0E69)
SndCurChannel = $0E6A       ; sound driver: channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0E6D       ; sound driver: squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0E6E)
SndCurRegOffset = $0E6F     ; sound driver: APU register offset of the channel being updated (UpdateSoundChannels from the; read by the stop handler
SndCurSound = $0E70         ; sound driver: sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0E73        ; sound driver: per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and $821D (3 bytes, to $0E75)
SndTriangleTick = $0E76     ; sound driver: cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0E79         ; sound driver: squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0E7A)
SndMuteFlag = $0E7B         ; sound driver: nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0E7C     ; sound driver: cleared by StopAllSound; compared with SndFrameDivCount only in never-run code
SndVolumeLimit = $0E7F      ; sound driver: per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $9C command, $D command (= SndNoteLevel) (3 bytes, to $0E81)
SndFrameDivCount = $0E82    ; sound driver: counted up to SndFrameDivider in never-run code
SndChanMode = $0E84         ; sound driver: per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0E89)
SndSweepCh4 = $0E8C         ; sound driver: sweep byte of channel 4 kept (format-1 data); written only
SndDrumKitOffset = $0E96    ; sound driver: $E command: 3, $0F or $1B; added to the drum number for DMC kit notes
SndPeriodOffset = $0E98     ; sound driver: per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0E9A)
SndTriLinear = $0E9B        ; sound driver: last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames
SndStoppedReg = $0E9C       ; sound driver: register offset stored by the stop handler; written only
SndOctave = $0E9D           ; sound driver: per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 (3 bytes, to $0E9F)
SndTranspose = $0EA0        ; sound driver: per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command (3 bytes, to $0EA2)
SndNotePeriodLo = $0EA3     ; sound driver: per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0EA5)
SndNotePeriodHi = $0EA6     ; sound driver: per channel: note period high byte (3 bytes, to $0EA8)
SndVolEnvelope = $0EA9      ; sound driver: squares: volume envelope number, bit 7 = none; from the $D command (2 bytes, to $0EAA)
SndVolEnvDelay = $0EAB      ; sound driver: squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0EAC)
SndVolEnvStep = $0EAD       ; sound driver: squares: position in the volume envelope (2 bytes, to $0EAE)
SndVolEnvLoopCount = $0EAF  ; sound driver: squares: repeats done of an envelope $A0 loop (2 bytes, to $0EB0)
SndVolEnvLoopStep = $0EB1   ; sound driver: squares: envelope loop start ($9F mark) (2 bytes, to $0EB2)
SndReleaseTime = $0EB3      ; sound driver: squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0EB4)
SndReleaseFraction = $0EB5  ; sound driver: squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0EB6)
SndFadeRate = $0EB7         ; sound driver: squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0EB8)
SndFadeTimer = $0EB9        ; sound driver: squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0EBA)
SndPeriodLoLast = $0EBB     ; sound driver: squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0EBC)
SndPitchEnvDelaySet = $0EBD ; sound driver: squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EBE)
SndPitchEnvDelay = $0EBF    ; sound driver: squares: frames until the next pitch envelope step, $A1 = ended (UpdatePitchEnvelope) (2 bytes, to $0EC0)
SndPitchEnvScale = $0EC1    ; sound driver: squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EC2)
SndPitchEnvelope = $0EC3    ; sound driver: squares: pitch envelope number, UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0EC4)
SndPitchEnvStep = $0EC5     ; sound driver: squares: position in the pitch envelope (2 bytes, to $0EC6)
SndPitchEnvLoopStep = $0EC7 ; sound driver: squares: pitch envelope loop start (2 bytes, to $0EC8)
SndPitchEnvLoopCount = $0EC9; sound driver: squares: repeats done of a pitch envelope loop (2 bytes, to $0ECA)
SndAltDuty = $0ECB          ; sound driver: squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0ECC)
SndEchoMode = $0ECD         ; sound driver: squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0ECE)
SndPeriodHistIndex = $0ECF  ; sound driver: squares: next slot (0-3) of the period history ring (2 bytes, to $0ED0)
SndVolumeDrop = $0ED1       ; sound driver: squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start (2 bytes, to $0ED2)
SndPeriodHistLo = $0ED3     ; sound driver: period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo (8 bytes, to $0EDA)
SndPeriodHistHi = $0EDB     ; sound driver: period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $0EDF-$0EE2) (4 bytes, to $0EDE)
SndRequest = $0EDF          ; sound driver: sound request written by the game: $A1 none, $A0 stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; sound driver: CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; sound driver: CheckPowerSwitch: frames the button is held, up to $A1; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; sound driver: UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; sound driver: compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; sound driver: UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; sound driver: cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
