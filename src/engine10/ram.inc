; RAM names of Shared engine (10 games), from data/ram/engine10.txt

HitHalfWidth = $10          ; HitCenterXOfX: (hitbox left + right extent) / 2 of object X; TestHitOverlap adds it to the other half-width [shared hit-test names]
SpeedDigitTens = $11        ; BanditRacerGetSpeedDigits / MotorRallyGetSpeedDigits: tens digit of the speed (hundreds in $0F, ones in $10); BanditRacerAddScore adds it to score digit $060B
HitCenterY = $12            ; HitCenterYOfX: Y position - top extent + half height (16-bit); TestHitOverlap subtracts the other centre [shared hit-test names] (2 bytes, to $0013)
HitCenterX = $14            ; HitCenterXOfX: X position - left extent + half width (16-bit); TestHitOverlap [shared hit-test names] (2 bytes, to $0015)
CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject keeps the slot it found, InitObject copies it to EVTParent; also borrowed as a scratch index by map routines [shared kernel-misc names]
ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index [shared kernel-misc names]
PpuCtrlCopy = $18           ; PPUCTRL value: StateMajor0/3 set $A0, LoadStage/LoadMap put the start nametable in bits 0-1; the NMI hooks write it (bit 7 set) after the uploads; FlushVramQueue/UploadPalette use it with bit 2 changed
PpuMaskCopy = $19           ; PPUMASK value: StateMajor0/3 OR $1E; the NMI hooks write it after the uploads (AND #$E7 while uploading)
ScrollXPos = $1A            ; PPUSCROLL X written by the NMI hooks; LoadStage/LoadMap set it, ApplyMapScroll adds MapSpeedX
ScrollYPos = $1B            ; PPUSCROLL Y written by the NMI hooks; LoadStage/LoadMap set it, ApplyMapScroll adds MapSpeedY
IrqPpuAddrHi = $1C          ; default IRQ hook (installed by ProMain in IRQFunPtr) writes it to PPUADDR, then IrqPpuAddrLo [shared kernel-misc names]
IrqPpuAddrLo = $1D          ; default IRQ hook: second PPUADDR write [shared kernel-misc names]
MirroringValue = $1E        ; written to the MMC3 mirroring register $A000 by the NMI hooks, LoadStage and LoadMap; StateMajor0 and the sub-game start states set it
IrqLatchValue = $1F         ; MMC3 IRQ latch: RestartIrqTimer writes it to $C000/$C001 when IrqEnableIndex is nonzero; StateMajor3/4 and ProMain $FF, Bandit Racer / Motor Rally set the split line
IrqPPUCTRL = $20            ; default IRQ hook: written to PPUCTRL after the split [shared kernel-misc names]
IrqPPUMASK = $21            ; default IRQ hook: written to PPUMASK after the split [shared kernel-misc names]
IrqScrollX = $22            ; default IRQ hook: first PPUSCROLL write [shared kernel-misc names]
IrqScrollY = $23            ; default IRQ hook: second PPUSCROLL write [shared kernel-misc names]
FrameCount = $24            ; 24-bit frame counter incremented by the NMI hooks (DefaultNMIHook, NMIHookAirWar/AeroEngine); WaitNMI waits for the low byte to change; the games read the low byte for blinking and timing (3 bytes, to $0026)
IrqLineCount = $27          ; IRQHookMotorRally: line of the road being split (scroll from $0640,Y, PPUCTRL from $0600,Y), stepped up to $1F; the NMI hooks reset it to 0 each frame
NmiClearedByte28 = $28      ; set to 0 by DefaultNMIHook and NMIHookAirWar each frame; read nowhere
NmiClearedByte29 = $29      ; set to 0 by DefaultNMIHook and NMIHookAirWar each frame; read nowhere
VramQueueHead = $2A         ; FlushVramQueue: read position in the VRAM queue ($0300), reset to 0 with VramQueueTail after the flush; LoadStage 0
VramQueueTail = $2B         ; write position in the VRAM queue: the games and BuildMapRow/Column load X from it, append records, store X back; FlushVramQueue stops there
MinorState = $2C            ; minor state (SetStateMajor clears it; SetStateMinor and neighbours)
MajorState = $2D            ; major state: high nibble selects the kernel state in RunStateMachine (4 = StartSubGame), low nibble the sub-game's state; SetStateMajor
Bank8000Number = $2E        ; PRG bank for $8000: MapRom8000 writes it to MMC3 R6; LoadMap/GetMapCollision/UpdateMapScroll set it to MapBank
BankA000Number = $2F        ; PRG bank for $A000: MapRomA000 writes it to MMC3 R7 (StartSubGame sets the sub-game's bank); the NMI saves it while the sound driver's bank is mapped
Mmc3BankSelect = $30        ; last value written to MMC3 $8000 by MapRom8000/A000; the NMI and IRQ write it back before returning
PadPressed1 = $32           ; buttons newly pressed on pad 1 (UpdatePadEdges: new AND NOT previous); HandlePause tests Start (bit 4); cleared when the two reads differ
PadPressed2nd = $33         ; buttons newly pressed on pad 2 (UpdatePadEdges with X=1)
PadHeld1 = $34              ; buttons held on pad 1 (UpdatePadEdges); RunStateMachine calls RandomNext while Left/Right is held; read by every sub-game's controls; ReadPadFacing rewrites it
PadHeld2nd = $35            ; buttons held on pad 2 (UpdatePadEdges with X=1)
OamRotateIndex = $36        ; OAM offset of the next sprite: DrawSpriteRecord starts there and adds $C4 per sprite; ClrACTFun adds $4C each frame (sprite cycling)
SavedStackPtr = $37         ; UploadPalette, UploadMapRow/Column: TSX/STX before pulling data from the stack page, TXS after
IrqHookPtr = $38            ; JmpIRQHook jumps through it: ProMain $F885, StateMajor3 the sub-game's entry of SubGameIRQHooks, StateMajor4 DefaultIRQHook (2 bytes, to $0039)
NmiHookPtr = $3A            ; JmpNMIHook jumps through it: ProMain/StateMajor4 DefaultNMIHook, StateMajor3 the sub-game's entry of SubGameNMIHooks (2 bytes, to $003B)
FrameBusy = $3C             ; bit 7 set by the sub-game main loops (and HandlePause) while they build a frame; DefaultNMIHook then skips the uploads; cleared before WaitNMI
PauseState = $3D            ; HandlePause: 0 running, $FF after Start spawned the pause object (next call loops until Start again, then 0); the sub-games test it to freeze their objects
RandomValue = $3E           ; RandomNext: value = value * 21 + 1 (ASL x2, x4, + 1 + itself); read by the sub-games for random choices
ChrBankRegs = $3F           ; MMC3 CHR bank numbers R0-R5: WriteChrBanks writes them each NMI; LoadStage/LoadMap set R0/R1 from the stage/map CHR offset, InitShooter and AllocEnemyChrBank the sprite banks (6 bytes, to $0044)
IrqEnableIndex = $45        ; RestartIrqTimer: 0 = write $E000 (IRQ off), nonzero = reload the latch IrqLatchValue and write $E000+value; StateMajor3/4 0, the IRQ hooks reload it
StageLayout = $46           ; record byte 0: DrawStageNametables picks the nametable layout from bits 0-1
StageRecordByte1 = $47      ; record byte 1, stored only
StageChrOffset = $48        ; record bytes 4-5: CHR offset; LoadStage divides it by 64 for MMC3 R0 (ChrBankRegs) (2 bytes, to $0049)
StageFirstScreen = $4A      ; record bytes 8-9: number of the stage's first screen, DrawNametable adds ScreenOffset (2 bytes, to $004B)
StagePalettePtr = $4C       ; record bytes 10-11: palette data LoadStage copies (16 bytes each) to $0140, $0160 and $0170 (2 bytes, to $004D)
StageNumber = $4E           ; set by the sub-game before LoadStage (Motor Rally 3, Bird Droppings, Butterfly Catch, Go Ball ...); indexes the stage record table
StageChrSize = $4F          ; record bytes 6-7: added to StageChrOffset; (sum - 1) / 64 gives MMC3 R1 (2 bytes, to $0050)
StageStartNametable = $51   ; set by the sub-game; LoadStage puts bits 0-1 in PpuCtrlCopy
StageRecordByte3 = $52      ; record byte 3, stored only
StageRecordByte2 = $53      ; record byte 2, stored only
StageStartScrollY = $54     ; set by the sub-game: LoadStage ScrollYPos = low nibble * 16, bit 4 selects the lower nametable
StageStartScrollX = $55     ; set by the sub-game: LoadStage ScrollXPos = low nibble * 16, bit 4 selects the right nametable
MapNumber = $58             ; set by the sub-game (Bandit Racer, River Racing, Air War, Aero Engine, Pipelines, Spin Ball); LoadMap indexes the map table at $C0D3 with it, SpawnMapObjects picks the object records
CamScreenRow = $5A          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow
CamScreenCol = $5B          ; camera: screen column (compared with MapWidth)
MapScreenRow = $5C          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*)
MapScreenCol = $5D          ; map position: screen column
CamMetaRow = $5E            ; camera: metatile row inside the screen
CamMetaCol = $5F            ; camera: metatile column inside the screen
MapMetaRow = $60            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it)
MapMetaCol = $61            ; map position: metatile column (BuildMapRow steps it)
CamTileRow = $62            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0)
CamTileCol = $63            ; camera: nametable tile column
MapTileRow = $64            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile; SetMetatileAttribute)
MapTileCol = $65            ; map position: tile column
MapHeight = $6A             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom)
MapWidth = $6B              ; LoadMap header byte 1: map width in screens (MapScreenIndex and GetMapCollision multiply the row by it)
MapBottomLimit = $6C        ; LoadMap header bytes 2-3: CheckMapBottomEdge subtracts it (2 bytes, to $006D)
MapScreenTable = $6E        ; LoadMap header: pointer to the screen table (GetMapMetatile) (2 bytes, to $006F)
MapMetatileTable = $70      ; LoadMap header: pointer to the metatiles, GetMapMetatile adds it (2 bytes, to $0071)
MapPalettePtr = $72         ; LoadMap header: palette data LoadMap copies to the palette strips (2 bytes, to $0073)
MapCollisionScreens = $74   ; LoadMap header: GetMapCollision / GetMetatileAtPointRaw read the screen's collision block pointer from ($74),Y (2 bytes, to $0075)
MapScreenInfoTable = $76    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($76),Y (scroll bits for UpdateScreenScrollFlags) (2 bytes, to $0077)
MapCollisionBase = $78      ; LoadMap header: base GetMapCollision adds to the collision offset (2 bytes, to $0079)
MapSpeedY = $7A             ; vertical scroll speed (signed): set by the sub-games (Bandit Racer, River Racing, Air War, Pipelines ...), ApplyMapScroll adds it to ScrollYPos, UpdateMapScroll to CameraY
MapSpeedX = $7B             ; horizontal scroll speed (signed), ApplyMapScroll / UpdateMapScroll
MapScrollFlags = $7C        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags); ApplyMapScroll and LimitMapScrollX test them
MapBank = $7D               ; map record byte 0: bank of the map data, put in Bank8000Number by LoadMap, UpdateMapScroll, SpawnMapObjects, GetMapCollision
MapRecordByte1 = $7E        ; map record byte 1 (LoadMap) and set by the sub-game start states (Bandit Racer, River Racing, Air War, Aero Engine, Pipelines, Spin Ball); never read
MapChrOffset = $7F          ; LoadMap header bytes 6-7: CHR offset, / 64 + $40 to MMC3 R0 (2 bytes, to $0080)
MapChrSize = $81            ; LoadMap header bytes 8-9: added to MapChrOffset; (sum - 1) / 64 + $40 to MMC3 R1 (2 bytes, to $0082)
MapScrollRequest = $83      ; bit 7 = scrolling on (UpdateMapScroll, SpawnMapObjects run only then; set by the sub-games); ApplyMapScroll sets bits 0-3; LoadStage/LoadMap 0
MapRowPpuAddr = $84         ; BuildMapRow: PPU address of the row strip ($0100), read by UploadMapRow (2 bytes, to $0085)
MapColPpuAddr = $86         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $0087)
CameraY = $88               ; camera Y in the map (low, high): set by the sub-game start states, UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it (2 bytes, to $0089)
CameraX = $8A               ; camera X in the map (low, high); River Racing also compares objects with it (RiverRacingDespawnFarObject, spawn tokens) (2 bytes, to $008B)
MapRightLimit = $8C         ; LoadMap header bytes 4-5: CheckMapRightEdge subtracts it (2 bytes, to $008D)
MapObjectIndex = $8E        ; SpawnMapObjects: index of the next object record of the map (INC); LoadMap 0
MapObjectIndexHi = $8F      ; cleared by LoadMap next to MapObjectIndex, not read
SubGameNumber = $90         ; ProMain copies the menu's byte $01FF here; low nibble = sub-game (StartSubGame, StateMajor3/4 pick bank, entry and hooks; PlaySubGameMusic requests it as song); ClearGameRAM keeps it; bit 4 = control mode (Joypad/Tilt) toggled by the unused TV TILT BOY marker object (bank $11 $AC5C), kept by StateMajor4's AND #$1F, read by nothing else
MotorRallyPlayer = $92      ; Motor Rally: index into MotorRallyCourse (LDY $92 / LDA $0093,Y); MotorRallyState0 stores 0, nothing else writes it
MotorRallyCourse = $93      ; Motor Rally: course number (MotorRallyPlayer is always 0, so the LDY $92 / LDA $0093,Y read is this byte itself): MotorRallyInitCourse indexes the per-course table at $B6B9 with it; State3 adds 1 when bit 6 is held, at 4 SetStateMajor $30
ShooterPlayerFlags = $98    ; Air War/Aero Engine player record $98-$9D (InitShooterPlayer: flags $8A, type 0, frame 5, X=$80, Y=$80): bit 7 alive (AirWarCheckPause), bit 0 blink (AirWarUpdateInvincibility)
ShooterPlayerType = $99     ; AirWarRunPlayer: jump table at $AA07 by this (0 flying, 1 exploding); AirWarKillPlayer sets it
ShooterPlayerFrame = $9A    ; AirWarDrawPlayer/AeroEngineDrawPlayer: frame number of the frame table ($A523 / $A839); INC/DEC by the movement code
ShooterPlayerX = $9B        ; AirWarDrawPlayer: X position; shot start positions and DistanceToPlayerAlong/GetVelocityTowardPlayer use it
ShooterPlayerY = $9C        ; AirWarDrawPlayer: Y position; shot start positions, DistanceToPlayerAlong
InvincibleTimer = $9D       ; AirWarUpdateInvincibility: after a respawn counts down, player blink bit 0 of $98 every 4 frames; cleared by InitShooter
AeroEngineUnused9E = $9E    ; written 0 by Aero Engine at $B596 (power-up collect path), never read
ShooterFrameCount = $9F     ; BeginShooterFrame: INC every frame; AirWarUpdateObjectsOrdered picks the call order by $9F & 3, drawing alternates by its bits
ObjRecord = $A0             ; 16-byte object record built before SpawnMapObject/SpawnObject* (byte 0 type, +4/+5 Y, +6/+7 X, +8 slot-group bits 4-5: SpawnMapObject; BanditRacerLoadStageStart/PipelinesGetStartPos fill +4..+7); Air War/Aero Engine use $A0-$AF as their 16 player-shot flags instead (bit 7 used: FindFreeShotSlots, AirWarUpdateShots, indexed X/Y 0-15) (16 bytes, to $00AF)
EngineSpeedOld = $B0        ; UpdateEngineSpeed: previous engine speed ($B1 copied here); EngineToneSpeed indexes the period table at $D5CB with it. Other uses: Air War/Aero Engine index $B0-$BF as the 16 enemy flags (FindFreeEnemySlot, X 0-15), Butterfly Catch keeps a path table pointer in $B0/$B1
EngineSpeed = $B1           ; UpdateEngineSpeed: -(object 0 Y speed) / 8; ScaleEngineWobble uses its low 2 bits; MotorRally/RiverRacingGetSpeed write it; Butterfly Catch path pointer high byte (ButterflyCatchSetPath*)
EngineNearDistance = $B2    ; CheckCarNearPlayer: distance to the near car, EngineToneNear sets volume/period from it; Butterfly Catch Y path pointer $B2/$B3 (LDA ($B2),Y)
PathPointerYHi = $B3        ; ButterflyCatchSetPath*: high byte of the Y path table pointer at $B2 (only use)
SfxStreamPtr = $B4          ; PlaySfx: stream pointer from the table at $D8D6; UpdateSfx reads it, NextSfxByte INCs it; Butterfly Catch also uses $B4 as its path selector (ButterflyCatchSelectPath: $B4 & $0F) (2 bytes, to $00B5)
EngineWobble = $B6          ; ScaleEngineWobble: (A / 4) * ((EngineSpeed & 3) + 1); EngineToneSpeed adds it to the period
EngineToneFlags = $B7       ; SetEngineSoundNear sets bit 0 (tone 1), PlaySfx3/PlaySfx1Every16Frames set bit 7 (tone off); Motor Rally/Bandit Racer states write it
Sq1RegCopies = $B8          ; SilenceSquare1 / UpdateSfx: copies of the four square-1 registers written to the APU (STA $B8,X); EngineTone* compare $BB with the new period high byte (4 bytes, to $00BB)
MetaspriteX = $C0           ; DrawMetasprite: 16-bit X position (low from $DB, high 0) to which each sprite's X offset is added before clipping (2 bytes, to $00C1)
MetaspriteY = $C2           ; DrawMetasprite: 16-bit Y position (low from $DC, high 0) for the Y offsets; sprites with Y >= $F0 are skipped (2 bytes, to $00C3)
SpriteXWork = $C4           ; DrawMetasprite: X of the sprite being placed (only user)
SpriteYWork = $C5           ; DrawMetasprite: Y of the sprite being placed (only user)
ScrollSpeedCopy = $C6       ; Air War/Aero Engine: written with the scroll speed together with $C7 / MapSpeed* ($A13A, $B3A6, $A45D, $B18B), never read
SavedScrollSpeed = $C7      ; AirWarCheckPause/AeroEngineCheckPause: scroll speed restored into $7A/$7B on resume
SpriteCount = $CA           ; HideRemainingSprites / DrawMetasprite / AirWarPutSprite: OAM sprites used this frame (DrawMetasprite stops at 64)
OamRotateBase = $CB         ; StartSpriteCycle: += $4C each frame, OAM offset start = $CB - $C4
OamOffset = $CC             ; DrawMetasprite/AirWarPutSprite/HideRemainingSprites: current OAM offset (StartSpriteCycle); PlaySfx/UpdateSfx also use $CC as the sound-effect wait timer (racing games)
WaveScriptPtr = $CD         ; Air War/Aero Engine: wave script pointer (AirWarMain sets $BA07; AdvanceWaveScript/StepWaveScript, LDA ($CD),Y); in the other sub-games $CD is the sound effect number (PlaySfx sets it, UpdateSfx clears it at the end, SetEngineSoundNear tests it) (2 bytes, to $00CE)
WaveWaitDone = $CF          ; Air War/Aero Engine: set 1 when the awaited enemy ends ($B872), the wave command at $B36C clears it and StepWaveScript; cleared by AirWarMain/AeroEngineMain
ShooterLoopCount = $D0      ; Air War/Aero Engine scratch: loop counters (DEC $D0), enemy bit number (SpawnWaveEnemies), saved Y in GetDirectionVelocitySpeed4/8
SavedSpeedY = $D1           ; GetDirectionVelocity: saved speed Y; GetDirectionVelocitySpeed4 stores Y here but reloads from $D0; AirWarSpawnRingBullet stores A here after GetDirectionVelocity
PlayerMoveSpeed = $D2       ; InitShooter sets 2; the player move code loads Y from it before the direction jump table ($AA12/$AB77)
ShotDrawStart = $D4         ; AirWarUpdateShots: first shot slot drawn this frame, +2 each frame (CPX)
EnemyDrawStart = $D6        ; AirWarUpdateEnemies: first enemy drawn this frame, +2 each frame
BulletDrawStart = $D7       ; AirWarUpdateBullets: first bullet slot drawn this frame, +4 each frame
PowerUpKind = $D8           ; cleared by InitShooter/InitShooterPlayer; Aero Engine power-up collect ($B58D): the item's kind (its ObjSpeedYLo byte) equal to $D8 raises ShotPower, otherwise the kind is stored here
ShotPower = $D9             ; AirWarFireShots: 1-3 shots by this power; AirWarSetShotStart jump table; AirWarCollectPowerUp adds 1
ShotAlternate = $DA         ; AirWarShotStartDouble: INC each shot, bit 0 picks +8 / -8
DrawX = $DB                 ; DrawMetasprite: X position of the sprite list (callers set it)
DrawY = $DC                 ; DrawMetasprite: Y position of the sprite list
ShooterPaused = $DD         ; AirWarCheckPause toggles it on Start; while set nothing moves (AirWarDrawPause)
WorkVecX = $E0              ; GetDirectionVelocity/GetDirectionOffset/GetVelocityTowardPlayer/SquareHalf: 16-bit X result; also a pointer: JmpE0 does JMP ($E0), frame tables read LDA ($E0),Y; AirWarPutSprite: Y $E0, X $E1 (2 bytes, to $00E1)
WorkVecY = $E2              ; GetDirectionVelocity/GetDirectionOffset/GetVelocityTowardPlayer: 16-bit Y result (SetBulletVelocity copies $E0-$E3) (2 bytes, to $00E3)
WorkStepX = $E4             ; AddDirectionStep adds it to WorkVecX; DistanceToPlayerAlong: squared distance result; ChooseTurnTowardPlayer compares it (2 bytes, to $00E5)
WorkStepY = $E6             ; AddDirectionStep adds it to WorkVecY; SpawnWaveEnemy compares $E6/$E7 (2 bytes, to $00E7)
WorkX = $E8                 ; DistanceToPlayerAlong/AirWarGetEnemyBox: X position (enemy centre); also the low byte of the enemy record pointer ($E8) in AllocEnemyChrBank/InitEnemyFromRecord
WorkY = $E9                 ; DistanceToPlayerAlong/AirWarGetEnemyBox: Y position; high byte of the record pointer ($E8)
WorkHalfWidth = $EA         ; AirWarGetEnemyBox: half width of the enemy box; ChooseTurnTowardPlayer: current direction; AllocEnemyGraphics: CHR/palette bits ORed into the enemy flags
WorkHalfHeight = $EB        ; AirWarGetEnemyBox: half height; ChooseTurnTowardPlayer: turn step; SetEnemyPalette0/1: palette number
SpriteAttrBits = $EC        ; AirWarDrawObjectFrame: palette/priority bits from the flags; DrawMetasprite adds them to each sprite attribute (2 bytes, to $00ED)
SndStreamPtr = $F0          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 [shared sound-driver names] (2 bytes, to $00F1)
SndPtr = $F2                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) [shared sound-driver names] (2 bytes, to $00F3)
SndScratch = $F4            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory [shared sound-driver names] (2 bytes, to $00F5)
SndTrackPtr = $F6           ; StartSoundTracks: start of the track's stream, first byte tested for format [shared sound-driver names] (2 bytes, to $00F7)
SndHeaderPtr = $F8          ; StartSoundTracks: sound header from the pointer table, ($F8),Y [shared sound-driver names] (2 bytes, to $00F9)
SndTrackCount = $FA         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track [shared sound-driver names]
SndPeriod = $FC             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) [shared sound-driver names] (2 bytes, to $00FD)
MapRowStrip = $0100         ; BuildMapRow writes the row's 32 tiles here (STA $0100,X); UploadMapRow pulls them through the stack (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn writes the column's tiles here; UploadMapColumn pulls them through the stack (32 bytes, to $013F)
PaletteCopy = $0160         ; the 32 palette bytes UploadPalette pulls (S=$5F) and writes to $3F00 every NMI: LoadStage copies the stage palette to $0160 and $0170, LoadSpritePalettes/SetObjectPalettesNext the sprite colours, the shooters' hit flashes change $0171-$0177 (32 bytes, to $017F)
Unused0190 = $0190          ; filled with $0F by the wave commands $25 (Air War, Aero Engine) next to the palette copy; nothing else uses it; dead code (no wave script has the command) (33 bytes, to $01B0)
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame [shared kernel-misc names]
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index [shared kernel-misc names] (256 bytes, to $02FF)
VramQueueBytes = $0300      ; VRAM update queue: records of PPU address (2 bytes), flags/length, data; the games and BuildMapRow/Column append at VramQueueTail (no bound check), FlushVramQueue sends them in the NMI (128 bytes, to $037F)
AttrTableCopy = $0380       ; RAM copy of an attribute table (64 bytes): SetMetatileAttribute edits it ($0380,X), BuildMapRow/Column queue 8 bytes of it with the strip (64 bytes, to $03BF)
ShotType = $03C0            ; Air War/Aero Engine player shots (16, flags at ObjRecord $A0-$AF): AirWarRunShot jumps through $AC64 by it (16 bytes, to $03CF)
ShotFrame = $03D0           ; AirWarDrawShot: frame number (table at $A547); set by the shot start routines (16 bytes, to $03DF)
ShotXFrac = $03E0           ; AirWarMoveShot: X position fraction (+ X speed fraction) (16 bytes, to $03EF)
ShotX = $03F0               ; AirWarDrawShot/AirWarMoveShot: X position; set by AirWarShotStart* (16 bytes, to $03FF)
ObjType = $0400             ; n=0: object type, $FF = free slot: SpawnObject looks for $FF in slots $06..$07-1, InitObject record byte 0, ClearObject $FF [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shot table (AirWarMoveShot) (8 bytes, to $0407)
ObjAction = $0408           ; n=1: EVTAction in 16-slot games: animation within the set (InitObject byte 1, EVTCVTFun) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $040F)
ObjAnimSet = $0410          ; n=2: InitObject record byte 2; EVTCVTFun: high nibble picks the animation group, low nibble the set; ClearObject 0 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shot/enemy table of the shooter code (8 bytes, to $0417)
ObjYFrac = $0418            ; n=3: Y position fraction, MoveObjectY adds ObjSpeedYFrac [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $041F)
ObjYLo = $0420              ; n=4: EVTYPosiL: Y position low byte (InitObject byte 4, MoveObjectY) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $0427)
ObjYHi = $0428              ; n=5: Y position high byte (EVTYPosiL low), InitObject byte 5, MoveObjectY, DrawObjects (minus camera $8D) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $042F)
ObjXFrac = $0430            ; n=6: X position fraction, MoveObjectX [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shot table (AirWarMoveShot) (8 bytes, to $0437)
ObjXLo = $0438              ; n=7: EVTXPosiL: X position low byte (InitObject byte 6, MoveObjectX) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $043F)
ObjXHi = $0440              ; n=8: X position high byte (EVTXPosiL low), InitObject byte 7, MoveObjectX, DrawObjects [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shooter table (8 bytes, to $0447)
ObjDispY = $0448            ; n=9: EVTDispY: screen Y = position minus camera (DrawObjects), passed to the sprite drawer [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $044F)
ObjDispX = $0450            ; n=10: EVTDispX: screen X = position minus camera (DrawObjects) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $0457)
ObjFrame = $0458            ; n=11: sprite frame number from the animation list (EVTActFun), $FF = none (ClearObject); DrawObject indexes the frame table with it [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $045F)
ObjFlags = $0460            ; n=12: InitObject byte 9; bit 4 stops Y motion, bit 3 X motion (MoveObjectY/X), bit 2/1 reverse Y/X, bit 7 vertical flip of the hitbox; copied to the sprite attribute by DrawObjects [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $0467)
ObjAnimTick = $0468         ; n=13: tick within the current animation frame, EVTActFun counts it up to ObjAnimTicks [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $046F)
ObjAnimTicks = $0470        ; n=14: ticks per animation frame, from the animation header (EVTCVTFun) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $0477)
ObjAnimFrame = $0478        ; n=15: position in the animation list, EVTActFun wraps it at ObjAnimFrames [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $047F)
ObjAnimFrames = $0480       ; n=16: length of the animation list, from the animation header (EVTCVTFun) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): enemy type (InitEnemyFromRecord record byte 1) (8 bytes, to $0487)
ObjSpeedYFrac = $0488       ; n=17: Y speed, fraction byte (SetObjectSpeed, StopObjectY, MoveObjectY adds ObjAccelY) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $048F)
ObjSpeedYLo = $0490         ; n=18: Y speed, whole pixels [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): cleared by InitEnemyFromRecord (8 bytes, to $0497)
ObjSpeedYHi = $0498         ; n=19: Y speed, sign byte ($FF when negative) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $049F)
ObjSpeedXFrac = $04A0       ; n=20: X speed, fraction byte (SetObjectSpeed, StopObjectX, MoveObjectX) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shooter table (8 bytes, to $04A7)
ObjSpeedXLo = $04A8         ; n=21: X speed, whole pixels [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $04AF)
ObjSpeedXHi = $04B0         ; n=22: X speed, sign byte [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shooter table (SteerTowardPlayer, SpawnWaveEnemy) (8 bytes, to $04B7)
ObjConvert = $04B8          ; n=23: EVTConvert: bit 7 = EVTCVTFun pending (InitObject $80), $40 after it, bit 5 keep speed, bit 4 keep animation [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $04BF)
ObjParent = $04C0           ; n=24: EVTParent: slot of the spawning object ($16 in InitObject) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): cleared by InitEnemyFromRecord (8 bytes, to $04C7)
ObjMoveMask = $04C8         ; n=25: EVTSpeed: EVTPosiFun moves the object only on frames where FrameCounter AND (value & $7F) is 0; bit 7: DrawObjects takes ObjDispY/X as set by the handler (no camera subtraction) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $04CF)
ObjAngle = $04D0            ; n=26: EVTAngle: InitObject byte 3 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 2 (8 bytes, to $04D7)
ObjHealth = $04D8           ; n=27 (EVTHealth in the leftover source): InitObject byte 10; RecordHit subtracts the partner's ObjDamage, $FF = invulnerable [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $04DF)
ObjDamage = $04E0           ; n=28: InitObject byte 11, subtracted from the partner's ObjHealth by RecordHit [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shooter table (8 bytes, to $04E7)
ObjHitClass = $04E8         ; n=29: InitObject byte 8; low nibble nonzero = takes part in hit tests (CheckPlayerHits), bit 7 = frame changed, DrawObject reloads CHR banks, palettes and hitbox; ClearObject 0 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $04EF)
ObjHitBy = $04F0            ; n=30: RecordHit stores the partner's slot ORed with $40; ClearHitFlags clears bit 6; ClearObject 0 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): shooter table (SpawnWaveEnemy, SteerTowardPlayer) (8 bytes, to $04F7)
ObjAnimListLo = $0500       ; n=32: pointer to the animation's frame list (header + 8), low byte (EVTCVTFun, read by EVTActFun) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): cleared by InitEnemyFromRecord (8 bytes, to $0507)
ObjAnimListHi = $0508       ; n=33: high byte of the same [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $050F)
ObjHandlerLo = $0510        ; n=34: object handler address from the animation header (EVTCVTFun), EVTRunFun jumps there [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 3 (8 bytes, to $0517)
ObjHandlerHi = $0518        ; n=35: high byte of the same [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $051F)
ObjDataPtrLo = $0520        ; n=36: low byte of a per-object table pointer, read (in the object handler bank EVTPROBank) by never-run library code next to the hit tests ($F0C8 in Free Throws: byte at offset from the hitbox sizes -> $0E) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): cleared by InitEnemyFromRecord (8 bytes, to $0527)
ObjDataPtrHi = $0528        ; n=37: high byte of the same [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $052F)
ObjHitTop = $0530           ; n=38: hitbox extent above the position, from frame record +$0A (SetObjectHitbox); HitCenterYOfX [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 6 (8 bytes, to $0537)
ObjHitLeft = $0538          ; n=39: hitbox extent left of the position (SetObjectHitbox, HitCenterXOfX) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $053F)
ObjHitBottom = $0540        ; n=40: hitbox extent below the position [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 7 (8 bytes, to $0547)
ObjHitRight = $0548         ; n=41: hitbox extent right of the position [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $054F)
ObjProBank = $0550          ; n=42: EVTPROBank: bank of the object handler, mapped at $A000 by AllEVTCVTFun/AllEVTRunFun [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 4 (8 bytes, to $0557)
ObjFrameBank = $0558        ; n=43: InitObject byte 13; DrawObjects maps it at $8000 before DrawObject (frame table) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $055F)
ObjSpriteAttr = $0560       ; n=44: InitObject byte 14 (high nibble shifted left, bit 3, bit 0 set); bit 3 tested by EVTActFun; copied to $0C10 by DrawObjects [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): record byte 5 (8 bytes, to $0567)
ObjInitByte15 = $0568       ; n=45: InitObject record byte 15, stored only [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $056F)
ObjShooterByte46 = $0570    ; n=46: no kernel use; InitEnemyFromRecord clears it (Air War/Aero Engine shooter code: enemy table counted up by the enemy movers, AirWarEnemy2Place/Turn/Fly, AirWarEnemy6*) (8 bytes, to $0577)
ObjStepYLo = $0578          ; n=47: this frame's Y step (speed, negated when ObjFlags bit 2), MoveObjectY [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $057F)
ObjStepYHi = $0580          ; n=48: high byte of the same [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet slots: FindFreeBulletSlot scans $0580-$058F for bit 7 clear (8 bytes, to $0587)
ObjStepXLo = $0590          ; n=50: this frame's X step, MoveObjectX [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (PlaceBulletAtEnemy) (8 bytes, to $0597)
ObjStepXHi = $0598          ; n=51: high byte of the same [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $059F)
ObjAccelYFrac = $05A0       ; n=52: Y acceleration (fraction), added to ObjSpeedY by MoveObjectY; cleared by EVTCVTFun unless EVTConvert bit 5 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (PlaceBulletAtEnemy) (8 bytes, to $05A7)
ObjAccelYLo = $05A8         ; n=53 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $05AF)
ObjAccelYHi = $05B0         ; n=54 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (PlaceBulletAtEnemy) (8 bytes, to $05B7)
ObjAccelXFrac = $05B8       ; n=55: X acceleration, MoveObjectX [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $05BF)
ObjAccelXLo = $05C0         ; n=56 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (PlaceBulletAtEnemy) (8 bytes, to $05C7)
ObjAccelXHi = $05C8         ; n=57 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $05CF)
ObjHitTop2 = $05D0          ; n=58: second hitbox set, frame record +$0E (SetObjectHitbox) [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (SetBulletVelocity) (8 bytes, to $05D7)
ObjHitLeft2 = $05D8         ; n=59 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $05DF)
ObjHitBottom2 = $05E0       ; n=60 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (SetBulletVelocity) (8 bytes, to $05E7)
ObjHitRight2 = $05E8        ; n=61 [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] (8 bytes, to $05EF)
ObjClearMark = $05F0        ; n=62: set to $FF by ClearObject [8 slots at $0400+n*8: the kernel property of the 16-slot games, same routines] Air War/Aero Engine index it as a 16-entry table (X 0-15, so past these 8 bytes): bullet table (PlaceBulletAtEnemy) (8 bytes, to $05F7)
SndMuteRequest = $0700      ; compared with SndMuteFlag only in never-run code (JSR ApplySoundMute when they differ); no write besides the RAM clear [shared sound-driver names]
SndNoteTimer = $0701        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 [shared sound-driver names] (6 bytes, to $0706)
SndChanSound = $0707        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $070C)
SndChanTempo = $070D        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it [shared sound-driver names] (6 bytes, to $0712)
SndChanFlags = $0713        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $0718)
SndLoopCount = $0719        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $071E)
SndStreamLo = $0725         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $072A)
SndStreamHi = $072B         ; per channel: stream position high byte [shared sound-driver names] (6 bytes, to $0730)
SndLoopStartLo = $0731      ; per channel: $FB loop point low byte, restored by $FE n [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $0736)
SndLoopStartHi = $0737      ; per channel: $FB loop point high byte [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $073C)
SndReturnLo = $0749         ; per channel: return address low byte of a $FD call [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $074E)
SndReturnHi = $074F         ; per channel: return address high byte of a $FD call [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (6 bytes, to $0754)
SndPeriodHiLast = $0755     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (3 bytes, to $0757)
SndCurChannel = $0758       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver [shared sound-driver names]
SndChanVolume = $075B       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by the driver [shared sound-driver names] (2 bytes, to $075C)
SndCurRegOffset = $075D     ; APU register offset of the channel being updated (UpdateSoundChannels from the table); read by the stop handler [shared sound-driver names]
SndCurSound = $075E         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks [shared sound-driver names]
SndNoteLevel = $0761        ; per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and the driver [shared sound-driver names] (3 bytes, to $0763)
SndTriangleTick = $0764     ; cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40 [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200]
SndChanDuty = $0767         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data [shared sound-driver names] (2 bytes, to $0768)
SndMuteFlag = $0769         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200]
SndFrameDivider = $076A     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code [shared sound-driver names]
SndVolumeLimit = $076D      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (3 bytes, to $076F)
SndFrameDivCount = $0770    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0772         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 [shared sound-driver names] (6 bytes, to $0777)
SndSweepCh4 = $077A         ; sweep byte of channel 4 kept (format-1 data); written only [shared sound-driver names]
SndDrumKitOffset = $0784    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200]
SndPeriodOffset = $0786     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 [shared sound-driver names] (3 bytes, to $0788)
SndTriLinear = $0789        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200]
SndStoppedReg = $078A       ; register offset stored by the stop handler; written only [shared sound-driver names]
SndOctave = $078B           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 [shared sound-driver names] (3 bytes, to $078D)
SndTranspose = $078E        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command [shared sound-driver names] (3 bytes, to $0790)
SndNotePeriodLo = $0791     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) [shared sound-driver names] (3 bytes, to $0793)
SndNotePeriodHi = $0794     ; per channel: note period high byte [shared sound-driver names] (3 bytes, to $0796)
SndVolEnvelope = $0797      ; squares: volume envelope number (table), bit 7 = none; from the $D command [shared sound-driver names] (2 bytes, to $0798)
SndVolEnvDelay = $0799      ; squares: frames until the next envelope step (high nibble of the envelope byte) [shared sound-driver names] (2 bytes, to $079A)
SndVolEnvStep = $079B       ; squares: position in the volume envelope [shared sound-driver names] (2 bytes, to $079C)
SndVolEnvLoopCount = $079D  ; squares: repeats done of an envelope $FE loop [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (2 bytes, to $079E)
SndVolEnvLoopStep = $079F   ; squares: envelope loop start ($FD mark) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (2 bytes, to $07A0)
SndReleaseTime = $07A1      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) [shared sound-driver names] (2 bytes, to $07A2)
SndReleaseFraction = $07A3  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength [shared sound-driver names] (2 bytes, to $07A4)
SndFadeRate = $07A5         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer [shared sound-driver names] (2 bytes, to $07A6)
SndFadeTimer = $07A7        ; squares: counts down to the next fade step [shared sound-driver names] (2 bytes, to $07A8)
SndPeriodLoLast = $07A9     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume [shared sound-driver names] (2 bytes, to $07AA)
SndPitchEnvDelaySet = $07AB ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $07AC)
SndPitchEnvDelay = $07AD    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (2 bytes, to $07AE)
SndPitchEnvScale = $07AF    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $07B0)
SndPitchEnvelope = $07B1    ; squares: pitch envelope number (table), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $07B2)
SndPitchEnvStep = $07B3     ; squares: position in the pitch envelope [shared sound-driver names] (2 bytes, to $07B4)
SndPitchEnvLoopStep = $07B5 ; squares: pitch envelope loop start [shared sound-driver names] (2 bytes, to $07B6)
SndPitchEnvLoopCount = $07B7; squares: repeats done of a pitch envelope loop [shared sound-driver names] (2 bytes, to $07B8)
SndAltDuty = $07B9          ; squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode [shared sound-driver names] (2 bytes, to $07BA)
SndEchoMode = $07BB         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (2 bytes, to $07BC)
SndPeriodHistIndex = $07BD  ; squares: next slot (0-3) of the period history ring [shared sound-driver names] (2 bytes, to $07BE)
SndVolumeDrop = $07BF       ; squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start [shared sound-driver names] (2 bytes, to $07C0)
SndPeriodHistLo = $07C1     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo [shared sound-driver names] (8 bytes, to $07C8)
SndPeriodHistHi = $07C9     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200] (4 bytes, to $07CC)
SndRequest = $07CD          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound) [shared sound-driver names; addresses in this note are those of the reference copy, this copy is shifted by +$200]
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button) [shared sound-driver names]
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu [shared sound-driver names]
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld [shared sound-driver names] (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only [shared sound-driver names]
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only [shared sound-driver names] (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write [shared sound-driver names] (4 bytes, to $0FFF)
