; RAM names of Dragon's Tail, from data/ram/g37_dragon_s_tail.txt

DigitsOut = $10             ; only never-run library code ($E450) writes here: STA $0010,Y for Y = 0-4, quotients of repeated Divide32by16 calls
MapLookupY = $12            ; Y position (low, high) read only by the never-run block lookup in EmptyStub's code (as after SetMetatileAttribute_2 elsewhere) (2 bytes, to $0013)
WallListPtr = $14           ; LoadWallBlocks: pointer to the stage's wall-block list from the table at $D186, read ($14),Y; the never-run lookup also reads it as an X position (2 bytes, to $0015)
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
SpawnType = $0502           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0503         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0504        ; byte 2 -> ObjAnimSet
SpawnAngle = $0505          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0506              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0507            ; byte 5 -> ObjYHi
SpawnX = $0508              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0509            ; byte 7 -> ObjXHi
SpawnHitClass = $050A       ; byte 8 -> ObjHitClass
SpawnFlags = $050B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $050C         ; byte 10 -> ObjHealth
SpawnDamage = $050D         ; byte 11 -> ObjDamage
SpawnProBank = $050E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $050F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0510     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0511         ; byte 15 -> ObjInitByte15
ClearedByte0512 = $0512     ; State30 stores 0; never read
Product = $0581             ; MultiplyByAdding: $0583 * $0585 (low, high); the callers add the column and $2000 to make a PPU / screen address (CalcSegmentScreenAddrs, CalcTailScreenAddr, EraseSegmentTile, QueueWallBlock, $B900) (2 bytes, to $0582)
Multiplicand = $0583        ; MultiplyByAdding: added $0585 times ($20 per tile row, $40 per block row)
MultiplyCount = $0585       ; MultiplyByAdding: counted down; set to the tile row
PosTaken = $0587            ; 1 when CellX/CellY lies on a flame, the dragon or a wall block (CheckPosOnFlame, CheckPosOnDragon, CheckPosOnWall); PlaceFlame retries then
TileCol = $0590             ; pixel X / 8 of the cell being converted to a screen address
TileRow = $0591             ; pixel Y / 8, copied to MultiplyCount
SegmentDir = $0592          ; direction being handled: the new head direction for ShiftSegmentDirections (MoveDragon), the old head direction after ShiftSegmentPositions, the segment's direction in SetSegmentTiles (0 left, 1 right, 2 up, 3 down)
PrevSegX = $0597            ; SetSegmentTiles: X of the segment nearer the head
PrevSegY = $0598            ; SetSegmentTiles: Y of the segment nearer the head
NextSegX = $0599            ; SetSegmentTiles: X of the segment nearer the tail
NextSegY = $059A            ; SetSegmentTiles: Y of the segment nearer the tail
CellX = $059B               ; X under test: PrevSegX - NextSegX (SetSegmentTiles), next head X (CheckHeadMove), flame candidate (PlaceFlame), stored by AddFlamePosition
CellY = $059C               ; Y under test, as CellX
CurSegX = $059D             ; SetSegmentTiles: X of the segment whose tile is chosen ($FF ends the list)
CurSegY = $059E             ; SetSegmentTiles: Y of that segment
KeepTailTile = $05A0        ; 1 after the dragon grew (AddDragonSegment): NmiDrawDragon does not blank the old tail; UpdateDragon clears it each step
StepDelay = $05A1           ; frames per dragon step ($10, InitDragon)
StepTimer = $05A2           ; UpdateDragon counts it up to StepDelay, then steps
TurnRequested = $05A3       ; 1 = a Turn* routine asked for a direction: UpdateDragon steps at once
NewHeadDir = $05A4          ; direction of the next step: Turn* set it, else UpdateDragon copies the current head direction; MoveDragon, CheckHeadMove
TailDir = $05B0             ; ExtendDirectionList: direction repeated at the new tail; AppendSegment places the new segment by it
DragonLength = $05B1        ; segments (5 at InitDragon); GrowDragon adds 1 while below $13
DrawDragonOn = $05B2        ; 1 = NmiDrawDragon writes the segment tiles (CalcSegmentScreenAddrs); 0 when paused, crashed or the stage is cleared
DragonStarted = $05B3       ; 0 until the first Turn*; UpdateDragon waits for it
StageIndex = $05B4          ; stage 0-19: LoadWallBlocks list, DrawStageNumber / DrawStageTitleNumber show it + 1; CheckStageClear +1, wraps at 20
WallX = $05B5               ; LoadWallBlocks: wall-block X from the list, QueueWallBlock
WallY = $05B6               ; LoadWallBlocks: wall-block Y
WallBlockType = $05B7       ; LoadWallBlocks: third list byte, QueueWallBlock picks the stage block $80 + 4 * it
HeadNextX = $05B8           ; CheckHeadMove: the head's next cell X (State41 0); PlaceFlame avoids it
HeadNextY = $05B9           ; CheckHeadMove: the head's next cell Y
Crashed = $05BA             ; 1 after StartCrash; UpdateDragon stops, the flame object ($B826) clears itself
CrashSegment = $05BB        ; crash object ($B857): segment being erased, +1 per animation end; at the list end it spawns object type 2
EraseX = $05BC              ; crash object: X of the segment EraseSegmentTile blanks
EraseY = $05BD              ; crash object: Y of that segment
EndObjX = $05BE             ; object type 2 (after the crash): X ($60), SpawnObjectType2 and its handler $B9AF
EndObjY = $05BF             ; object type 2: Y ($10), then from the table at $B9D2 by EndObjStep
EndObjStep = $05C0          ; object type 2: index into its Y table; at $FF the handler sets state $20 and stops the sound
PauseObjX = $05C1           ; pause object (type 3): X ($D0 at EnterPause), then from the table at $BA86
PauseObjY = $05C2           ; pause object: Y ($70)
PauseObjStep = $05C3        ; pause object: index into its table (EnterPause 0, Start in $BA9A 0)
FlamesOnes = $05C4          ; flames left, ones digit (InitFlameCounter 0, SubtractFlameOnes); CheckStageClear at 00
FlamesTens = $05C5          ; flames left, tens digit (InitFlameCounter 2)
SubtractOnes = $05C6        ; ones to subtract (CheckHeadMove 1 per flame eaten)
SubtractTens = $05C7        ; tens to subtract (CheckHeadMove 0)
FlameBorrow = $05C8         ; SubtractFlameOnes: 1 when the ones digit borrowed, SubtractFlameTens subtracts it
PassLetter1X = $05C9        ; object type 5 (letter 1 of the "pass" shown when a stage is cleared): X $68 from SpawnStageClearObject (also the record X), copied to ObjDispX
PassLetter1Y = $05CA        ; object type 5: Y, $10 from SpawnStageClearObject (also the record Y), then from the list at $BB84; copied to ObjDispY
PassLetter1Step = $05CB     ; object type 5: index into the lists at $BB84 (Y) and $BBC3 (frames), 0 from SpawnStageClearObject, + 1 per step to the $FF; at step 1 the next letter is spawned
PassLetter2X = $05CC        ; object type 6 (letter 2 of "pass"): X $78 from SpawnPassLetter2, copied to ObjDispX
PassLetter2Y = $05CD        ; object type 6: Y, $10 from SpawnPassLetter2, then from the list at $BB84; copied to ObjDispY
PassLetter2Step = $05CE     ; object type 6: index into the lists at $BB84 (Y) and $BBC3 (frames), 0 from SpawnPassLetter2, + 1 per step to the $FF; at step 2 the next letter is spawned
PassLetter3X = $05CF        ; object type 7 (letter 3 of "pass"): X $88 from SpawnPassLetter3, copied to ObjDispX
PassLetter3Y = $05D0        ; object type 7: Y, $10 from SpawnPassLetter3, then from the list at $BB84; copied to ObjDispY
PassLetter3Step = $05D1     ; object type 7: index into the lists at $BB84 (Y) and $BBC3 (frames), 0 from SpawnPassLetter3, + 1 per step to the $FF; at step 3 the next letter is spawned
PassLetter4X = $05D2        ; object type 8 (letter 4 of "pass"): X $98 from SpawnPassLetter4, copied to ObjDispX
PassLetter4Y = $05D3        ; object type 8: Y, $10 from SpawnPassLetter4, then from the list at $BB84; copied to ObjDispY
PassLetter4Step = $05D4     ; object type 8: index into the lists at $BB84 (Y) and $BBC3 (frames), 0 from SpawnPassLetter4, + 1 per step to the $FF (then state $40)
StageTens = $05D5           ; DrawStageNumber / DrawStageTitleNumber: (stage + 1) / 10, digit tile index
StageOnes = $05D6           ; (stage + 1) mod 10
ObjType = $0600             ; n=0: object type per slot (EVTType is $0800 here and holds the dragon's directions), $FF = free (SpawnObject, ClearObject, InitObject record byte 0, EVTCVTFun); 4-slot object table at $0600+n*4 (4 bytes, to $0603)
ObjAction = $0604           ; n=1: EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (4 bytes, to $0607)
ObjAnimSet = $0608          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (4 bytes, to $060B)
ObjYLo = $0610              ; n=4: EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (4 bytes, to $0613)
ObjYHi = $0614              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (4 bytes, to $0617)
ObjXLo = $061C              ; n=7: EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (4 bytes, to $061F)
ObjXHi = $0620              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (4 bytes, to $0623)
ObjDispY = $0624            ; n=9: EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (4 bytes, to $0627)
ObjDispX = $0628            ; n=10: EVTDispX: screen X = position minus camera (DrawObjects) (4 bytes, to $062B)
ObjFrame = $062C            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (4 bytes, to $062F)
ObjFlags = $0630            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (4 bytes, to $0633)
ObjAnimTick = $0634         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (4 bytes, to $0637)
ObjAnimTicks = $0638        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (4 bytes, to $063B)
ObjAnimFrame = $063C        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (4 bytes, to $063F)
ObjAnimFrames = $0640       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (4 bytes, to $0643)
ObjSpeedYFrac = $0644       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (4 bytes, to $0647)
ObjSpeedYLo = $0648         ; n=18: Y speed, whole pixels (4 bytes, to $064B)
ObjSpeedYHi = $064C         ; n=19: Y speed, sign byte ($FF when negative) (4 bytes, to $064F)
ObjSpeedXFrac = $0650       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (4 bytes, to $0653)
ObjSpeedXLo = $0654         ; n=21: X speed, whole pixels (4 bytes, to $0657)
ObjSpeedXHi = $0658         ; n=22: X speed, sign byte (4 bytes, to $065B)
ObjConvert = $065C          ; n=23: EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (4 bytes, to $065F)
ObjParent = $0660           ; n=24: EVTParent: slot of the spawning object ($16 in InitObject) (4 bytes, to $0663)
ObjMoveMask = $0664         ; n=25: EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0; bit 7: DrawObjects takes ObjDispY/X as set by the handler (no camera subtraction) (4 bytes, to $0667)
ObjAngle = $0668            ; n=26: EVTAngle: InitObject byte 3 (4 bytes, to $066B)
ObjHealth = $066C           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (4 bytes, to $066F)
ObjDamage = $0670           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (4 bytes, to $0673)
ObjHitClass = $0674         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (4 bytes, to $0677)
ObjHitBy = $0678            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (4 bytes, to $067B)
ObjAnimListLo = $0680       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (4 bytes, to $0683)
ObjAnimListHi = $0684       ; n=33: high byte of the same (4 bytes, to $0687)
ObjHandlerLo = $0688        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (4 bytes, to $068B)
ObjHandlerHi = $068C        ; n=35: high byte of the same (4 bytes, to $068F)
ObjHitTop = $0698           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (4 bytes, to $069B)
ObjHitLeft = $069C          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (4 bytes, to $069F)
ObjHitBottom = $06A0        ; n=40: hitbox extent below the position (4 bytes, to $06A3)
ObjHitRight = $06A4         ; n=41: hitbox extent right of the position (4 bytes, to $06A7)
ObjProBank = $06A8          ; n=42: EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (4 bytes, to $06AB)
ObjFrameBank = $06AC        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (4 bytes, to $06AF)
ObjSpriteAttr = $06B0       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (4 bytes, to $06B3)
ObjInitByte15 = $06B4       ; n=45: InitObject record byte 15, stored only (4 bytes, to $06B7)
ObjAccelYFrac = $06D0       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (4 bytes, to $06D3)
ObjAccelYLo = $06D4         ; n=53 (4 bytes, to $06D7)
ObjAccelYHi = $06D8         ; n=54 (4 bytes, to $06DB)
ObjAccelXFrac = $06DC       ; n=55: X acceleration, MoveObjectX (4 bytes, to $06DF)
ObjAccelXLo = $06E0         ; n=56 (4 bytes, to $06E3)
ObjAccelXHi = $06E4         ; n=57 (4 bytes, to $06E7)
ObjHitTop2 = $06E8          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (4 bytes, to $06EB)
ObjHitLeft2 = $06EC         ; n=59 (4 bytes, to $06EF)
ObjHitBottom2 = $06F0       ; n=60 (4 bytes, to $06F3)
ObjHitRight2 = $06F4        ; n=61 (4 bytes, to $06F7)
ObjClearMark = $06F8        ; n=62: set to $FF by ClearObject (4 bytes, to $06FB)
SndMuteRequest = $0700      ; compared with SndMuteFlag only in never-run code at $8158 (JSR ApplySoundMute when they differ); no write besides the RAM clear
SndNoteTimer = $0701        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0706)
SndChanSound = $0707        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $070C)
SndChanTempo = $070D        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0712)
SndChanFlags = $0713        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0718)
SndLoopCount = $0719        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $071E)
SndStreamLo = $0725         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $072A)
SndStreamHi = $072B         ; per channel: stream position high byte (6 bytes, to $0730)
SndLoopStartLo = $0731      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0736)
SndLoopStartHi = $0737      ; per channel: $FB loop point high byte (6 bytes, to $073C)
SndReturnLo = $0749         ; per channel: return address low byte of a $FD call (6 bytes, to $074E)
SndReturnHi = $074F         ; per channel: return address high byte of a $FD call (6 bytes, to $0754)
SndPeriodHiLast = $0755     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0757)
SndCurChannel = $0758       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $075B       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $075C)
SndCurRegOffset = $075D     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $075E         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0761        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0763)
SndTriangleTick = $0764     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0767         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0768)
SndMuteFlag = $0769         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $076A     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $076D      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $076F)
SndFrameDivCount = $0770    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0772         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0777)
SndSweepCh4 = $077A         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0784    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0786     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0788)
SndTriLinear = $0789        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $078A       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $078B           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $078D)
SndTranspose = $078E        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0790)
SndNotePeriodLo = $0791     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0793)
SndNotePeriodHi = $0794     ; per channel: note period high byte (3 bytes, to $0796)
SndVolEnvelope = $0797      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0798)
SndVolEnvDelay = $0799      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $079A)
SndVolEnvStep = $079B       ; squares: position in the volume envelope (2 bytes, to $079C)
SndVolEnvLoopCount = $079D  ; squares: repeats done of an envelope $FE loop (2 bytes, to $079E)
SndVolEnvLoopStep = $079F   ; squares: envelope loop start ($FD mark) (2 bytes, to $07A0)
SndReleaseTime = $07A1      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $07A2)
SndReleaseFraction = $07A3  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $07A4)
SndFadeRate = $07A5         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $07A6)
SndFadeTimer = $07A7        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $07A8)
SndPeriodLoLast = $07A9     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $07AA)
SndPitchEnvDelaySet = $07AB ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $07AC)
SndPitchEnvDelay = $07AD    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $07AE)
SndPitchEnvScale = $07AF    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $07B0)
SndPitchEnvelope = $07B1    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $07B2)
SndPitchEnvStep = $07B3     ; squares: position in the pitch envelope (2 bytes, to $07B4)
SndPitchEnvLoopStep = $07B5 ; squares: pitch envelope loop start (2 bytes, to $07B6)
SndPitchEnvLoopCount = $07B7; squares: repeats done of a pitch envelope loop (2 bytes, to $07B8)
SndAltDuty = $07B9          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $07BA)
SndEchoMode = $07BB         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $07BC)
SndPeriodHistIndex = $07BD  ; squares: next slot (0-3) of the period history ring (2 bytes, to $07BE)
SndVolumeDrop = $07BF       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $07C0)
SndPeriodHistLo = $07C1     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $07C8)
SndPeriodHistHi = $07C9     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $07CC)
SndRequest = $07CD          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
DirListPrev = $07FF         ; $07FF,X / $07FF,Y: the entry before X/Y of the direction list at EVTType (ExtendDirectionList repeats the tail's direction, SetSegmentTiles takes the tail tile from it)
SegmentDirs = $0801         ; segment directions 1-18 after the head's at EVTType ($0800): 0 left, 1 right, 2 up, 3 down, ended by $FF (InitDragon 5 entries, ShiftSegmentDirections, ExtendDirectionList) (19 bytes, to $0813)
FlameList = $08F0           ; flame positions (X, Y pairs) ended by $FF: InitDragon/ClearFlameList $FF, AddFlamePosition appends; CheckHeadMove, CheckPosOnFlame; the flame object takes the first pair (3 bytes, to $08F2)
TailTileSlot = $08FF        ; SetSegmentTiles: STA $08FF,X writes the tail tile ($5F + direction) one before the list end
SegmentTiles = $0900        ; tile of each segment, head first ($55 + direction), tail $5F + direction, ended by $FF (InitDragon, SetSegmentTiles); NmiDrawDragon writes them (20 bytes, to $0913)
TailPosPrev = $09FE         ; $09FE,Y / $09FF,Y: X, Y of the segment before the list end (CalcTailScreenAddr, AppendSegment) (2 bytes, to $09FF)
SegmentPos = $0A00          ; X, Y per segment, head first (19 at most), ended by $FF: InitDragon, ShiftSegmentPositions (head +-8), AppendSegment; SetSegmentTiles reads two pairs ahead of the segment (40 bytes, to $0A27)
SegmentPpuAddr = $0B00      ; PPU address (high, low) pairs: +0 the old tail (CalcTailScreenAddr, blanked by NmiDrawDragon), +2 on one per segment (CalcSegmentScreenAddrs) (40 bytes, to $0B27)
WallCellX = $0E00           ; X of each 8x8 cell of the wall blocks (4 per block, at most 48 blocks in the stage lists), ended by $FF (LoadWallBlocks); CheckHeadMove, CheckPosOnWall (193 bytes, to $0EC0)
WallCellY = $0F00           ; Y of the same cells, ended by $FF (193 bytes, to $0FC0)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
