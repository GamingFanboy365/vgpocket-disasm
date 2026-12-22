; RAM names of Flying Fish, from data/ram/g38_flying_fish.txt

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
PlayerX = $056F             ; SpawnPlayer $7C; the player handler ($A041) moves it 3 per frame with Left/Right inside $0A-$E8; ApplyPlayerPos copies it to the object X; other handlers read it
PlayerY = $0570             ; SpawnPlayer $A8; jump: -8 per frame up to $20 ($A0A1), MovePlayerDown +8 back to $A8, +1 per frame when falling after a bad catch ($A0C6); ApplyPlayerPos copies it to the object Y
PlayerJumpState = $0571     ; 0 on the ground, 1 rising (A button, $A096), 2 coming down (MovePlayerDown, $A0C6); $A0F2 0 on landing
LaunchRecordStride = $0572  ; UpdateLaunchRecords: 8, added to Y after each record
LaunchRecordsEnd = $0573    ; UpdateLaunchRecords: $20, loop ends when Y reaches it (4 records)
CatchState = $0574          ; 0 free, 1 fish caught (CheckPlayerCatch, partner low nibble 3; player waits CatchPause then comes down), 2 hit by a bad object (low nibble 4: player falls) or all levels done (State42); also the player's action; State41 0
PlayStarted = $0575         ; $A4CC 1 after the $60-frame ready banner (QueueReadyEndBlock); the player handler and State42 wait for it; SpawnObjectType9 0
HandlerTimer = $0576        ; frame counter shared by the type 9 / sign handlers ($A4A3 to $A0, $A4CC to $60, $A524 to $B0, $A58A to $C0), cleared when each count ends
RoundEndStep = $0578        ; 0 playing; 1 time up (UpdateTimeCounter at 999 via $ADFF) or player lost ($A0DB); 2 / 3 set by the leaving object ($A58A); the stage objects' handlers and State42 step on it; State41 0
ScoreDigits = $0579         ; decimal score digits ones, tens, hundreds (CheckPlayerCatch +1 with carry, held at 999 by $A7B9); DrawScore; State40 0 (3 bytes, to $057B)
CatchDigits = $057C         ; catches this round: ones, tens (CheckPlayerCatch +1); the catch counter object shows them as frame ($A654/$A6A7); $ADFF compares the tens with CatchTarget; State41 0 (2 bytes, to $057D)
LivesLost = $057E           ; $A0DB / $ADFF INC (EraseLifeIcon by it); 4 or more ends the game (State42, $A4FC); State40 0
TimeFrameCounter = $057F    ; UpdateTimeCounter: INC, every $60 frames the time digits count
TimeDigits = $0580          ; round time digits ones, tens, hundreds counted up by UpdateTimeCounter (round over at 999); InitLevelTime sets them from the level table (hundreds 9); DrawTimeDigits (3 bytes, to $0582)
BandScrollX = $0583         ; IRQ split handlers after JmpIRQFunPtr: X scroll of three screen bands, +1, +2, +3 per frame, written to PPUSCROLL; State40 0 (3 bytes, to $0585)
Level = $0586               ; State40 0, $ADFF INC after a cleared round, State42 at 7 shows QueueAllLevelsBanner and restarts at 0; InitLevelTime, QueueLevelBlock and the type 6 handler ($A360, table $A906) index by it
CatchTarget = $0587         ; InitLevelTime from the level table; $ADFF: fewer catches (CatchDigits tens) than it loses a life
CatchPause = $0588          ; CheckPlayerCatch 8 on a catch; the player handler waits ($A034 DEC) before coming down
GameOverShown = $0589       ; $A524 1 after the game-over sign has shown $B0 frames; State42 then goes back to state $40; State40 0
LaunchRecords = $058A       ; four 8-byte launch records (UpdateLaunchRecords walks Y 0-$18): +0 state (2 launched, 1 done), +1 X ($0A-$E7), +2 Y ($58-$97), +3 Y speed high ($F9-$FC), +4 timer ($20-$4F, DEC until relaunch), +5 Y acceleration (GetLaunchGravity), +6 object action (to $093B), +7 started flag; read by the type 3-6 handlers ($A1A7, $A23F, $A2C8, $A360) and SpawnObjectType3-6 (32 bytes, to $05A9)
ObjType = $0800             ; object type per slot (EVTType is slot 0), $FF = free slot (SpawnObject); n=0 of the 21-slot object table (21 bytes, to $0814)
ObjAction = $0815           ; n=1: EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) (21 slots) (21 bytes, to $0829)
ObjAnimSet = $082A          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (21 slots) (21 bytes, to $083E)
ObjYFrac = $083F            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (21 slots) (21 bytes, to $0853)
ObjYLo = $0854              ; n=4: EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) (21 slots) (21 bytes, to $0868)
ObjYHi = $0869              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) (21 slots) (21 bytes, to $087D)
ObjXFrac = $087E            ; n=6: X position fraction, MoveObjectX (21 slots) (21 bytes, to $0892)
ObjXLo = $0893              ; n=7: EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) (21 slots) (21 bytes, to $08A7)
ObjXHi = $08A8              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects (21 slots) (21 bytes, to $08BC)
ObjDispY = $08BD            ; n=9: EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer (21 slots) (21 bytes, to $08D1)
ObjDispX = $08D2            ; n=10: EVTDispX: screen X = position minus camera (DrawObjects) (21 slots) (21 bytes, to $08E6)
ObjFrame = $08E7            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it (21 slots) (21 bytes, to $08FB)
ObjFlags = $08FC            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects (21 slots) (21 bytes, to $0910)
ObjAnimTick = $0911         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks (21 slots) (21 bytes, to $0925)
ObjAnimTicks = $0926        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) (21 slots) (21 bytes, to $093A)
ObjAnimFrame = $093B        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames (21 slots) (21 bytes, to $094F)
ObjAnimFrames = $0950       ; n=16: length of the animation list, from the animation header (EVTCVTFun) (21 slots) (21 bytes, to $0964)
ObjSpeedYFrac = $0965       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) (21 slots) (21 bytes, to $0979)
ObjSpeedYLo = $097A         ; n=18: Y speed, whole pixels (21 slots) (21 bytes, to $098E)
ObjSpeedYHi = $098F         ; n=19: Y speed, sign byte ($FF when negative) (21 slots) (21 bytes, to $09A3)
ObjSpeedXFrac = $09A4       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) (21 slots) (21 bytes, to $09B8)
ObjSpeedXLo = $09B9         ; n=21: X speed, whole pixels (21 slots) (21 bytes, to $09CD)
ObjSpeedXHi = $09CE         ; n=22: X speed, sign byte (21 slots) (21 bytes, to $09E2)
ObjConvert = $09E3          ; n=23: EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation (21 slots) (21 bytes, to $09F7)
ObjParent = $09F8           ; n=24: EVTParent: slot of the spawning object ($16 in InitObject) (21 slots) (21 bytes, to $0A0C)
ObjMoveMask = $0A0D         ; n=25: EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0 (21 slots) (21 bytes, to $0A21)
ObjAngle = $0A22            ; n=26: EVTAngle: InitObject byte 3 (21 slots) (21 bytes, to $0A36)
ObjHealth = $0A37           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable (21 slots) (21 bytes, to $0A4B)
ObjDamage = $0A4C           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit (21 slots) (21 bytes, to $0A60)
ObjHitClass = $0A61         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 (21 slots) (21 bytes, to $0A75)
ObjHitBy = $0A76            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 (21 slots) (21 bytes, to $0A8A)
ObjAnimListLo = $0AA0       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) (21 slots) (21 bytes, to $0AB4)
ObjAnimListHi = $0AB5       ; n=33: high byte of the same (21 slots) (21 bytes, to $0AC9)
ObjHandlerLo = $0ACA        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there (21 slots) (21 bytes, to $0ADE)
ObjHandlerHi = $0ADF        ; n=35: high byte of the same (21 slots) (21 bytes, to $0AF3)
ObjDataPtrLo = $0AF4        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by never-run library code next to the hit tests ($F0C8 in Free Throws: byte at offset from the hitbox sizes -> $0E) (21 slots) (21 bytes, to $0B08)
ObjDataPtrHi = $0B09        ; n=37: high byte of the same (21 slots) (21 bytes, to $0B1D)
ObjHitTop = $0B1E           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX (21 slots) (21 bytes, to $0B32)
ObjHitLeft = $0B33          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) (21 slots) (21 bytes, to $0B47)
ObjHitBottom = $0B48        ; n=40: hitbox extent below the position (21 slots) (21 bytes, to $0B5C)
ObjHitRight = $0B5D         ; n=41: hitbox extent right of the position (21 slots) (21 bytes, to $0B71)
ObjProBank = $0B72          ; n=42: EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun (21 slots) (21 bytes, to $0B86)
ObjFrameBank = $0B87        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) (21 slots) (21 bytes, to $0B9B)
ObjSpriteAttr = $0B9C       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects (21 slots) (21 bytes, to $0BB0)
ObjInitByte15 = $0BB1       ; n=45: InitObject record byte 15, stored only (21 slots) (21 bytes, to $0BC5)
ObjStepYLo = $0BDB          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY (21 slots) (21 bytes, to $0BEF)
ObjStepYHi = $0BF0          ; n=48: high byte of the same (21 slots) (21 bytes, to $0C04)
ObjStepXLo = $0C1A          ; n=50: this frame's X step, MoveObjectX (21 slots) (21 bytes, to $0C2E)
ObjStepXHi = $0C2F          ; n=51: high byte of the same (21 slots) (21 bytes, to $0C43)
ObjAccelYFrac = $0C44       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 (21 slots) (21 bytes, to $0C58)
ObjAccelYLo = $0C59         ; n=53 (21 slots) (21 bytes, to $0C6D)
ObjAccelYHi = $0C6E         ; n=54 (21 slots) (21 bytes, to $0C82)
ObjAccelXFrac = $0C83       ; n=55: X acceleration, MoveObjectX (21 slots) (21 bytes, to $0C97)
ObjAccelXLo = $0C98         ; n=56 (21 slots) (21 bytes, to $0CAC)
ObjAccelXHi = $0CAD         ; n=57 (21 slots) (21 bytes, to $0CC1)
ObjHitTop2 = $0CC2          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) (21 slots) (21 bytes, to $0CD6)
ObjHitLeft2 = $0CD7         ; n=59 (21 slots) (21 bytes, to $0CEB)
ObjHitBottom2 = $0CEC       ; n=60 (21 slots) (21 bytes, to $0D00)
ObjHitRight2 = $0D01        ; n=61 (21 slots) (21 bytes, to $0D15)
ObjClearMark = $0D16        ; n=62: set to $FF by ClearObject (21 slots) (21 bytes, to $0D2A)
MapObjectIndex = $0D40      ; SpawnMapListObjects: index of the next 16-byte object record of the map; LoadMap 0
MapObjectIndexHi = $0D41    ; cleared by LoadMap next to MapObjectIndex, not read
SpawnType = $0D42           ; record byte 0 -> EVTType (InitObject)
SpawnAction = $0D43         ; byte 1 -> EVTAction / ObjAction
SpawnAnimSet = $0D44        ; byte 2 -> ObjAnimSet
SpawnAngle = $0D45          ; byte 3 -> EVTAngle / ObjAngle
SpawnY = $0D46              ; byte 4 -> EVTYPosiL; DrawObjects puts the screen Y here for DrawObjectSprites
SpawnYHi = $0D47            ; byte 5 -> ObjYHi
SpawnX = $0D48              ; byte 6 -> EVTXPosiL; DrawObjects puts the screen X here for DrawObjectSprites
SpawnXHi = $0D49            ; byte 7 -> ObjXHi
SpawnHitClass = $0D4A       ; byte 8 -> ObjHitClass
SpawnFlags = $0D4B          ; byte 9 -> ObjFlags; DrawObjects puts the object's ObjFlags here (sprite flip bits for DrawObjectSprites)
SpawnHealth = $0D4C         ; byte 10 -> ObjHealth
SpawnDamage = $0D4D         ; byte 11 -> ObjDamage
SpawnProBank = $0D4E        ; byte 12 -> EVTPROBank / ObjProBank
SpawnFrameBank = $0D4F      ; byte 13 -> ObjFrameBank
SpawnSpriteAttr = $0D50     ; byte 14 -> ObjSpriteAttr; DrawObjects puts the object's ObjSpriteAttr here for DrawObjectSprites
SpawnByte15 = $0D51         ; byte 15 -> ObjInitByte15
SndMuteRequest = $0D52      ; sound driver: compared with SndMuteFlag only in never-run code (JSR ApplySoundMute when they differ); no write besides the RAM clear
SndNoteTimer = $0D53        ; sound driver: per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0D58)
SndChanSound = $0D59        ; sound driver: per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $A0 clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $0D5E)
SndChanTempo = $0D5F        ; sound driver: per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0D64)
SndChanFlags = $0D65        ; sound driver: per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $9F call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0D6A)
SndLoopCount = $0D6B        ; sound driver: per channel: repeats done for $A0 n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $0D70)
SndStreamLo = $0D77         ; sound driver: per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $92 by UpdateSoundChannel) (6 bytes, to $0D7C)
SndStreamHi = $0D7D         ; sound driver: per channel: stream position high byte (6 bytes, to $0D82)
SndLoopStartLo = $0D83      ; sound driver: per channel: $9D loop point low byte, restored by $A0 n (6 bytes, to $0D88)
SndLoopStartHi = $0D89      ; sound driver: per channel: $9D loop point high byte (6 bytes, to $0D8E)
SndReturnLo = $0D9B         ; sound driver: per channel: return address low byte of a $9F call (6 bytes, to $0DA0)
SndReturnHi = $0DA1         ; sound driver: per channel: return address high byte of a $9F call (6 bytes, to $0DA6)
SndPeriodHiLast = $0DA7     ; sound driver: per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $9A from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0DAB/$0DAC) (3 bytes, to $0DA9)
SndCurChannel = $0DAA       ; sound driver: channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $0DAD       ; sound driver: squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $0DAE)
SndCurRegOffset = $0DAF     ; sound driver: APU register offset of the channel being updated (UpdateSoundChannels from the; read by the stop handler
SndCurSound = $0DB0         ; sound driver: sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0DB3        ; sound driver: per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and $821D (3 bytes, to $0DB5)
SndTriangleTick = $0DB6     ; sound driver: cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0DB9         ; sound driver: squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0DBA)
SndMuteFlag = $0DBB         ; sound driver: nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $0DBC     ; sound driver: cleared by StopAllSound; compared with SndFrameDivCount only in never-run code
SndVolumeLimit = $0DBF      ; sound driver: per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $9C command, $D command (= SndNoteLevel) (3 bytes, to $0DC1)
SndFrameDivCount = $0DC2    ; sound driver: counted up to SndFrameDivider in never-run code
SndChanMode = $0DC4         ; sound driver: per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0DC9)
SndSweepCh4 = $0DCC         ; sound driver: sweep byte of channel 4 kept (format-1 data); written only
SndDrumKitOffset = $0DD6    ; sound driver: $E command: 3, $0F or $1B; added to the drum number for DMC kit notes
SndPeriodOffset = $0DD8     ; sound driver: per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0DDA)
SndTriLinear = $0DDB        ; sound driver: last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames
SndStoppedReg = $0DDC       ; sound driver: register offset stored by the stop handler; written only
SndOctave = $0DDD           ; sound driver: per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 (3 bytes, to $0DDF)
SndTranspose = $0DE0        ; sound driver: per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command (3 bytes, to $0DE2)
SndNotePeriodLo = $0DE3     ; sound driver: per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0DE5)
SndNotePeriodHi = $0DE6     ; sound driver: per channel: note period high byte (3 bytes, to $0DE8)
SndVolEnvelope = $0DE9      ; sound driver: squares: volume envelope number, bit 7 = none; from the $D command (2 bytes, to $0DEA)
SndVolEnvDelay = $0DEB      ; sound driver: squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $0DEC)
SndVolEnvStep = $0DED       ; sound driver: squares: position in the volume envelope (2 bytes, to $0DEE)
SndVolEnvLoopCount = $0DEF  ; sound driver: squares: repeats done of an envelope $A0 loop (2 bytes, to $0DF0)
SndVolEnvLoopStep = $0DF1   ; sound driver: squares: envelope loop start ($9F mark) (2 bytes, to $0DF2)
SndReleaseTime = $0DF3      ; sound driver: squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $0DF4)
SndReleaseFraction = $0DF5  ; sound driver: squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $0DF6)
SndFadeRate = $0DF7         ; sound driver: squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $0DF8)
SndFadeTimer = $0DF9        ; sound driver: squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $0DFA)
SndPeriodLoLast = $0DFB     ; sound driver: squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $0DFC)
SndPitchEnvDelaySet = $0DFD ; sound driver: squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0DFE)
SndPitchEnvDelay = $0DFF    ; sound driver: squares: frames until the next pitch envelope step, $A1 = ended (UpdatePitchEnvelope) (2 bytes, to $0E00)
SndPitchEnvScale = $0E01    ; sound driver: squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0E02)
SndPitchEnvelope = $0E03    ; sound driver: squares: pitch envelope number, UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0E04)
SndPitchEnvStep = $0E05     ; sound driver: squares: position in the pitch envelope (2 bytes, to $0E06)
SndPitchEnvLoopStep = $0E07 ; sound driver: squares: pitch envelope loop start (2 bytes, to $0E08)
SndPitchEnvLoopCount = $0E09; sound driver: squares: repeats done of a pitch envelope loop (2 bytes, to $0E0A)
SndAltDuty = $0E0B          ; sound driver: squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $0E0C)
SndEchoMode = $0E0D         ; sound driver: squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $0E0E)
SndPeriodHistIndex = $0E0F  ; sound driver: squares: next slot (0-3) of the period history ring (2 bytes, to $0E10)
SndVolumeDrop = $0E11       ; sound driver: squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start (2 bytes, to $0E12)
SndPeriodHistLo = $0E13     ; sound driver: period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo (8 bytes, to $0E1A)
SndPeriodHistHi = $0E1B     ; sound driver: period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $0E1F-$0E22) (4 bytes, to $0E1E)
SndRequest = $0E1F          ; sound driver: sound request written by the game: $A1 none, $A0 stop all, else request number (UpdateSound, StartRequestedSound)
PowerSwitchState = $0FF0    ; sound driver: CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; sound driver: CheckPowerSwitch: frames the button is held, up to $A1; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; sound driver: UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; sound driver: compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; sound driver: UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; sound driver: cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
