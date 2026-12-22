; RAM names of Quick Shot, from data/ram/g12_quick_shot.txt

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
SndStreamPtr = $92          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 (2 bytes, to $0093)
SndPtr = $94                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) (2 bytes, to $0095)
SndScratch = $96            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory (2 bytes, to $0097)
SndTrackPtr = $98           ; StartSoundTracks: start of the track's stream, first byte tested for format (2 bytes, to $0099)
SndHeaderPtr = $9A          ; StartSoundTracks: sound header from the pointer table, ($F8),Y (2 bytes, to $009B)
SndTrackCount = $9C         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track
SndPeriod = $9E             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) (2 bytes, to $009F)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by NmiVramBurst through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here (UploadMapColumn) (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 (256 bytes, to $04FF)
MapWrap = $0500             ; map wrap flags of this game's scroller copy (MapWrap of the other layout): bit 6 wraps the camera column (MoveMapCamera), bit 7 the row; also tested by LimitMapScrollX(_2); only written 0 (ProMain RAM clear, State30)
EngineSpeed = $0550         ; result (object speed / 32) of a routine of the engine10 car engine sound library, read back by UpdateEngineSpeed; dead code, nothing calls the library here
Sq1RegCopy = $0556          ; SilenceSquare1 stores here the values it writes to SQ1_VOL ($30), SQ1_SWEEP ($7F), SQ1_LO and SQ1_HI (0); not read (4 bytes, to $0559)
FormationScrollX = $056F    ; pixel byte of the formation band's scroll (8.8 with FormationScrollFrac): MoveFormation/MoveFormationLeft step it by FormationSpeed, the split IRQ ($FAB2) writes it to PPUSCROLL; State43 0
TitleCursor = $0570         ; title cursor 0-2 (START, SCORE, ...): MoveTitleCursorRight/Left, SpawnTitleCursor picks the object type by it; InitGameVariables 0
FormationDir = $0571        ; 0 = moving right, 1 = left: MoveFormation picks MoveFormationLeft, CheckFormationTurn flips it
CurCreature = $0572         ; creature (0-31, or column 0-7) handled: UpdateFormationCreatures, CheckShotHitsFormation, DropFromColumn, CheckEdgeColumnEmpty, RedrawFormation...
BlockSrcLo = $0573          ; QueueTileBlock/QueueTileBlockAndWait: source of the tile block, low byte
BlockSrcHi = $0574          ; source high byte
BlockPpuLo = $0575          ; PPU offset of the block, low byte
BlockPpuHi = $0576          ; PPU offset high byte
BlockWidth = $0577          ; block width in tiles
BlockHeight = $0578         ; block height in tiles
BlockQueueCount = $0579     ; QueueTileBlock: blocks queued, WaitFrameDrawingObjects after every 5; InitLevelVariables 0
SplitPpuCtrl = $057A        ; PPUCTRL value the split IRQ ($FAAC) writes for the formation band; bit 0 flipped by MoveFormation(Left) when FormationScrollX crosses $80
TravelLimit = $057B         ; formation travel before a turn: InitLevelVariables $40, widened by CheckEdgeColumnEmpty
TravelPixels = $057C        ; formation travel since the last turn (pixel byte, fraction in TravelFrac); CheckFormationTurn compares it with TravelLimit ($20 the first time)
FirstTurnDone = $057D       ; CheckFormationTurn: 0 until the first turn (at travel $20), then 1
LevelNumber = $057E         ; level 1-10: InitGameVariables 1; formation kinds, speed, stage, backdrop, DrawLevelNumber
DivDividend = $057F         ; DivideKeepRemainder: dividend (score being split into digits), remainder written back (2 bytes, to $0580)
DivDivisor = $0581          ; DivideKeepRemainder: divisor (10000 ... 10) (2 bytes, to $0582)
AnimTick = $0583            ; AnimateRandomCreature: frame counter, a creature is animated every 16 frames; InitLevelVariables 0
FireTick = $0584            ; UpdateFormationFire: frames since the last drop, compared with FireInterval
FireInterval = $0585        ; frames between formation drops, set by InitLevelVariables
AnimLimit = $0586           ; StepCreatureTick/StepCreatureFrame: tick length or last frame of the creature, compared by the Update*Creature routines
ScrollSignBit = $0587       ; MoveFormation(Left): bit 7 of FormationScrollX before the step, compared after it
ShotsOnScreen = $0588       ; player shots on screen: SpawnPlayerShot + 1, RunPlayerShot/ShootCreature/RemoveCreature - 1
ShotLimit = $0589           ; most player shots at once: InitLevelVariables 1, CollectExtraShotItem + 1 (up to 4)
ShotType = $058A            ; 0/1: SpawnPlayerShot spawns object type 5 or 6; CollectShotTypeItem 1
FormationScrollFrac = $058B ; fraction byte under FormationScrollX
FormationSpeed = $058C      ; 8.8 formation speed from the table at $AC0C by level (SetFormationSpeed) (2 bytes, to $058D)
TravelFrac = $058E          ; fraction byte under TravelPixels
FormationXFrac = $058F      ; fraction of the formation X offset
FormationX = $0590          ; formation X offset (pixel byte): CheckShotHitsFormation and DropFromColumn add it to the creature positions
FormationY = $0591          ; formation Y offset = descent * 8 (SetFormationYOffset, MoveFormationDown)
FormationVram = $0592       ; PPU offset of the formation for the descent (SetFormationVramOffset, table $AEF4), added by DrawCreature/EraseCreature (2 bytes, to $0593)
Descent = $0594             ; rows the formation has come down: MoveFormationDown + 1, InitLevelVariables 0
TestX = $0595               ; CheckOverlapX/CheckNearBarrierColumn: X of the moving object
TestHalfWidth = $0596       ; CheckOverlapX: overlap distance in X (4 in TryFireShot)
TestY = $0597               ; CheckOverlapY: Y of the moving object
TestHalfHeight = $0598      ; CheckOverlapY: overlap distance in Y
TargetX = $0599             ; X of the creature or barrier tested
TargetY = $059A             ; Y of the creature or barrier tested
OverlapFlag = $059B         ; 1 when CheckOverlapX (and CheckOverlapY) find an overlap; CheckNearBarrierColumn the same
SaucerActive = $059C        ; bonus saucer (object type 9): 1 while it is out, set by its spawn routine $B4C4 and cleared by its handler $A20A when it is shot; $B4C4 has no caller, so the game only ever clears it (InitLevelVariables)
SaucerFrameCount = $059D    ; bonus saucer: frame count, stepped to $40 by $B538 (called only from the uncalled $B4C4), then cleared with SaucerTickCount + 1; otherwise only cleared by InitLevelVariables
SaucerTickCount = $059E     ; bonus saucer: number of 65-frame ticks; $B4C4 spawns the saucer when it reaches SaucerInterval; otherwise only cleared by InitLevelVariables
SaucerInterval = $059F      ; bonus saucer: ticks between two saucers, set to $0C by InitLevelVariables ($ABDF/$ABE1; 12 x 65 = 780 frames); read only by the uncalled $B4C4. Seen working in the emulator with $B4C4 patched in
HitObjectSlot = $05A0       ; RunPlayer: slot X of the player saved (STX) while the object that hit it is cleared, then reloaded for ClearObject
HitFound = $05A1            ; 1 when a shot or drop has hit (CheckShotHitsCreature, CheckDropHitsBarrier); stops the loops
LivesOnes = $05A2           ; lives ones digit: InitGameVariables 3, LoseLife decimal - 1, DrawLives
LivesTens = $05A3           ; lives tens digit: InitGameVariables 0
Score = $05A4               ; 16-bit score (low, high): AddScoreAndDraw adds ScoreAdd; InsertTopScore, DrawPlayerScoreOnTable (2 bytes, to $05A5)
ScoreAdd = $05A6            ; points to add: ScoreCreatureKind1-4 (20/15/10/50), DrawScore 0
FreezeTimer = $05A7         ; CollectFreezeItem $A0; MoveFormation and UpdateFormationFire stop while it is set; CountDownFreeze - 1; State43 0
RightEdgeColumn = $05A8     ; CheckFormationEdges: entry 1-8 of its jump table picks the column to test (8 at InitLevelVariables, - 1 as columns empty, 0 = skip)
LeftEdgeColumn = $05A9      ; CheckLeftFormationEdge: entry 1-8 of its jump table picks the column to test (8 at InitLevelVariables, - 1 as columns empty, 0 = skip)
PassCount = $05AA           ; CountFormationPasses: + 1 per scroll wrap, at 4 MoveDownFlag
MoveDownFlag = $05AB        ; 1 = MoveFormationDown steps the formation down
DescentLimit = $05AC        ; descent at which the formation has landed: InitLevelVariables $0B, + 2 per cleared row
RedrawCount = $05AD         ; RedrawFormation: number of creatures to redraw ($20/$18/$10/8)
RowsLeft = $05AE            ; formation rows left: InitLevelVariables 4, CheckRowEmpty - 1
TopScoreOffset = $05AF      ; DrawTopScoreTable: offset of the entry in the top score table (Y index)
TopScoreEntry = $05B0       ; DrawTopScoreTable: entry number 0-7
ScreenTimer = $05B1         ; frames on the current screen (title/info states, $FF ends the info screens); title cursor moves clear it
InfoScreenKind = $05B2      ; info screen shown: 0 points table, 1 game over (LoseLife), 2 final text (CheckFormationCleared)
StartDelay = $05B3          ; MoveFormation does nothing while it is not 0 (counted down at $B864); set by State43
CreatureState = $0600       ; creature record field 0 (32 records of 8 bytes, X = 8n): low nibble 0 gone, 1 hit, 2 in formation, 3 animating, 4 item
CreatureKind = $0601        ; creature record field 1: kind 1-8 (LoadFormationKinds), 0 once cleared
CreatureTick = $0602        ; creature record field 2: animation tick (StepCreatureTick)
CreatureTickLen = $0603     ; creature record field 3: tick length
CreatureFrame = $0604       ; creature record field 4: animation frame (StepCreatureFrame, DrawCreatureAnimFrame)
CreatureLastFrame = $0605   ; creature record field 5: last frame of the animation
BarrierIndex = $0700        ; barrier 0-11 handled (TryFireShot, RepairBarriers, DrawBarrier, CheckDropHitsBarriers, DamageBarrier)
GroupBarrierIndex = $0701   ; DamageBarrierGroup: first barrier of the group hit (0/3/6/9), DamageThreeBarriers + 1 per barrier
GroupBarrierCount = $0702   ; DamageThreeBarriers: barriers done, 0-3
BarrierLevel = $0703        ; per barrier (12): level 0-6, InitBarriers 6, DamageBarrier - 1, RepairBarriers + 1 (12 bytes, to $070E)
TopScoreHi = $0720          ; top score entry field 0 (8 entries of 3 bytes from $0720, InitTopScoreTable): score high byte
TopScoreLo = $0721          ; top score entry field 1: score low byte
TopScoreLevel = $0722       ; top score entry field 2: level reached
ObjAction = $0811           ; EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (17 bytes, to $0821)
ObjAnimSet = $0822          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (17 bytes, to $0832)
ObjYFrac = $0833            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (17 bytes, to $0843)
ObjYLo = $0844              ; EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (17 bytes, to $0854)
ObjYHi = $0855              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (17 bytes, to $0865)
ObjXFrac = $0866            ; n=6: X position fraction, MoveObjectX (17 bytes, to $0876)
ObjXLo = $0877              ; EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (17 bytes, to $0887)
ObjXHi = $0888              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (17 bytes, to $0898)
ObjDispY = $0899            ; EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (17 bytes, to $08A9)
ObjDispX = $08AA            ; EVTDispX: screen X = position minus camera (DrawObjects) (17 bytes, to $08BA)
ObjFrame = $08BB            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (17 bytes, to $08CB)
ObjFlags = $08CC            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (17 bytes, to $08DC)
ObjAnimTick = $08DD         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (17 bytes, to $08ED)
ObjAnimTicks = $08EE        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (17 bytes, to $08FE)
ObjAnimFrame = $08FF        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (17 bytes, to $090F)
ObjAnimFrames = $0910       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (17 bytes, to $0920)
ObjSpeedYFrac = $0921       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (17 bytes, to $0931)
ObjSpeedYLo = $0932         ; n=18: Y speed, whole pixels (17 bytes, to $0942)
ObjSpeedYHi = $0943         ; n=19: Y speed, sign byte ($FF when negative) (17 bytes, to $0953)
ObjSpeedXFrac = $0954       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (17 bytes, to $0964)
ObjSpeedXLo = $0965         ; n=21: X speed, whole pixels (17 bytes, to $0975)
ObjSpeedXHi = $0976         ; n=22: X speed, sign byte (17 bytes, to $0986)
ObjConvert = $0987          ; EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (17 bytes, to $0997)
ObjParent = $0998           ; EVTParent: slot of the spawning object ($16 in InitObject) (17 bytes, to $09A8)
ObjMoveMask = $09A9         ; EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0; bit 7: DrawObjects takes ObjDispY/X as set by the handler (no camera subtraction) (17 bytes, to $09B9)
ObjAngle = $09BA            ; EVTAngle: InitObject byte 3 (17 bytes, to $09CA)
ObjHealth = $09CB           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (17 bytes, to $09DB)
ObjDamage = $09DC           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (17 bytes, to $09EC)
ObjHitClass = $09ED         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (17 bytes, to $09FD)
ObjHitBy = $09FE            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (17 bytes, to $0A0E)
ObjAnimListLo = $0A20       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (17 bytes, to $0A30)
ObjAnimListHi = $0A31       ; n=33: high byte of the same (17 bytes, to $0A41)
ObjHandlerLo = $0A42        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (17 bytes, to $0A52)
ObjHandlerHi = $0A53        ; n=35: high byte of the same (17 bytes, to $0A63)
ObjHitTop = $0A86           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (17 bytes, to $0A96)
ObjHitLeft = $0A97          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (17 bytes, to $0AA7)
ObjHitBottom = $0AA8        ; n=40: hitbox extent below the position (17 bytes, to $0AB8)
ObjHitRight = $0AB9         ; n=41: hitbox extent right of the position (17 bytes, to $0AC9)
ObjProBank = $0ACA          ; EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (17 bytes, to $0ADA)
ObjFrameBank = $0ADB        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (17 bytes, to $0AEB)
ObjSpriteAttr = $0AEC       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (17 bytes, to $0AFC)
ObjInitByte15 = $0AFD       ; n=45: InitObject record byte 15, stored only (17 bytes, to $0B0D)
ObjStepYLo = $0B1F          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (17 bytes, to $0B2F)
ObjStepYHi = $0B30          ; n=48: high byte of the same (17 bytes, to $0B40)
ObjStepXLo = $0B52          ; n=50: this frame's X step, MoveObjectX (17 bytes, to $0B62)
ObjStepXHi = $0B63          ; n=51: high byte of the same (17 bytes, to $0B73)
ObjAccelYFrac = $0B74       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (17 bytes, to $0B84)
ObjAccelYLo = $0B85         ; n=53 (17 bytes, to $0B95)
ObjAccelYHi = $0B96         ; n=54 (17 bytes, to $0BA6)
ObjAccelXFrac = $0BA7       ; n=55: X acceleration, MoveObjectX (17 bytes, to $0BB7)
ObjAccelXLo = $0BB8         ; n=56 (17 bytes, to $0BC8)
ObjAccelXHi = $0BC9         ; n=57 (17 bytes, to $0BD9)
ObjHitTop2 = $0BDA          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (17 bytes, to $0BEA)
ObjHitLeft2 = $0BEB         ; n=59 (17 bytes, to $0BFB)
ObjHitBottom2 = $0BFC       ; n=60 (17 bytes, to $0C0C)
ObjHitRight2 = $0C0D        ; n=61 (17 bytes, to $0C1D)
ObjClearMark = $0C1E        ; n=62: set to $FF by ClearObject (17 bytes, to $0C2E)
MapRecordIndex = $0C40      ; offset of the next map object record: LoadMap 0, SpawnMapObjects reads and steps it
MapRecordByte1 = $0C41      ; cleared by LoadMap with MapRecordIndex, not read
SpawnType = $0C42           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0C43         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0C44        ; byte 2 -> ObjAnimSet
SpawnAngle = $0C45          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0C46              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0C47            ; byte 5 -> ObjYHi
SpawnX = $0C48              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0C49            ; byte 7 -> ObjXHi
SpawnHitClass = $0C4A       ; byte 8 -> ObjHitClass
SpawnFlags = $0C4B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $0C4C         ; byte 10 -> ObjHealth
SpawnDamage = $0C4D         ; byte 11 -> ObjDamage
SpawnProBank = $0C4E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $0C4F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0C50     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0C51         ; byte 15 -> ObjInitByte15
SndNoteTimer = $0C53        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0C58)
SndChanSound = $0C59        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0C5E)
SndChanTempo = $0C5F        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0C64)
SndChanFlags = $0C65        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0C6A)
SndLoopCount = $0C6B        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0C70)
SndStreamLo = $0C77         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $0C7C)
SndStreamHi = $0C7D         ; per channel: stream position high byte (6 bytes, to $0C82)
SndLoopStartLo = $0C83      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0C88)
SndLoopStartHi = $0C89      ; per channel: $FB loop point high byte (6 bytes, to $0C8E)
SndReturnLo = $0C9B         ; per channel: return address low byte of a $FD call (6 bytes, to $0CA0)
SndReturnHi = $0CA1         ; per channel: return address high byte of a $FD call (6 bytes, to $0CA6)
SndPeriodHiLast = $0CA7     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0CA9)
SndCurChannel = $0CAA       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0CAD       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0CAE)
SndCurRegOffset = $0CAF     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $0CB0         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0CB3        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0CB5)
SndTriangleTick = $0CB6     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0CB9         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0CBA)
SndMuteFlag = $0CBB         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0CBC     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $0CBF      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $0CC1)
SndFrameDivCount = $0CC2    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0CC4         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0CC9)
SndSweepCh4 = $0CCC         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0CD6    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0CD8     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0CDA)
SndTriLinear = $0CDB        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $0CDC       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $0CDD           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $0CDF)
SndTranspose = $0CE0        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0CE2)
SndNotePeriodLo = $0CE3     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0CE5)
SndNotePeriodHi = $0CE6     ; per channel: note period high byte (3 bytes, to $0CE8)
SndVolEnvelope = $0CE9      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0CEA)
SndVolEnvDelay = $0CEB      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0CEC)
SndVolEnvStep = $0CED       ; squares: position in the volume envelope (2 bytes, to $0CEE)
SndVolEnvLoopCount = $0CEF  ; squares: repeats done of an envelope $FE loop (2 bytes, to $0CF0)
SndVolEnvLoopStep = $0CF1   ; squares: envelope loop start ($FD mark) (2 bytes, to $0CF2)
SndReleaseTime = $0CF3      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0CF4)
SndReleaseFraction = $0CF5  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0CF6)
SndFadeRate = $0CF7         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0CF8)
SndFadeTimer = $0CF9        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0CFA)
SndPeriodLoLast = $0CFB     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0CFC)
SndPitchEnvDelaySet = $0CFD ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CFE)
SndPitchEnvDelay = $0CFF    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $0D00)
SndPitchEnvScale = $0D01    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0D02)
SndPitchEnvelope = $0D03    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0D04)
SndPitchEnvStep = $0D05     ; squares: position in the pitch envelope (2 bytes, to $0D06)
SndPitchEnvLoopStep = $0D07 ; squares: pitch envelope loop start (2 bytes, to $0D08)
SndPitchEnvLoopCount = $0D09; squares: repeats done of a pitch envelope loop (2 bytes, to $0D0A)
SndAltDuty = $0D0B          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0D0C)
SndEchoMode = $0D0D         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0D0E)
SndPeriodHistIndex = $0D0F  ; squares: next slot (0-3) of the period history ring (2 bytes, to $0D10)
SndVolumeDrop = $0D11       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $0D12)
SndPeriodHistLo = $0D13     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $0D1A)
SndPeriodHistHi = $0D1B     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $0D1E)
SndRequest = $0D1F          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
