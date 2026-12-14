; RAM names of Leap, from data/ram/g13_leap.txt

HitHalfWidth = $10          ; HitCenterXOfX: (hitbox left + right extent) / 2 of object X; TestHitOverlap adds it to the other half-width (JumpTableA also borrows $10-$13)
ScratchByte11 = $11         ; game scratch: DrawStatusBarTiles/DrawStatusBarAttributes give QueueVramRows the row length here (it reloads $07 from it for each row); SnapToSlopeUpRight/DownRight keep the tile-aligned Y
HitCenterY = $12            ; HitCenterYOfX: Y position - top extent + half height (16-bit); TestHitOverlap subtracts the other centre (2 bytes, to $0013)
HitCenterX = $14            ; HitCenterXOfX: X position - left extent + half width (16-bit); TestHitOverlap (2 bytes, to $0015)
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
CamScreenRow = $5E          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow
CamScreenCol = $5F          ; camera: screen column (compared with MapWidth)
MapScreenRow = $60          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*, BuildMapColumn steps it)
MapScreenCol = $61          ; map position being drawn: screen column (BuildMapRow steps it)
CamMetaRow = $62            ; camera: metatile row inside the screen
CamMetaCol = $63            ; camera: metatile column inside the screen
MapMetaRow = $64            ; map position: metatile row (MapMetatileOffset, BuildMapColumn steps it)
MapMetaCol = $65            ; map position: metatile column (BuildMapRow steps it)
CamTileRow = $66            ; camera: nametable tile row (ApplyMapScroll compares ScrollY/8 with it; LoadMap 0)
CamTileCol = $67            ; camera: nametable tile column
MapTileRow = $68            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0, SetMetatileAttribute)
MapTileCol = $69            ; map position: tile column
MapHeight = $6E             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom)
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapRowOffset/MapScreenIndex multiply the row by it)
MapBottomLimit = $70        ; LoadMap header bytes 2-3: CheckMapBottomEdge subtracts it (2 bytes, to $0071)
MapScreenTable = $72        ; LoadMap header: pointer to the screen table (GetMapMetatile reads (ptr),Y) (2 bytes, to $0073)
MapMetatileTable = $74      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it (2 bytes, to $0075)
MapPalettePtr = $76         ; LoadMap header: palette data copied to PaletteBuffer by LoadMap (2 bytes, to $0077)
MapHeaderWord78 = $78       ; LoadMap header word, read only by the second-map block lookup ((ptr),Y) (2 bytes, to $0079)
MapScreenInfoTable = $7A    ; LoadMap header: one info byte per screen, GetMapScreenInfo reads (ptr),Y (scroll bits for UpdateScreenScrollFlags) (2 bytes, to $007B)
MapHeaderWord7C = $7C       ; LoadMap header word, added as a table base by the second-map block lookup (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, the scroll update to the camera Y
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X; LimitMapScrollX clips it
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them
MapBank = $81               ; LoadMap record byte 0: bank of the map data, mapped at $8000 for the map routines
MapGfxBits = $82            ; LoadMap record byte 1: ORed into Reg2010_Shadow
MapChrBank0 = $83           ; LoadMap header: plus LaunchChrBase, to ChrBank0000
MapChrBank1 = $84           ; LoadMap header: plus LaunchChrBase, to ChrBank0800
MapChrHiBits = $85          ; LoadMap header: ORed into Reg2018_Shadow
MapHeaderByte = $86         ; LoadMap header byte after MapChrHiBits, stored only
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (the scroll update runs only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; bit 4 row and bit 5 column strip ready for the NMI upload; LoadStage/LoadMap 0
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip, read by NmiVramBurst (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip, read by the column upload in the NMI (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): the scroll update adds MapSpeedY; DrawObjects subtracts it (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) (2 bytes, to $008F)
MapRightLimit = $90         ; LoadMap header bytes 4-5: CheckMapRightEdge subtracts it (2 bytes, to $0091)
SndStreamPtr = $92          ; pointer into the channel's data stream: UpdateSoundChannel copies SndStreamLo/Hi here, the command parsers read (ptr),Y (2 bytes, to $0093)
SndPtr = $94                ; driver scratch: envelope table pointer (StepVolumeEnvelope, pitch envelope), target of the JMP (ptr) dispatches, saved X/Y, ScalePitchStep factor (2 bytes, to $0095)
SndScratch = $96            ; driver scratch: X/Y saved by StartSoundTracks, 16-bit product of the note-time scaling, StorePeriodHistory fill count (2 bytes, to $0097)
SndTrackPtr = $98           ; StartSoundTracks: start of a track's data; its first byte (< $10) selects stream format 1 (2 bytes, to $0099)
SndHeaderPtr = $9A          ; StartSoundTracks: the sound's header from the sound pointer table, read (ptr),Y (2 bytes, to $009B)
SndTrackCount = $9C         ; StartSoundTracks: header byte 0 (tracks - 1), DEC per track
SndPeriod = $9E             ; timer period being built: note table (SetNotePeriod), pitch envelope add/subtract, period offset; written to the APU by WriteChannelPeriod (2 bytes, to $009F)
MapRowStrip = $0100         ; BuildMapRow builds a row of 32 tiles here, NmiVramBurst pulls it from the stack page; ReturnToMenu also copies its stub to $0100 and jumps there (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here, uploaded by the column burst in the NMI (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40; SetMetatileAttribute, CopyScreenAttribute edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (Y = $F8 at +4k), the sprite drawing writes Y/tile/attribute/X at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; the upload DMAs it to $3F00): LoadStage/LoadMap put each colour pair at +x and +$80+x, the background colour also at +8/+$10/+$18; CopyPaletteBlock fills 4-byte groups (256 bytes, to $04FF)
MapWrapFlags = $0500        ; map wrap bits: State40 sets bit 7, State30 0; MoveMapCamera, LimitMapScrollX and LimitMapScrollX_2 test bit 6 (wrap horizontally)
SpeedYEighth = $0550        ; library code after SilenceSquare1 (not run): -ObjSpeedY of object 0 / 8 is stored here, the old value copied to $054F
Sq1RegCopy = $0556          ; SilenceSquare1 stores $30, $7F, 0, 0 to SQ1_VOL/SWEEP/LO/HI and here; never read (4 bytes, to $0559)
AirSteering = $056F         ; 1 while Left/Right steers the player in a jump or fall (SteerLeft/RightInJump, HeldLeft/Right_5/_6 set ObjFlags bit 6), 0 otherwise; the UpdateHurtJump/Fall* routines index their pose table with it
Unused0570 = $0570          ; SetBouncePoseByX and InitPlayState 0, never read
MapSelect = $0571           ; State40: index of the map number table (B097_B7D9) for MapNumber; InitPlayerState 0, nothing else writes it
PlayStateBytes = $0573      ; InitPlayState stores 0, 0, -, 0, 3, 3, $68, 1, $0F; no code reads them (9 bytes, to $057B)
GameOverWait = $057C        ; StartGameOverWait $0158 (16-bit), CountDownGameOverWait -1 per frame (State44) (2 bytes, to $057D)
GameOverWaitRunning = $057E ; CountDownGameOverWait: 1 while GameOverWait runs, 0 at the end; State44 waits for 0
LayerDigits = $057F         ; layers climbed, 6 decimal digits, ones first: AddLayerDigit0-5 add LayerIncrement with carry; DrawLayer draws them, UpdateRecord compares them with RecordDigits; InitPlayerState 0 (6 bytes, to $0584)
RecordDigits = $0585        ; best layer count, ones first: InitRecord 9, 9, 0...; UpdateRecord copies LayerDigits here when they are higher (compared from $058A down); DrawRecord (6 bytes, to $058A)
LayerCarry = $058B          ; AddLayerDigit0-5: decimal carry from the digit below (1 after a digit passed 9)
LayerIncrement = $058C      ; digits to add to LayerDigits: ClearLayerIncrement 0, CountLayer puts 1 in the ones digit when CameraY's high byte changes, then AddToLayerCount (6 bytes, to $0591)
LifeHearts = $0592          ; player health: InitPlayerState 4, HurtPlayer -3 (game over below 0), AddLife +1 up to 7, CheckPlayerAtScreenBottom 8; DrawLifeHearts picks the heart row from a table with it
HurtActive = $0595          ; 1 while the player blinks after a hit (ObjAction*, the start of play); the UpdateHurt* routines run HurtTimer and at its end clear it and give the player ObjHitClass 1 again
HurtTimer = $0596           ; StartHurtTimer $00C0 (16-bit), CountDownHurtTimer -1 per frame (2 bytes, to $0597)
HurtTimerRunning = $0598    ; CountDownHurtTimer: 1 while HurtTimer is not 0, then 0 (read by the UpdateHurt* routines)
Unused0599 = $0599          ; InitPlayerState 0, never read
Timer059A = $059A           ; InitTimer059A $0002 (16-bit), never read (2 bytes, to $059B)
LastLayerScreen = $059D     ; CountLayer: CameraY+1 when a layer was last counted; InitPlayState 0
ScrollSpeedStep = $059E     ; AddLayerDigit0 INC on every carry out of the ones digit (each 10 layers); SetAutoScrollSpeed indexes the MapSpeedY table with it; InitPlayerState 0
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
SpawnListPos = $0C00        ; SpawnMapObjects: index of the next object record of the map (INC after each spawn, 0 at the $FF end mark); LoadMap 0
Unused0C01 = $0C01          ; LoadMap 0, never read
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
SndMuteRequest = $0C12      ; read only by the never-run library code before UpdateSoundChannels: compared with SndMuteFlag, ApplySoundMute when they differ; no write besides the RAM clear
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
SndFrameDivCount = $0C82    ; counted up to SndFrameDivider by the never-run library code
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
SndPitchEnvDelaySet = $0CBD ; squares: pitch envelope start delay, copied + 1 to SndPitchEnvDelay by SetNoteLength; read only (2 bytes, to $0CBE)
SndPitchEnvDelay = $0CBF    ; squares: frames to the next pitch-envelope step, $FF = ended (the period write then stops) (2 bytes, to $0CC0)
SndPitchEnvScale = $0CC1    ; squares: multiplier of the pitch step (ScalePitchStep); read only (2 bytes, to $0CC2)
SndPitchEnvelope = $0CC3    ; squares: pitch envelope number (same table as the volume envelopes); read only (2 bytes, to $0CC4)
SndPitchEnvStep = $0CC5     ; squares: position in the pitch envelope (2 bytes, to $0CC6)
SndPitchEnvLoopStep = $0CC7 ; squares: pitch envelope loop position (2 bytes, to $0CC8)
SndPitchEnvLoopCount = $0CC9; squares: repeats done of the pitch envelope loop (2 bytes, to $0CCA)
SndAltDuty = $0CCB          ; squares: stream command: high nibble alternate duty, bits 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release volume (2 bytes, to $0CCC)
SndEchoMode = $0CCD         ; squares: period history (echo): bit 7 off (StartSoundTracks $80), low nibble delay, bit 4 doubles it, bit 6 fills all four entries (2 bytes, to $0CCE)
SndPeriodHistIndex = $0CCF  ; squares: next entry (0-3) of the period history ring (StorePeriodHistory) (2 bytes, to $0CD0)
SndVolumeDrop = $0CD1       ; squares: subtracted from each envelope volume, + 1 per fade step up to 15; 0 at each note (StartNote) (2 bytes, to $0CD2)
SndPeriodHistLo = $0CD3     ; period history ring, low bytes: four per square (channel 1 at +4), StorePeriodHistory, read back by the echo (8 bytes, to $0CDA)
SndPeriodHistHi = $0CDB     ; period history ring, high bytes of channel 0 (channel 1's entries, index 4-7, would land on SndRequest and after) (4 bytes, to $0CDE)
SndRequest = $0CDF          ; sound request written by the game: $FF none, $FE stop all, else index into the request table (UpdateSound, which writes $FF back)
PowerSwitchState = $0FF0    ; CheckPowerButton: last $412C bit 7 (power button), compared with the new state each frame
PowerPressTime = $0FF1      ; CheckPowerButton: frames the button is held, up to $FF, 0 on a new press; below PowerShortPress the release returns to the menu
IdleTimer = $0FF2           ; CheckIdlePowerOff: 16-bit frames without a held button, cleared by any PadHeld bit (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerButton; read only here (the menu sets it)
IdleLimit = $0FF6           ; CheckIdlePowerOff: power off ($411C = 4) when IdleTimer reaches it; read only here (the menu sets it) (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerButton and CheckIdlePowerOff before the power-off write (the menu writes 00 55 AA FF) (4 bytes, to $0FFF)
