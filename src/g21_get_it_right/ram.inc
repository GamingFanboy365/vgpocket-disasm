; RAM names of Get it Right, from data/ram/g21_get_it_right.txt

JumpTablePtr = $10          ; JumpTableA pulls the caller's return address here and reads the .word table after the JSR; BuildMapRowFull/BuildMapColumnFull also count their metatiles in $10 (2 bytes, to $0011)
JumpTarget = $12            ; JumpTableA: the entry chosen by A, then JMP ($0012) (2 bytes, to $0013)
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
CamScreenRow = $62          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow
CamScreenCol = $63          ; camera: screen column (compared with MapWidth)
MapScreenRow = $64          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*)
MapScreenCol = $65          ; map position: screen column
CamMetaRow = $66            ; camera: metatile row inside the screen
CamMetaCol = $67            ; camera: metatile column inside the screen
MapMetaRow = $68            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it)
MapMetaCol = $69            ; map position: metatile column (BuildMapRow steps it)
CamTileRow = $6A            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0)
CamTileCol = $6B            ; camera: nametable tile column
MapTileRow = $6C            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0)
MapTileCol = $6D            ; map position: tile column
MapHeight = $72             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom)
MapWidth = $73              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it)
MapScreenTable = $76        ; LoadMap header: pointer to the screen table (GetMapMetatile) (2 bytes, to $0077)
MapMetatileTable = $78      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it (2 bytes, to $0079)
MapBlockScreenTable = $7C   ; map header bytes 18-19 (+4 layout): pointer table read ($7C),Y in Fungi's map code (2 bytes, to $007D)
MapScreenInfoTable = $7E    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($7E),Y (scroll bits for UpdateScreenScrollFlags) (2 bytes, to $007F)
MapBlocks = $80             ; map header bytes 20-21 (+4 layout) (2 bytes, to $0081)
MapSpeedY = $82             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y
MapSpeedX = $83             ; horizontal scroll speed (signed), added to ScrollX and the camera X
MapScrollFlags = $84        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them
MapScrollRequest = $8B      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0
MapRowPpuAddr = $8C         ; BuildMapRow: PPU address of the row strip ($0100), read by UploadMapRow (2 bytes, to $008D)
MapColPpuAddr = $8E         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $008F)
CameraY = $90               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it (2 bytes, to $0091)
CameraX = $92               ; camera X in the map (low, high) (2 bytes, to $0093)
MapAttrRowPpuAddr = $99     ; PPU address (low $99, high $9A) of the attribute row: BuildMapRowFull stores it with the 8 bytes it copies to $0140, UploadMapRow sends them there (2 bytes, to $009A)
MapWrap = $9B               ; bit 6 wrap horizontally, bit 7 vertically (MoveMapCamera, never run); not written in this module
SprDrawY = $AF              ; Y position added to each sprite's Y offset by DrawSpriteRecord (DrawSpriteAt: from Y)
SprDrawX = $B1              ; X position added to each sprite's X offset by DrawSpriteRecord (DrawSpriteAt: from X); sprites more than 128 pixels from it are hidden
SprDrawFlip = $B4           ; AND #$21 then EORed into each sprite's attribute byte by DrawSpriteRecord (bit 5 priority, bit 0 palette); DrawSpriteAt 0
SprChrSetup = $B9           ; sprite CHR setup: high nibble added to every tile number by DrawSpriteRecord; for SetSpriteChrBanks bits 0-2 = number of 1 KB banks, bits 6-7 = first sprite bank slot; DrawSpriteAt $0C
SndStreamPtr = $F0          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 (2 bytes, to $00F1)
SndPtr = $F2                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) (2 bytes, to $00F3)
SndScratch = $F4            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory (2 bytes, to $00F5)
SndTrackPtr = $F6           ; StartSoundTracks: start of the track's stream, first byte tested for format (2 bytes, to $00F7)
SndHeaderPtr = $F8          ; StartSoundTracks: sound header from the pointer table, ($F8),Y (2 bytes, to $00F9)
SndTrackCount = $FA         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track
SndPeriod = $FC             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) (2 bytes, to $00FD)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by UploadMapRow through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here (UploadMapColumn) (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) (128 bytes, to $01BF)
MenuArg2018 = $01FD         ; left on the stack by the menu; ProMain copies it to Reg2018_Shadow
MenuArgChrBase = $01FE      ; left on the stack by the menu; ProMain copies it to LaunchChrBase
MenuArgSubGame = $01FF      ; left on the stack by the menu; ProMain copies it to LaunchSubGame
OAMSprites = $0200          ; the OAMBuffer page as a table (OAMBuffer keeps $0200): ClrACTFun hides sprites 1-63 (+4k), DrawObjectSprites writes tile +1, attribute +2, X +3 at the OAMRotate index (256 bytes, to $02FF)
PaletteBytes = $0400        ; the PaletteBuffer page as a table (PaletteBuffer keeps $0400; UploadPalette DMAs all 256 bytes to $3F00): LoadStage puts the two bytes of each colour at +x and +$80+x, background colour to +8/+$10/+$18 (256 bytes, to $04FF)
SndMuteRequest = $0500      ; compared with SndMuteFlag only in never-run code at $8158 (JSR ApplySoundMute when they differ); no write besides the RAM clear
SndNoteTimer = $0501        ; per channel: frames left of the current note; StartSoundTracks 1, SetNoteLength = length x SndChanTempo; UpdateSoundChannel counts it down and reads the stream at 0 (6 bytes, to $0506)
SndChanSound = $0507        ; per channel: sound number playing (0 = free); StartSoundTracks takes a channel only if the new sound >= it; StopAllSound/request $FE clear; EndChannelSound 0; GetChannelRegOffset tests +4 (channel 4 busy -> channel 0 does not write) (6 bytes, to $050C)
SndChanTempo = $050D        ; per channel: frames per length unit, from $D command / format-1 length byte; SetNoteLength multiplies by it (6 bytes, to $0512)
SndChanFlags = $0513        ; per channel: bit 0 stream format 1, bits 1-2 release phase (CheckNoteRelease), bit 3 loop active, bit 5 inside a $FD call, bit 6 rest, bit 7 sweep/drum kit; StartSoundTracks sets bit 0 from the first stream byte (6 bytes, to $0518)
SndLoopCount = $0519        ; per channel: repeats done for $FE n (RunChannelFlowCommand), cleared at the end and by StartSoundTracks (6 bytes, to $051E)
SndStreamLo = $0525         ; per channel: stream position low byte (StartSoundTracks, SaveChannelStreamPos, ReadChannelStreamPtr; to $F0 by UpdateSoundChannel) (6 bytes, to $052A)
SndStreamHi = $052B         ; per channel: stream position high byte (6 bytes, to $0530)
SndLoopStartLo = $0531      ; per channel: $FB loop point low byte, restored by $FE n (6 bytes, to $0536)
SndLoopStartHi = $0537      ; per channel: $FB loop point high byte (6 bytes, to $053C)
SndReturnLo = $0549         ; per channel: return address low byte of a $FD call (6 bytes, to $054E)
SndReturnHi = $054F         ; per channel: return address high byte of a $FD call (6 bytes, to $0554)
SndPeriodHiLast = $0555     ; per channel: last value written to SQx_HI (WriteChannelPeriodRegs; $F8 from StartSoundTracks); WriteChannelPeriod skips the write when unchanged. Written with X = 4/5 too ($0559/$055A) (3 bytes, to $0557)
SndCurChannel = $0558       ; channel being updated (UpdateSoundChannels STX), reloaded into X/Y all over the driver
SndChanVolume = $055B       ; squares: current volume (SetChannelVolume), limited by SndVolumeLimit in RefreshChannelVolume; faded by $83BA (2 bytes, to $055C)
SndCurRegOffset = $055D     ; APU register offset of the channel being updated (UpdateSoundChannels from the table at $8DC7); read by the stop handler at $8C58
SndCurSound = $055E         ; sound number being started (StartSound, PlayDmcSample), read by StartSoundTracks
SndNoteLevel = $0561        ; per channel: volume nibble from the note byte ($864A) or the $D command ($8971); entry 2 is the triangle's linear-counter setting ($89BD), read by StartTriangleNote and $821D (3 bytes, to $0563)
SndTriangleTick = $0564     ; cleared by StartTriangleNote, counted up each frame for the triangle ($821D): every 16th frame lowers SndTriLinear by $40
SndChanDuty = $0567         ; squares: duty/volume-mode bits ORed into SQx_VOL (RefreshChannelVolume); from the $D command and format-1 data (2 bytes, to $0568)
SndMuteFlag = $0569         ; nonzero: UpdateSoundChannel plays only sound $27, RestoreChannelVolume writes volume 0; read only (no write in the driver)
SndFrameDivider = $056A     ; cleared by StopAllSound; compared with SndFrameDivCount only in never-run code at $8142
SndVolumeLimit = $056D      ; per channel: subtracted from the volume in RefreshChannelVolume; StartSoundTracks 0, $FA command, $D command (= SndNoteLevel) (3 bytes, to $056F)
SndFrameDivCount = $0570    ; sound driver: set to 0 by the stream command that sets SndFrameDivider, counted up to it only in the driver's other entry; both are dead code (no song has the command)
SndChanMode = $0572         ; per channel: bit 4 pitch envelope on, bit 5 alternate duty from SndAltDuty, bit 7 no envelope / triangle hold; StartSoundTracks 0 (6 bytes, to $0577)
SndSweepCh4 = $057A         ; sweep byte of channel 4 kept at $85FB (format-1 data); written only
SndDrumKitOffset = $0584    ; $E command: 3, $0F or $1B; added to the drum number for DMC kit notes ($8562)
SndPeriodOffset = $0586     ; per channel: signed period offset (bit 7 = add), ApplyPeriodOffset; StartSoundTracks 0 (3 bytes, to $0588)
SndTriLinear = $0589        ; last TRI_LINEAR value (StartTriangleNote), lowered by $40 every 16 frames at $821D
SndStoppedReg = $058A       ; register offset stored by the stop handler at $8C58; written only
SndOctave = $058B           ; per channel: SetNotePeriod shifts the note period right (5 - value) times; command values 0-5 at $89C4 (3 bytes, to $058D)
SndTranspose = $058E        ; per channel: added to the note index (bit 7 = negative) in SetNotePeriod; command at $8A66 (3 bytes, to $0590)
SndNotePeriodLo = $0591     ; per channel: note period low byte (SetNotePeriod), base of the pitch envelope (Add/SubtractPitchStep) (3 bytes, to $0593)
SndNotePeriodHi = $0594     ; per channel: note period high byte (3 bytes, to $0596)
SndVolEnvelope = $0597      ; squares: volume envelope number (table at $8E45), bit 7 = none; from the $D command (2 bytes, to $0598)
SndVolEnvDelay = $0599      ; squares: frames until the next envelope step (high nibble of the envelope byte) (2 bytes, to $059A)
SndVolEnvStep = $059B       ; squares: position in the volume envelope (2 bytes, to $059C)
SndVolEnvLoopCount = $059D  ; squares: repeats done of an envelope $FE loop (2 bytes, to $059E)
SndVolEnvLoopStep = $059F   ; squares: envelope loop start ($FD mark) (2 bytes, to $05A0)
SndReleaseTime = $05A1      ; squares: note time left at which the release starts (SetNoteLength, CheckNoteRelease) (2 bytes, to $05A2)
SndReleaseFraction = $05A3  ; squares: release point in 16ths of the note length ($D command), ScaleNoteLength (2 bytes, to $05A4)
SndFadeRate = $05A5         ; squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $05A6)
SndFadeTimer = $05A7        ; squares: counts down to the next fade step ($8389, $83BA) (2 bytes, to $05A8)
SndPeriodLoLast = $05A9     ; squares: last value written to SQx_LO (WriteChannelPeriodRegs), rewritten by RestoreChannelVolume (2 bytes, to $05AA)
SndPitchEnvDelaySet = $05AB ; squares: start delay of the pitch envelope, copied to SndPitchEnvDelay by SetNoteLength; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $05AC)
SndPitchEnvDelay = $05AD    ; squares: frames until the next pitch envelope step, $FF = ended (UpdatePitchEnvelope) (2 bytes, to $05AE)
SndPitchEnvScale = $05AF    ; squares: multiplier of the pitch step (ScalePitchStep); written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $05B0)
SndPitchEnvelope = $05B1    ; squares: pitch envelope number (table at $8E45), UpdatePitchEnvelope; written only by the stream's pitch command, which no song here has (dead code) (2 bytes, to $05B2)
SndPitchEnvStep = $05B3     ; squares: position in the pitch envelope (2 bytes, to $05B4)
SndPitchEnvLoopStep = $05B5 ; squares: pitch envelope loop start (2 bytes, to $05B6)
SndPitchEnvLoopCount = $05B7; squares: repeats done of a pitch envelope loop (2 bytes, to $05B8)
SndAltDuty = $05B9          ; squares: command at $8A34: high nibble alternate duty, bit 0/1 switch to it (SetAltDutyFlagFromBit0/1), bits 2-3 release mode (2 bytes, to $05BA)
SndEchoMode = $05BB         ; squares: $80 = off (StartSoundTracks); low nibble echo delay into the period history, bit 4 doubles it, bit 6 fill the history (StorePeriodHistory) (2 bytes, to $05BC)
SndPeriodHistIndex = $05BD  ; squares: next slot (0-3) of the period history ring (2 bytes, to $05BE)
SndVolumeDrop = $05BF       ; squares: subtracted from the envelope volume, raised to max 15 by the fade at $83A2; 0 at note start (2 bytes, to $05C0)
SndPeriodHistLo = $05C1     ; period history ring, low bytes: 4 per square (channel 1 at +4), StorePeriodHistory; read back as an echo at $837B (8 bytes, to $05C8)
SndPeriodHistHi = $05C9     ; period history ring, high bytes (channel 0; channel 1's four, index 4-7, land on $05CD-$05D0) (4 bytes, to $05CC)
SndRequest = $05CD          ; sound request written by the game: $FF none, $FE stop all, else request number (UpdateSound, StartRequestedSound)
PieceSocket = $0600         ; socket (0-5) each of the five pieces sits on, from $C25F[level*8] (InitLevelState); AnimatePieceMove sets the target socket; solved when piece n is on socket n (CheckPuzzleSolved) (5 bytes, to $0604)
SocketX = $0605             ; X of sockets 0-5 (InitLevelState constants), where DrawPieces / UpdatePieceFlash draw a piece and FindPieceUnderCursor tests the cursor (6 bytes, to $060A)
SocketY = $060B             ; Y of sockets 0-5 (6 bytes, to $0610)
MoveStepToggle = $0611      ; AnimatePieceMove: flips 0/1 every frame and is added to MovePathStep (a step every other frame)
MessageTimer = $0612        ; frames ShowLevelDone / ShowTimeUp wait ($30 at InitLevelState)
FlashTimer = $0613          ; UpdatePieceFlash: counts 12 down; at 0 sets bit 0 of every PieceState; below 6 the other frame set ($C1BA)
InitByte0614 = $0614        ; set to 5 by InitLevelState, never read
Lives = $0615               ; PlayGame 3; HandleTimeUp -1; DrawLifeIcons draws Lives-1 blocks and sets status 5 at 0
CursorPiece = $0616         ; piece under the cursor (FindPieceUnderCursor), 5 = none; StartPieceMove moves it
EmptySocket = $0617         ; the free socket (5 at InitLevelState); StartPieceMove tests its link bit, AnimatePieceMove sets it to the moved piece's old socket
Level = $0618               ; PlayGame 0, HandleLevelSolved +1 (20 levels); indexes $C25F/$C1BF and the picture table $C77F
PlayStatus = $0619          ; RunPlayFrame's dispatch: 0 play, 1 level solved (CheckPuzzleSolved), 2 time up (UpdateClock), 3/4 all done, 5 game over (DrawLifeIcons)
PieceState = $061A          ; state of pieces 0-4: 0 at InitLevelState; bit 0 set by UpdatePieceFlash; 1 = resting (drawn by DrawPieces); StartPieceMove +1; 3 = moving (AnimatePieceMove, +1 at the end) (5 bytes, to $061E)
CursorX = $0620             ; cursor X ($80 at InitLevelState), ReadCursorPad moves it one pixel
CursorY = $0621             ; cursor Y ($80)
CursorSprite = $0622        ; cursor sprite: $1E, or $1F over a piece (FindPieceUnderCursor); DrawCursor
MoveFromSocket = $0625      ; socket the moving piece leaves (StartPieceMove); GetMovePath picks the path tables by it
MoveToSocket = $0626        ; socket it moves to (the empty socket); row of the path tables (x16) in AnimatePieceMove
MovePathStep = $0627        ; AnimatePieceMove: position along the path, 0-15, sprite $13 drawn at the path's X/Y
WorkX = $062A               ; scratch: sprite X (UpdatePieceFlash, AnimatePieceMove, DrawPieces), piece counter (CheckPuzzleSolved), lives counter (DrawLifeIcons)
WorkY = $062B               ; scratch: sprite Y (UpdatePieceFlash, AnimatePieceMove), block position (DrawLifeIcons)
FlashPieceIndex = $062C     ; UpdatePieceFlash: piece loop 0-4
MovingPieceIndex = $062D    ; AnimatePieceMove: number of the piece whose state is 3
MovingPiece = $062E         ; StartPieceMove: piece that moves; AnimatePieceMove sets its PieceSocket
SocketLinks = $0630         ; per socket: bit n set if a piece there can move to socket n ($C1BF[level*8], InitLevelState; StartPieceMove) (6 bytes, to $0635)
BoardSrcOffset = $0640      ; offset of the level's picture in the stage screen (GetBoardSource from $C77F, GetBoardBlockSource adds row/column); QueueBoardBlock source (2 bytes, to $0641)
BoardPpuAddr = $0642        ; PPU address of the block (DrawBoard base, GetBoardBlockTarget); QueueBoardBlock target (2 bytes, to $0643)
BoardColumn = $0644         ; DrawBoard: block column 0-12 in steps of 4
BoardRow = $0645            ; DrawBoard: block row 0-6
BoardGfxSet = $0648         ; SetBoardGraphics: which set (level 0 or 13) is loaded, so it loads only on a change
ClockFrames = $064A         ; UpdateClock: frames, a clock step every $3C
ClockDigits = $064B         ; clock digits (ones, tens, hundreds = 0, 5, 1: 150) counted down by UpdateClock; 000 sets status 2 (3 bytes, to $064D)
LevelOnesDigit = $064E      ; DrawLevelNumber: ones digit of level + 1
LevelTensDigit = $064F      ; DrawLevelNumber: tens digit
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
