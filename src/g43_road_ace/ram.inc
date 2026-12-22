; RAM names of Road Ace, from data/ram/g43_road_ace.txt

CurObjSlot = $16            ; object slot being worked on: DrawObjects loop index (LDX/STX), SpawnObject keeps the slot it found, InitObject copies it to EVTParent; also borrowed as a scratch index by map routines [shared kernel-misc names]
ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index [shared kernel-misc names]
IrqPpuAddrHi = $1C          ; default IRQ hook (installed by ProMain in IRQFunPtr) writes it to PPUADDR, then IrqPpuAddrLo [shared kernel-misc names]
IrqPpuAddrLo = $1D          ; default IRQ hook: second PPUADDR write [shared kernel-misc names]
IrqPPUCTRL = $20            ; default IRQ hook: written to PPUCTRL after the split [shared kernel-misc names]
IrqPPUMASK = $21            ; default IRQ hook: written to PPUMASK after the split [shared kernel-misc names]
IrqScrollX = $22            ; default IRQ hook: first PPUSCROLL write [shared kernel-misc names]
IrqScrollY = $23            ; default IRQ hook: second PPUSCROLL write [shared kernel-misc names]
FrameCounterMid = $27       ; middle byte of the 24-bit FrameCounter (NMIAPPFun adds the carry) [shared kernel-misc names]
FrameCounterHi = $28        ; high byte of the 24-bit FrameCounter [shared kernel-misc names]
NmiClearedBytes = $29       ; [g5] set to 0 by NMIAPPFun at every NMI, read nowhere (Bulls-eye, Pool Pro ...) [shared kernel-misc names] (3 bytes, to $002B)
OAMRotate = $38             ; OAM offset of the next sprite: DrawObjectSprites starts at it and adds $C4 per sprite, ClrACTFun adds $4C each frame (sprite rotation) [shared kernel-misc names]
NmiSavedSP = $39            ; NmiVramBurst/NmiVramBurstColumn: TSX/STX before using the stack page as a source, TXS after [shared kernel-misc names]
IRQFunPtrHi = $3B           ; high byte of IRQFunPtr (ProMain/SetVect) [shared kernel-misc names]
NMIFunPtrHi = $3D           ; high byte of NMIFunPtr (ProMain/SetVect) [shared kernel-misc names]
StageLayout = $4A           ; record byte 0: DrawStageNametables picks the nametable layout from bits 0-1 [shared load-stage names]
StageGfxBits = $4B          ; record byte 1: ORed into Reg2010_Shadow / $2010 by LoadStage [shared load-stage names]
StageChrBank0 = $4C         ; record byte 4: plus LaunchChrBase, to ChrBank0000 [shared load-stage names]
StageChrBank1 = $4D         ; record byte 5: plus LaunchChrBase, to ChrBank0800 [shared load-stage names]
StageFirstScreen = $4E      ; record bytes 8-9: number of the stage's first 1 KB screen; DrawNametable takes bank (n+$17)/8 and offset ((n+$17)&7)*1KB; QueueScreenBlock and CopyScreenAttribute add it too [shared load-stage names] (2 bytes, to $004F)
StagePalettePtr = $50       ; record bytes 10-11: palette data LoadStage copies to PaletteBuffer [shared load-stage names] (2 bytes, to $0051)
StageNumber = $52           ; set by the game before LoadStage, indexes the stage record table [shared load-stage names]
StageChrHiBits = $53        ; record byte 6: ORed into Reg2018_Shadow / $2018 [shared load-stage names]
StageRecordByte7 = $54      ; record byte 7, stored only [shared load-stage names]
StageStartNametable = $55   ; set by the game; LoadStage puts bits 0-1 in PPUCTRL_Shadow [shared load-stage names]
StageRecordByte3 = $56      ; record byte 3, stored only [shared load-stage names]
StageRecordByte2 = $57      ; record byte 2, stored only [shared load-stage names]
StageStartScrollY = $58     ; set by the game: LoadStage ScrollY = low nibble * 16, bit 4 selects the lower nametable [shared load-stage names]
StageStartScrollX = $59     ; set by the game: LoadStage ScrollX = low nibble * 16, bit 4 selects the right nametable [shared load-stage names]
MapNumber = $60             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records [shared map-scroller-b names]
CamScreenRow = $62          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow [shared map-scroller-b names]
CamScreenCol = $63          ; camera: screen column (compared with MapWidth) [shared map-scroller-b names]
MapScreenRow = $64          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*) [shared map-scroller-b names]
MapScreenCol = $65          ; map position: screen column [shared map-scroller-b names]
CamMetaRow = $66            ; camera: metatile row inside the screen [shared map-scroller-b names]
CamMetaCol = $67            ; camera: metatile column inside the screen [shared map-scroller-b names]
MapMetaRow = $68            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it) [shared map-scroller-b names]
MapMetaCol = $69            ; map position: metatile column (BuildMapRow steps it) [shared map-scroller-b names]
CamTileRow = $6A            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0) [shared map-scroller-b names]
CamTileCol = $6B            ; camera: nametable tile column [shared map-scroller-b names]
MapTileRow = $6C            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0) [shared map-scroller-b names]
MapTileCol = $6D            ; map position: tile column [shared map-scroller-b names]
MapHeight = $72             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom) [shared map-scroller-b names]
MapWidth = $73              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it) [shared map-scroller-b names]
MapBottomLimit = $74        ; map scroller library: map height limit, CheckMapBottomEdge subtracts it; never written here; dead code (nothing calls the map code) (2 bytes, to $0075)
MapScreenTable = $76        ; LoadMap header: pointer to the screen table (GetMapMetatile) [shared map-scroller-b names] (2 bytes, to $0077)
MapMetatileTable = $78      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it [shared map-scroller-b names] (2 bytes, to $0079)
MapBlockScreenTable = $7C   ; map header bytes 18-19 (+4 layout): pointer table read ($7C),Y in Fungi's map code [shared map-scroller-b names] (2 bytes, to $007D)
MapScreenInfoTable = $7E    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($7E),Y (scroll bits for UpdateScreenScrollFlags) [shared map-scroller-b names] (2 bytes, to $007F)
MapBlocks = $80             ; map header bytes 20-21 (+4 layout) [shared map-scroller-b names] (2 bytes, to $0081)
MapSpeedY = $82             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y [shared map-scroller-b names]
MapSpeedX = $83             ; horizontal scroll speed (signed), added to ScrollX and the camera X [shared map-scroller-b names]
MapScrollFlags = $84        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them [shared map-scroller-b names]
MapBank = $85               ; LoadMap header byte: bank of the map data, mapped by UpdateMapScroll/SpawnMapObjects [shared map-scroller-b names]
MapScrollRequest = $8B      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0 [shared map-scroller-b names]
MapRowPpuAddr = $8C         ; BuildMapRow: PPU address of the row strip ($0100), read by UploadMapRow [shared map-scroller-b names] (2 bytes, to $008D)
MapColPpuAddr = $8E         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn [shared map-scroller-b names] (2 bytes, to $008F)
CameraY = $90               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it [shared map-scroller-b names] (2 bytes, to $0091)
CameraX = $92               ; camera X in the map (low, high) [shared map-scroller-b names] (2 bytes, to $0093)
MapRightLimit = $94         ; map scroller library: map width limit, CheckMapRightEdge subtracts it; never written here; dead code (nothing calls the map code) (2 bytes, to $0095)
MapBlockBank = $98          ; bank of the screen info and block map, mapped for UpdateScreenScrollFlags and the block lookup [shared map-scroller-b names]
MapAttrPpuAddr = $99        ; PPU address (low, high) of the 8 attribute bytes UploadMapRow sends after the row strip (pulled from the stack page at $0140); this game's map layout has it here, its wrap flags at MapWrapFlags (2 bytes, to $009A)
MapWrapFlags = $9B          ; bit 6 wrap the map horizontally, bit 7 vertically: MoveMapCamera wraps CamScreenCol/Row at MapWidth/Height; LimitMapScrollX tests bit 6 (MapWrap of the shared layouts)
SprDrawY = $AF              ; Y position added to each sprite's Y offset by DrawSpriteRecord (DrawSpriteAt: from Y) [shared sprite-record names]
SprDrawX = $B1              ; X position added to each sprite's X offset by DrawSpriteRecord (DrawSpriteAt: from X); sprites more than 128 pixels from it are hidden [shared sprite-record names]
SprDrawFlip = $B4           ; AND #$21 then EORed into each sprite's attribute byte by DrawSpriteRecord (bit 5 priority, bit 0 palette); DrawSpriteAt 0 [shared sprite-record names; addresses in this note are those of the reference copy, this copy is shifted by +$6]
SprChrSetup = $B9           ; sprite CHR setup: high nibble added to every tile number by DrawSpriteRecord; for SetSpriteChrBanks bits 0-2 = number of 1 KB banks, bits 6-7 = first sprite bank slot; DrawSpriteAt $0C [shared sprite-record names; addresses in this note are those of the reference copy, this copy is shifted by +$6]
SndStreamPtr = $F0          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 [shared sound-driver names] (2 bytes, to $00F1)
SndPtr = $F2                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) [shared sound-driver names] (2 bytes, to $00F3)
SndScratch = $F4            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory [shared sound-driver names] (2 bytes, to $00F5)
SndTrackPtr = $F6           ; StartSoundTracks: start of the track's stream, first byte tested for format [shared sound-driver names] (2 bytes, to $00F7)
SndHeaderPtr = $F8          ; StartSoundTracks: sound header from the pointer table, ($F8),Y [shared sound-driver names] (2 bytes, to $00F9)
SndTrackCount = $FA         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track [shared sound-driver names]
SndPeriod = $FC             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) [shared sound-driver names] (2 bytes, to $00FD)
MapRowStrip = $0100         ; BuildMapRow writes the row's tiles here, UploadMapRow pulls them from S=$FF; DrawNametable also stages 64 bytes at a time here ($0100-$013F) for WriteStack64ToPpu (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn writes the column's tiles here (NmiVramBurstColumn); second half of DrawNametable's 64-byte chunk (32 bytes, to $013F)
AttrTableCopy = $0160       ; RAM copy of two attribute tables (64 bytes each, at +$40 for the second nametable): DrawNametable fills it, SetMetatileAttribute/CopyScreenAttributeShift edit it, BuildMapRow/Column queue it (at $0160 in this game, $0140 in the shared layouts) (128 bytes, to $01DF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow [shared kernel-misc names]
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase [shared kernel-misc names]
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame [shared kernel-misc names]
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index [shared kernel-misc names] (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 [shared kernel-misc names] (256 bytes, to $04FF)
SndMuteRequest = $0500      ; compared with SndMuteFlag only in never-run code (JSR ApplySoundMute when they differ); no write besides the RAM clear [shared sound-driver names]
SndNoteTimer = $0501        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 [shared sound-driver names] (6 bytes, to $0506)
SndChanSound = $0507        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) [shared sound-driver names] (6 bytes, to $050C)
SndChanTempo = $050D        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it [shared sound-driver names] (6 bytes, to $0512)
SndChanFlags = $0513        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte [shared sound-driver names] (6 bytes, to $0518)
SndLoopCount = $0519        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks [shared sound-driver names] (6 bytes, to $051E)
SndStreamLo = $0525         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) [shared sound-driver names] (6 bytes, to $052A)
SndStreamHi = $052B         ; per channel: stream position high byte [shared sound-driver names] (6 bytes, to $0530)
SndLoopStartLo = $0531      ; per channel: $FB loop point low byte, restored by $FE n [shared sound-driver names] (6 bytes, to $0536)
SndLoopStartHi = $0537      ; per channel: $FB loop point high byte [shared sound-driver names] (6 bytes, to $053C)
SndReturnLo = $0549         ; per channel: return address low byte of a $FD call [shared sound-driver names] (6 bytes, to $054E)
SndReturnHi = $054F         ; per channel: return address high byte of a $FD call [shared sound-driver names] (6 bytes, to $0554)
SndPeriodHiLast = $0555     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) [shared sound-driver names] (3 bytes, to $0557)
SndCurChannel = $0558       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver [shared sound-driver names]
SndChanVolume = $055B       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by the driver [shared sound-driver names] (2 bytes, to $055C)
SndCurRegOffset = $055D     ; APU register offset of the channel being updated (UpdateSoundChannels from the table); read by the stop handler [shared sound-driver names]
SndCurSound = $055E         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks [shared sound-driver names]
SndNoteLevel = $0561        ; per channel: volume nibble from the note byte or the $D command; entry 2 is the triangle's linear-counter setting, read by StartTriangleNote and the driver [shared sound-driver names] (3 bytes, to $0563)
SndTriangleTick = $0564     ; cleared by StartTriangleNote, counted up each frame for the triangle: every 16th frame lowers SndTriLinear by $40 [shared sound-driver names]
SndChanDuty = $0567         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data [shared sound-driver names] (2 bytes, to $0568)
SndMuteFlag = $0569         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver) [shared sound-driver names]
SndFrameDivider = $056A     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code [shared sound-driver names]
SndVolumeLimit = $056D      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) [shared sound-driver names] (3 bytes, to $056F)
SndFrameDivCount = $0570    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0572         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 [shared sound-driver names] (6 bytes, to $0577)
SndSweepCh4 = $057A         ; sweep byte of channel 4 kept (format-1 data); written only [shared sound-driver names]
SndDrumKitOffset = $0584    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes [shared sound-driver names]
SndPeriodOffset = $0586     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 [shared sound-driver names] (3 bytes, to $0588)
SndTriLinear = $0589        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames [shared sound-driver names]
SndStoppedReg = $058A       ; register offset stored by the stop handler; written only [shared sound-driver names]
SndOctave = $058B           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 [shared sound-driver names] (3 bytes, to $058D)
SndTranspose = $058E        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command [shared sound-driver names] (3 bytes, to $0590)
SndNotePeriodLo = $0591     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) [shared sound-driver names] (3 bytes, to $0593)
SndNotePeriodHi = $0594     ; per channel: note period high byte [shared sound-driver names] (3 bytes, to $0596)
SndVolEnvelope = $0597      ; squares: volume envelope number (table), bit 7 = none; from the $D command [shared sound-driver names] (2 bytes, to $0598)
SndVolEnvDelay = $0599      ; squares: frames until the next envelope step (high nibble of the envelope byte) [shared sound-driver names] (2 bytes, to $059A)
SndVolEnvStep = $059B       ; squares: position in the volume envelope [shared sound-driver names] (2 bytes, to $059C)
SndVolEnvLoopCount = $059D  ; squares: repeats done of an envelope $FE loop [shared sound-driver names] (2 bytes, to $059E)
SndVolEnvLoopStep = $059F   ; squares: envelope loop start ($FD mark) [shared sound-driver names] (2 bytes, to $05A0)
SndReleaseTime = $05A1      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) [shared sound-driver names] (2 bytes, to $05A2)
SndReleaseFraction = $05A3  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength [shared sound-driver names] (2 bytes, to $05A4)
SndFadeRate = $05A5         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer [shared sound-driver names] (2 bytes, to $05A6)
SndFadeTimer = $05A7        ; squares: counts down to the next fade step [shared sound-driver names] (2 bytes, to $05A8)
SndPeriodLoLast = $05A9     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume [shared sound-driver names] (2 bytes, to $05AA)
SndPitchEnvDelaySet = $05AB ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $05AC)
SndPitchEnvDelay = $05AD    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) [shared sound-driver names] (2 bytes, to $05AE)
SndPitchEnvScale = $05AF    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $05B0)
SndPitchEnvelope = $05B1    ; squares: pitch envelope number (table), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) [shared sound-driver names] (2 bytes, to $05B2)
SndPitchEnvStep = $05B3     ; squares: position in the pitch envelope [shared sound-driver names] (2 bytes, to $05B4)
SndPitchEnvLoopStep = $05B5 ; squares: pitch envelope loop start [shared sound-driver names] (2 bytes, to $05B6)
SndPitchEnvLoopCount = $05B7; squares: repeats done of a pitch envelope loop [shared sound-driver names] (2 bytes, to $05B8)
SndAltDuty = $05B9          ; squares: command: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode [shared sound-driver names] (2 bytes, to $05BA)
SndEchoMode = $05BB         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) [shared sound-driver names] (2 bytes, to $05BC)
SndPeriodHistIndex = $05BD  ; squares: next slot (0-3) of the period history ring [shared sound-driver names] (2 bytes, to $05BE)
SndVolumeDrop = $05BF       ; squares: subtracted from the envelope volume, raised to max 15 by the fade; 0 at note start [shared sound-driver names] (2 bytes, to $05C0)
SndPeriodHistLo = $05C1     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo [shared sound-driver names] (8 bytes, to $05C8)
SndPeriodHistHi = $05C9     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) [shared sound-driver names] (4 bytes, to $05CC)
SndRequest = $05CD          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound) [shared sound-driver names]
FrameCount = $0600          ; 16-bit frame counter: CountFrame +1 each frame; InitGameVars and ShowJumpResult reset it; drives the title blink, SpeedToPixelStep rounding, takeoff timing and the path replay (2 bytes, to $0601)
WorkIndex = $0602           ; loop variable reused by several routines: slide-in offset of RunJumpAttempt (+3 per frame to $5A/$78), path index of ClearPathEnd, block counter of DrawSpeedBar
ClearIndex = $0604          ; ClearPathEnd: entry being set to $FF, from (end - 4) up to WorkIndex; InitGameVars/RunJumpAttempt 0
Speed = $0606               ; car speed 0-$A0: DriveLoop adds 10 while A is held; MoveCar, CheckTakeoff, DrawCar, DrawSpeedBar read it
FlightSpeedX = $0608        ; horizontal speed on the ramp and in the air: CheckTakeoff sets (Speed / 10) * 7; MoveCar steps X by SpeedToPixelStep of it
FlightSpeedY = $060A        ; vertical speed in the air: CheckTakeoff (Speed / 10) * 7, MoveCar lowers it while rising and raises it while falling (frames / 12 steps)
Falling = $060B             ; MoveCar: 0 while the car rises, 1 once FlightSpeedY ran out
CarX = $060C                ; car X: InitGameVars/RunJumpAttempt $1A, MoveCar; DrawCar/DrawCarFrame/JudgeLanding/ShowJumpResult read it
CarY = $060E                ; car Y: $AA on the road, MoveCar moves it up the ramp and through the air until it reaches $AA again
DivQuotient = $0610         ; 16-bit dividend shifted into the quotient by the inline divide loops (DrawScore, MoveCar, SpeedToPixelStep, CheckTakeoff, DrawCar, DrawSpeedBar); also the result of SpeedToPixelStep and the frame-count subtraction operand (2 bytes, to $0611)
DivDivisor = $0612          ; divisor of the inline divides (10, 5, 12, $A0, 9, 7 ...); second subtraction operand in GetFramesSinceTakeoff and RecordCarPath (2 bytes, to $0613)
SpeedBarLimit = $0614       ; DrawSpeedBar: block count at which the current colour band ends (4, then plus WorkIndex)
DivRemainder = $0616        ; remainder of the inline divides (DrawScore ones digit, SpeedToPixelStep fraction, PlaceLandingPiece frame mod 9) (2 bytes, to $0617)
TempA = $0618               ; scratch: car frame number for DrawCarFrame (DrawCar), pixel step in MoveCar, landing X in JudgeLanding, path X in RecordCarPath/ShowJumpResult, divisor in DrawSpeedBar (2 bytes, to $0619)
TempB = $061A               ; scratch: path Y in RecordCarPath/ShowJumpResult, frame test in DrawCar, dividend in DrawCar (2 bytes, to $061B)
TempWord = $061C            ; scratch word: GetFramesSinceTakeoff result, path index in RecordCarPath, divide operands in SpeedToPixelStep/CheckTakeoff (2 bytes, to $061D)
DriveState = $0620          ; 0 waiting, 1 accelerating (A pressed, DriveLoop), 2 launched (CheckTakeoff): DriveLoop runs MoveCar only at 2
LastSpeed = $0622           ; CheckTakeoff: Speed of the previous check; launch when it stops changing
LandingOffset = $0624       ; PlaceLandingPiece: (frame count mod 9) * 2 tiles of the landing piece; JudgeLanding multiplies it by 8 for the window $61-$7A
TakeoffFrame = $0626        ; RecordTakeoffFrame: FrameCount when the car leaves the ramp; GetFramesSinceTakeoff subtracts it (2 bytes, to $0627)
LaunchFrame = $0628         ; CheckTakeoff: FrameCount at the launch; RecordCarPath indexes the path by frames since it (2 bytes, to $0629)
RampLeft = $062A            ; MoveCar: 1 once the takeoff frame is recorded (InitGameVars/RunJumpAttempt 0)
ResultSprite = $062C        ; sprite frame of the result banner: $0A win (JudgeLanding), $09 loss (SetLoseResult); drawn by ShowJumpResult
Attempts = $062E            ; jumps made: ShowJumpResult +1 (both counters reset after 99), drawn by DrawScore
Wins = $0630                ; landings on the piece: JudgeLanding +1 up to 99, drawn by DrawScore
ResultSprite2 = $0632       ; second result sprite: 5 win, 6 loss; ShowJumpResult draws it at $8C/$5A
PaletteSwapTemp = $0634     ; SwapPaletteBytes: holds PaletteBytes+$61 during the swap
RetryFlag = $0636           ; ShowJumpResult sets 1 when B is pressed; GameMain repeats RunJumpAttempt while it is set; RunJumpAttempt clears it
PathX = $0638               ; recorded car X per 2 frames since the launch (RecordCarPath, index < $E4), $FF = end (ClearPathEnd); ShowJumpResult replays it with four sprites (228 bytes, to $071B)
PathY = $071C               ; recorded car Y, same index as PathX (228 bytes, to $07FF)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button) [shared sound-driver names]
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu [shared sound-driver names]
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld [shared sound-driver names] (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only [shared sound-driver names]
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only [shared sound-driver names] (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write [shared sound-driver names] (4 bytes, to $0FFF)
