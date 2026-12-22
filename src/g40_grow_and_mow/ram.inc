; RAM names of Grow and Mow, from data/ram/g40_grow_and_mow.txt

JumpTablePtr = $10          ; JumpTableA pulls the caller's return address here and reads the .word table after the JSR through it (LDA ($10),Y); the never-run map code also counts metatiles in $10 (2 bytes, to $0011)
JumpTarget = $12            ; JumpTableA: the table entry chosen by A, then JMP ($0012); the never-run map lookup code reuses $12/$13 as a Y position (2 bytes, to $0013)
ProbeX = $14                ; SetProbeAtVerticalEdge/CornerAhead/CornerBehind: X of the test point (low, high; Y in $12/$13), GetMapTileAtProbe reads it; LoadPointerFromTable also uses it as its table pointer (LoadLevelLawn, DrawLevelBlocks) (2 bytes, to $0015)
CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject/InitObject where present; also borrowed as a scratch index by the map routines (MapMetatileOffset, GetMapMetatile)
ScreenOffset = $17          ; DrawNametable/CopyScreenAttribute: screen number added to StageFirstScreen (0/1 from DrawNametablesLayoutN); MapScreenIndex reuses it as the map screen index
IrqPpuAddrHi = $1C          ; the IRQ hook (JmpIRQFunPtr's handler) writes it to PPUADDR first, then IrqPpuAddrLo
IrqPpuAddrLo = $1D          ; IRQ hook: second PPUADDR write
IrqPPUCTRL = $20            ; IRQ hook: written to PPUCTRL after the split
IrqPPUMASK = $21            ; IRQ hook: written to PPUMASK after the split
IrqScrollX = $22            ; IRQ hook: first PPUSCROLL write
IrqScrollY = $23            ; IRQ hook: second PPUSCROLL write
FrameCounterMid = $27       ; middle byte of the 24-bit FrameCounter: NMIAPPFun adds the carry
FrameCounterHi = $28        ; high byte of the 24-bit FrameCounter
NmiClearedBytes = $29       ; NMIAPPFun stores 0 in all three at every NMI; no instruction reads them (3 bytes, to $002B)
OAMRotate = $38             ; OAM offset of the next sprite: the sprite drawer writes each sprite at it and adds $C4, ClrACTFun adds $4C each frame (sprite rotation against flicker)
NmiSavedSP = $39            ; NmiVramBurst and the column upload save the stack pointer here (TSX/STX) before pulling the strip from the stack page, TXS after
IRQFunPtrHi = $3B           ; high byte of IRQFunPtr (ProMain)
NMIFunPtrHi = $3D           ; high byte of NMIFunPtr (ProMain)
PauseState = $3F            ; HandlePause: Start toggles it ($00/$FF); while nonzero the objects are drawn but not run; some games store $80 in it
StageLayout = $4A           ; stage record byte 0 (LoadStage): DrawStageNametables picks the nametable layout from bits 0-1
StageGfxBits = $4B          ; record byte 1: ORed into Reg2010_Shadow / $2010 by LoadStage
StageChrBank0 = $4C         ; record byte 4: plus LaunchChrBase, to ChrBank0000
StageChrBank1 = $4D         ; record byte 5: plus LaunchChrBase, to ChrBank0800
StageFirstScreen = $4E      ; record bytes 8-9: number of the stage's first 1 KB screen; DrawNametable, QueueScreenBlock and CopyScreenAttribute add it to the screen offset (2 bytes, to $004F)
StagePalettePtr = $50       ; record bytes 10-11: palette data LoadStage copies to PaletteBuffer (2 bytes, to $0051)
StageNumber = $52           ; LoadStageNumber stores A; LoadStage indexes the stage record table with it
StageChrHiBits = $53        ; record byte 6: ORed into Reg2018_Shadow / $2018
StageRecordByte7 = $54      ; record byte 7, stored only
StageStartNametable = $55   ; LoadStageNumber 0; LoadStage puts bits 0-1 in PPUCTRL_Shadow
StageRecordByte3 = $56      ; record byte 3, stored only
StageRecordByte2 = $57      ; record byte 2, stored only
StageStartScrollY = $58     ; set by the game before LoadStage, copied to ScrollY
StageStartScrollX = $59     ; set by the game before LoadStage, copied to ScrollX
MapNumber = $5C             ; set by the game (LoadStageNumber's map entry); LoadMap indexes the map table with it
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapRowOffset/MapScreenIndex multiply the row by it)
MapHeaderWord78 = $78       ; LoadMap header word, read only by the second-map block lookup ((ptr),Y) (2 bytes, to $0079)
MapHeaderWord7C = $7C       ; LoadMap header word, added as a table base by the second-map block lookup (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, the scroll update to the camera Y
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X; LimitMapScrollX clips it
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them
MapBank = $81               ; LoadMap record byte 0: bank of the map data, mapped at $8000 for the map routines
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (the scroll update runs only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; bit 4 row and bit 5 column strip ready for the NMI upload; LoadStage/LoadMap 0
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip, read by NmiVramBurst (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip, read by the column upload in the NMI (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): the scroll update adds MapSpeedY; DrawObjects subtracts it (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) (2 bytes, to $008F)
SndStreamPtr = $92          ; pointer into the channel's data stream: UpdateSoundChannel copies SndStreamLo/Hi here, the command parsers read (ptr),Y (2 bytes, to $0093)
SndPtr = $94                ; driver scratch: envelope table pointer (StepVolumeEnvelope, pitch envelope), target of the JMP (ptr) dispatches, saved X/Y, ScalePitchStep factor (2 bytes, to $0095)
SndScratch = $96            ; driver scratch: X/Y saved by StartSoundTracks, 16-bit product of the note-time scaling, StorePeriodHistory fill count (2 bytes, to $0097)
SndTrackPtr = $98           ; StartSoundTracks: start of a track's data; its first byte (< $10) selects stream format 1 (2 bytes, to $0099)
SndHeaderPtr = $9A          ; StartSoundTracks: the sound's header from the sound pointer table, read (ptr),Y (2 bytes, to $009B)
SndTrackCount = $9C         ; StartSoundTracks: header byte 0 (tracks - 1), DEC per track
SndPeriod = $9E             ; timer period being built: note table (SetNotePeriod), pitch envelope add/subtract, period offset; written to the APU by WriteChannelPeriod (2 bytes, to $009F)
ReturnStub = $0100          ; ReturnToMenu copies its stub here (X loop) and JMPs to $0100 (the module builds no map strips there) (64 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40; SetMetatileAttribute, CopyScreenAttribute edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (Y = $F8 at +4k), the sprite drawing writes Y/tile/attribute/X at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; the upload DMAs it to $3F00): LoadStage/LoadMap put each colour pair at +x and +$80+x, the background colour also at +8/+$10/+$18; CopyPaletteBlock fills 4-byte groups (256 bytes, to $04FF)
Unused0500 = $0500          ; State30 0 (Leap's map wrap flags byte), nothing reads it
SpeedYEighth = $0550        ; library code after SilenceSquare1 (not run): -ObjSpeedY of object 0 / 8 is stored here, the old value copied to $054F
Sq1RegCopy = $0556          ; SilenceSquare1 stores $30, $7F, 0, 0 to SQ1_VOL/SWEEP/LO/HI and here; never read (4 bytes, to $0559)
MowerRow = $056F            ; grid row of the mower: StartStepUp DEC, StartStepDown INC; SpawnMower $0A
TargetRow = $0570           ; row of the cell the pad points at: copy of MowerRow, +/- 1 by Up/Down, then MowTargetCell
MowerColumn = $0571         ; grid column of the mower: StartStepLeft DEC, StartStepRight INC; SpawnMower 8
TargetColumn = $0572        ; column of the cell the pad points at: copy of MowerColumn, +/- 1 by Left/Right
CellRow = $0573             ; argument row of MowOrRegrowCell (counted down while adding 16) and DrawLawnCell; DrawMessageBlock takes it as the low byte of the screen offset ($04)
CellColumn = $0574          ; argument column of MowOrRegrowCell and DrawLawnCell; DrawMessageBlock: high byte of the screen offset ($05)
CellOffset = $0575          ; MowOrRegrowCell: row * 16 + column (16-bit), added to $0600 for the cell pointer; cleared at the end (2 bytes, to $0576)
CellValue = $0577           ; MowOrRegrowCell: the cell's value (0 = blocked, 1 grass, 2 mown); the Set*Motion steps start a move only to a nonzero cell
StepProgress = $0578        ; frames into the mower's one-cell step: Start* 0, ContinueStep INC; at $0D the cell is mown and drawn, $0F (ResetLevelVars) = standing
StepDirection = $0579       ; direction of the step: 8 up, 4 down, 2 left, 1 right (StartStep*), tested by ContinueStep and the regrow object
Level = $057A               ; level number 1-10: State41 1, CheckLawnCleared INC; State43 ends the game at 10; indexes the lawn, block and settings tables
LevelOnes = $057B           ; level shown, ones digit (CheckLawnCleared counts 1-9, then 0 with LevelTens + 1); LoadLevelSettings draws it
LevelTens = $057C           ; level shown, tens digit
LawnCleared = $057D         ; CheckLawnCleared 1 when no grass cell is left; stops the clock, regrowth and lives loss; State43 goes to the next level
LawnScanOffset = $057E      ; CheckLawnCleared: offset of the cell being tested (16-bit, + $0600), up to $E2 (2 bytes, to $057F)
RegrowTimerLo = $0580       ; INC per frame to $F0, then RegrowTimerHi + 1
WaitCounter = $0581         ; frame counter: regrow flashing (to $20), DrawLevelBlocks block index (to LevelBlockCount), WaitThenRestartLevel/GoToTitle/ReturnToMenu (to $40)
Lives = $0582               ; State41 3, EndClock -1 when time runs out on an uncleared lawn; DrawLives
ClockOnes = $0583           ; time left, ones digit (LoadLevelSettings from the level table, RunClock counts down, DrawClock)
ClockTens = $0584           ; time left, tens digit
ClockHundreds = $0585       ; time left, hundreds digit
ClockFrames = $0586         ; RunClock: frames to the next second ($60)
LevelBlockCount = $0587     ; LoadLevelSettings: number of screen blocks DrawLevelBlocks draws for the level
RegrowTimerHi = $0588       ; counts $F0-frame periods up to RegrowDelay, then a new regrow spot is picked
RegrowRow = $0589           ; row where the grass grows back: random 1-13 (RandomRow1to13), RegrowCellInColumn walks it down to 13 and up to 4 looking for a mown cell
RegrowColumn = $058A        ; column where the grass grows back: random
RegrowFound = $058B         ; RegrowCellInColumn: 1 when it found a mown cell; then the regrow object is moved there
RegrowSearchUp = $058C      ; RegrowCellInColumn: 0 while searching down, 1 after restarting from RegrowStartRow upwards
RegrowArrived = $058D       ; 1 when the regrow object has landed; with RegrowFound the cell grows back when WaitCounter reaches $20; ResetLevelVars 0
RegrowStartRow = $058E      ; RegrowCellInColumn: the random first row, the upward search restarts there
MowMode = $058F             ; MowOrRegrowCell: 1 = mow (a 1 becomes 2 and scores a point), 0 = regrow (a 2 becomes 1); RegrowCellInColumn sets 0 then 1
CellTile = $0590            ; DrawLawnCell: screen offset low byte of the tile block to draw ($24 grown, 0 mown)
ScoreDigits = $0591         ; score, 5 decimal digits, highest first ($0595 ones): AddScore1(WithSound), AddScore100, SetScoreDigits, DrawScore (5 bytes, to $0595)
ClockEnded = $0596          ; EndClock 3 when the time is up; State43 then removes the objects and takes a life
RegrowDelay = $0597         ; LoadLevelSettings: periods between regrowths, from a table by Level
SavedAnimListHi = $0598     ; the mower's ObjAnimListHi kept while a temporary animation plays (with SavedAnimFlag)
SavedAnimListLo = $0599     ; the mower's ObjAnimListLo kept the same way
SavedAnimFlag = $059A       ; 1 when SavedAnimListHi/Lo hold a list to put back; then 0
LawnGrid = $0600            ; the lawn, 16 cells per row (row * 16 + column): LoadLevelLawn copies $E8 bytes of the level's grid here; 1 = grass, 2 = mown (MowOrRegrowCell), CheckLawnCleared looks for a 1; ProMain's RAM clear also runs over it (232 bytes, to $06E7)
ObjAnimSet = $0820          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 (16 bytes, to $082F)
ObjYFrac = $0830            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac (16 bytes, to $083F)
ObjYHi = $0850              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus the camera) (16 bytes, to $085F)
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
ObjDataPtrLo = $0A40        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by the library code next to the hit tests (GetObjectCollisionAt: LDA $0A40,Y, the pointer to the attribute map of the object found); nothing in the module writes it (16 bytes, to $0A4F)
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
SpawnListPos = $0C00        ; SpawnMapObjects: index of the next object record (INC after each spawn)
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
SndNoteTimer = $0C13        ; per channel (0-5): frames left of the note; StartSoundTracks 1, SetNoteLength = SndChanTempo * n, DEC by UpdateSoundChannel which reads the stream at 0 (6 bytes, to $0C18)
SndChanSound = $0C19        ; per channel: sound number playing, 0 = free; StartSoundTracks takes a channel only for a number not below it, cleared by StopAllSounds, the $FE request and EndSoundChannel; the channel register lookup tests +4 (channel 4 owns square 1) (6 bytes, to $0C1E)
SndChanTempo = $0C1F        ; per channel: frames per length unit (format-0 $D command, format-1 length nibble, instrument command); SetNoteLength multiplies it (6 bytes, to $0C24)
SndChanFlags = $0C25        ; per channel: bit 0 stream format 1 (StartSoundTracks), bits 1-2 release phase (CheckNoteRelease), bit 3 loop set, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit (6 bytes, to $0C2A)
SndLoopCount = $0C2B        ; per channel: repeats done of the $FE n command (INC, compared with n, cleared when done); StartSoundTracks 0 (6 bytes, to $0C30)
SndStreamLo = $0C37         ; per channel: stream position, low byte (StartSoundTracks from the header, SaveStreamPointer, ReadStreamPointer) (6 bytes, to $0C3C)
SndStreamHi = $0C3D         ; per channel: stream position, high byte (6 bytes, to $0C42)
SndLoopStartLo = $0C43      ; per channel: loop point of the $FB command, low byte; $FE n jumps back to it (6 bytes, to $0C48)
SndLoopStartHi = $0C49      ; per channel: loop point, high byte (6 bytes, to $0C4E)
SndReturnLo = $0C5B         ; per channel: return address of a $FD call, low byte (6 bytes, to $0C60)
SndReturnHi = $0C61         ; per channel: return address of a $FD call, high byte (6 bytes, to $0C66)
SndPeriodHiLast = $0C67     ; per channel: last byte written to the timer high register (WritePeriodRegisters; StartSoundTracks $F8), the period write skips it when unchanged; channels 4/5 index past it to +4/+5 (channel 3 never: +3 is SndCurChannel) (3 bytes, to $0C69)
SndCurChannel = $0C6A       ; channel being updated (UpdateSoundChannels STX); the driver reloads X from it after every call
SndChanVolume = $0C6D       ; squares: current volume (SetChannelVolume, envelope steps, fade DEC), written with the duty bits by ApplyChannelVolume; RestoreMusicChannel rewrites it (2 bytes, to $0C6E)
SndCurRegOffset = $0C6F     ; APU register offset of the channel being updated (UpdateSoundChannels, table 0/4/8/$C/0/$C); the effect-end handler uses it
SndCurSound = $0C70         ; sound number being started (StartSound's A; PlayDmcSample stores A - $35); StartSoundTracks indexes the header table with it
SndNoteLevel = $0C73        ; per channel: volume nibble of the note (format-1 note byte high nibble, instrument command low nibble); the triangle's entry +2 is its linear-counter setting, read by StartTriangleNote (3 bytes, to $0C75)
SndTriangleTick = $0C76     ; triangle: cleared by StartTriangleNote, INC each frame by UpdateSoundChannel; every 16th frame SndTriLinear drops by $40
SndChanDuty = $0C79         ; squares: duty/volume-mode bits ORed into the volume register (instrument command high nibble, format-1 data; channel 5 gets $30) (2 bytes, to $0C7A)
SndMuteFlag = $0C7B         ; nonzero: UpdateSoundChannel runs only sound $27 and RestoreMusicChannel writes volume $30; read only in this module
SndFrameDivider = $0C7C     ; cleared by StopAllSounds; the never-run library code skips one channel update every SndFrameDivider frames (counter +6)
SndVolumeLimit = $0C7F      ; per channel: subtracted from the volume by ApplyChannelVolume; StartSoundTracks 0, stream command $FA, instrument command (= SndNoteLevel) (3 bytes, to $0C81)
SndFrameDivCount = $0C82    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0C84         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty (SetAltDutyFlagFromBit0/1), bit 7 no volume envelope / triangle note without period; StartSoundTracks 0 (6 bytes, to $0C89)
SndSweepCh4 = $0C8C         ; sweep byte of channel 4 kept by the format-1 parser; written only
SndDrumKitOffset = $0C96    ; noise command $E: 3, $0F or $1B; PlayDrumNote adds it to the drum number for DMC kit notes
SndPeriodOffset = $0C98     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0C9A)
SndTriLinear = $0C9B        ; last triangle linear-counter value written (StartTriangleNote), lowered by $40 every 16 frames
SndStoppedReg = $0C9C       ; register offset stored by the end handler of the effect channels; written only
SndOctave = $0C9D           ; per channel: octave command (0-5), SetNotePeriod shifts the period right until 5 (3 bytes, to $0C9F)
SndTranspose = $0CA0        ; per channel: note offset added by SetNotePeriod (doubled, bit 7 = other table); StartSoundTracks 0 (3 bytes, to $0CA2)
SndNotePeriodLo = $0CA3     ; per channel: period of the note (SetNotePeriod), base of the pitch envelope (AddPitchStep/SubtractPitchStep), low byte (3 bytes, to $0CA5)
SndNotePeriodHi = $0CA6     ; per channel: period of the note, high byte (3 bytes, to $0CA8)
SndVolEnvelope = $0CA9      ; squares: volume envelope number (instrument command), bit 7 = none; StepVolumeEnvelope reads the envelope table with it (2 bytes, to $0CAA)
SndVolEnvDelay = $0CAB      ; squares: frames until the next envelope step (envelope byte high nibble), DEC each frame (2 bytes, to $0CAC)
SndVolEnvStep = $0CAD       ; squares: position in the volume envelope (2 bytes, to $0CAE)
SndVolEnvLoopCount = $0CAF  ; squares: repeats done of the envelope's $FE loop (2 bytes, to $0CB0)
SndVolEnvLoopStep = $0CB1   ; squares: envelope position of the $FD loop mark (2 bytes, to $0CB2)
SndReleaseTime = $0CB3      ; squares: note time at which CheckNoteRelease starts the release (SetNoteLength: scaled by SndReleaseFraction) (2 bytes, to $0CB4)
SndReleaseFraction = $0CB5  ; squares: release point in 16ths of the note (instrument command low nibble) (2 bytes, to $0CB6)
SndFadeRate = $0CB7         ; squares: frames per fade step (instrument command high nibble, at least 1), reloads SndFadeTimer (2 bytes, to $0CB8)
SndFadeTimer = $0CB9        ; squares: DEC each frame; at 0 SndVolumeDrop + 1 (or volume - 1 without envelope) (2 bytes, to $0CBA)
SndPeriodLoLast = $0CBB     ; squares: last byte written to the timer low register (WritePeriodRegisters), RestoreMusicChannel rewrites it (2 bytes, to $0CBC)
SndPitchEnvDelaySet = $0CBD ; squares: pitch envelope start delay, copied + 1 to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CBE)
SndPitchEnvDelay = $0CBF    ; squares: frames to the next pitch-envelope step, $FF = ended (the period write then stops) (2 bytes, to $0CC0)
SndPitchEnvScale = $0CC1    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC2)
SndPitchEnvelope = $0CC3    ; squares: pitch envelope number (same table as the volume envelopes); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $0CC4)
SndPitchEnvStep = $0CC5     ; squares: position in the pitch envelope (2 bytes, to $0CC6)
SndPitchEnvLoopStep = $0CC7 ; squares: pitch envelope loop position (2 bytes, to $0CC8)
SndPitchEnvLoopCount = $0CC9; squares: repeats done of the pitch envelope loop (2 bytes, to $0CCA)
SndAltDuty = $0CCB          ; squares: stream command: high nibble alternate duty, bits 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release volume (2 bytes, to $0CCC)
SndEchoMode = $0CCD         ; squares: period history (echo): bit 7 off (StartSoundTracks $80), low nibble delay, bit 4 doubles it, bit 6 fills all four entries (2 bytes, to $0CCE)
SndPeriodHistIndex = $0CCF  ; squares: next entry (0-3) of the period history ring (StorePeriodHistory) (2 bytes, to $0CD0)
SndVolumeDrop = $0CD1       ; squares: subtracted from each envelope volume, + 1 per fade step up to 15; 0 at each note (StartNote) (2 bytes, to $0CD2)
SndPeriodHistLo = $0CD3     ; period history ring, low bytes: four per square (channel 1 at +4), StorePeriodHistory, read back by the echo (8 bytes, to $0CDA)
SndPeriodHistHi = $0CDB     ; period history ring, high bytes of channel 0 (StorePeriodHistory; its index 0-3 runs on into SndDrumSound, channel 1's 4-7 into SndRequest) (2 bytes, to $0CDC)
SndDrumSound = $0CDD        ; PlayDrumSound saves the drum sound number here around SelectSoundStubY, then StartSound with it (entry 2 of SndPeriodHistHi's index range)
SndRequest = $0CDF          ; sound request written by the game: $FF none, $FE stop all, else index into the request table (UpdateSound, which writes $FF back)
PowerSwitchState = $0FF0    ; CheckPowerButton: last $412C bit 7 (power button), compared with the new state each frame
PowerPressTime = $0FF1      ; CheckPowerButton: frames the button is held, up to $FF, 0 on a new press; below PowerShortPress the release returns to the menu
IdleTimer = $0FF2           ; CheckIdlePowerOff: 16-bit frames without a held button, cleared by any PadHeld bit (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerButton; read only here (the menu sets it)
IdleLimit = $0FF6           ; CheckIdlePowerOff: power off ($411C = 4) when IdleTimer reaches it; read only here (the menu sets it) (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerButton and CheckIdlePowerOff before the power-off write (the menu writes 00 55 AA FF) (4 bytes, to $0FFF)
