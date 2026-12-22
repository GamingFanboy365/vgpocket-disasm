; RAM names of Go Bang, from data/ram/g32_go_bang.txt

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
MapNumber = $5C             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records [shared map-scroller names]
CamScreenRow = $5E          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow [shared map-scroller names]
CamScreenCol = $5F          ; camera: screen column (compared with MapWidth) [shared map-scroller names]
MapScreenRow = $60          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*) [shared map-scroller names]
MapScreenCol = $61          ; map position: screen column [shared map-scroller names]
CamMetaRow = $62            ; camera: metatile row inside the screen [shared map-scroller names]
CamMetaCol = $63            ; camera: metatile column inside the screen [shared map-scroller names]
MapMetaRow = $64            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it) [shared map-scroller names]
MapMetaCol = $65            ; map position: metatile column (BuildMapRow steps it) [shared map-scroller names]
CamTileRow = $66            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0) [shared map-scroller names]
CamTileCol = $67            ; camera: nametable tile column [shared map-scroller names]
MapTileRow = $68            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0) [shared map-scroller names]
MapTileCol = $69            ; map position: tile column [shared map-scroller names]
MapHeight = $6E             ; LoadMap header byte 0: map height in screens (MoveMapCamera, DrawMapEdgeBottom) [shared map-scroller names]
MapWidth = $6F              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it) [shared map-scroller names]
MapBottomLimit = $70        ; LoadMap header bytes 2-3: CheckMapBottomEdge subtracts it [shared map-scroller names] (2 bytes, to $0071)
MapScreenTable = $72        ; LoadMap header: pointer to the screen table (GetMapMetatile) [shared map-scroller names] (2 bytes, to $0073)
MapMetatileTable = $74      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it [shared map-scroller names] (2 bytes, to $0075)
MapPalettePtr = $76         ; LoadMap header: palette data copied to PaletteBuffer by LoadMap [shared map-scroller names] (2 bytes, to $0077)
MapHeaderWord78 = $78       ; LoadMap header word, stored only in the decoded code (never-run library code reads ($78),Y) [shared map-scroller names] (2 bytes, to $0079)
MapScreenInfoTable = $7A    ; LoadMap header: per-screen info bytes, GetMapScreenInfo reads ($7A),Y (scroll bits for UpdateScreenScrollFlags) [shared map-scroller names] (2 bytes, to $007B)
MapHeaderWord7C = $7C       ; LoadMap header word, stored only in the decoded code (never-run library code adds it as a base) [shared map-scroller names] (2 bytes, to $007D)
MapSpeedY = $7E             ; vertical scroll speed (signed), ApplyMapScroll adds it to ScrollY, UpdateMapScroll to the camera Y [shared map-scroller names]
MapSpeedX = $7F             ; horizontal scroll speed (signed), added to ScrollX and the camera X [shared map-scroller names]
MapScrollFlags = $80        ; scroll permissions from the screen info byte (UpdateScreenScrollFlags; bits 0-1 at a column boundary, 2-3 at a row boundary); ApplyMapScroll and LimitMapScrollX test them [shared map-scroller names]
MapBank = $81               ; LoadMap header byte: bank of the map data, mapped by UpdateMapScroll/SpawnMapObjects [shared map-scroller names]
MapGfxBits = $82            ; LoadMap: ORed into Reg2010_Shadow [shared map-scroller names]
MapChrBank0 = $83           ; LoadMap: plus LaunchChrBase, to ChrBank0000 [shared map-scroller names]
MapChrBank1 = $84           ; LoadMap: plus LaunchChrBase, to ChrBank0800 [shared map-scroller names]
MapChrHiBits = $85          ; LoadMap: ORed into Reg2018_Shadow [shared map-scroller names]
MapHeaderByte = $86         ; LoadMap header byte after MapChrHiBits, stored only [shared map-scroller names]
MapScrollRequest = $87      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0 [shared map-scroller names]
MapRowPpuAddr = $88         ; BuildMapRow: PPU address of the row strip ($0100), read by NmiVramBurst [shared map-scroller names] (2 bytes, to $0089)
MapColPpuAddr = $8A         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn [shared map-scroller names] (2 bytes, to $008B)
CameraY = $8C               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it [shared map-scroller names] (2 bytes, to $008D)
CameraX = $8E               ; camera X in the map (low, high) [shared map-scroller names] (2 bytes, to $008F)
MapRightLimit = $90         ; LoadMap header bytes 4-5: CheckMapRightEdge subtracts it [shared map-scroller names] (2 bytes, to $0091)
MapClearedWord = $92        ; cleared by LoadMap, no other use in the scroller [shared map-scroller names] (2 bytes, to $0093)
MapInfoBank = $94           ; bank mapped for UpdateScreenScrollFlags (screen info) and for the block lookup through MapHeaderWord78/7C; not written by the decoded scroller [shared map-scroller names]
MapWrapFlags = $95          ; bit 6 wrap the map horizontally, bit 7 vertically (MoveMapCamera wraps CamScreenCol/Row at MapWidth/Height); bit 6 also turns LimitMapScrollX off [shared map-scroller names]
SprDrawY = $A9              ; Y position added to each sprite's Y offset by DrawSpriteRecord (DrawSpriteAt: from Y) [shared sprite-record names]
SprDrawX = $AB              ; X position added to each sprite's X offset by DrawSpriteRecord (DrawSpriteAt: from X); sprites more than 128 pixels from it are hidden [shared sprite-record names]
SprDrawFlip = $AE           ; AND #$21 then EORed into each sprite's attribute byte by DrawSpriteRecord (bit 5 priority, bit 0 palette); DrawSpriteAt 0 [shared sprite-record names]
SprChrSetup = $B3           ; sprite CHR setup: high nibble added to every tile number by DrawSpriteRecord; for SetSpriteChrBanks bits 0-2 = number of 1 KB banks, bits 6-7 = first sprite bank slot; DrawSpriteAt $0C [shared sprite-record names]
DigitOnes = $B5             ; scratch of the game: ones digit in DrawWinCount/DrawLoseCount/DrawDrawCount/DrawRoundCount; cursor column (PlacePlayerStone), stone colour (CollectRun*), best cell (BreakTieByCentreDistance/FindBestCell), row base (InvalidateScoresThroughCell), column (GetCentreDistance)
DigitTens = $B6             ; tens digit counted up by the Draw*Count routines; column (InvalidateScoresThroughCell), row (GetCentreDistance)
TieDistanceNew = $B7        ; BreakTieByCentreDistance: centre distance of the candidate cell X
TieDistanceBest = $B8       ; BreakTieByCentreDistance: centre distance of the best cell so far ($0818), compared with TieDistanceNew
CentreDistance = $B9        ; GetCentreDistance result: |row-7| + |column-6| of cell CentreCell
CentreRowDistance = $BA     ; GetCentreDistance: |row-7| before the column distance is added
CentreCell = $BB            ; GetCentreDistance input cell (BreakTieByCentreDistance stores X, then BestCell)
SndStreamPtr = $F0          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 [shared sound-driver names] (2 bytes, to $00F1)
SndPtr = $F2                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) [shared sound-driver names] (2 bytes, to $00F3)
SndScratch = $F4            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory [shared sound-driver names] (2 bytes, to $00F5)
SndTrackPtr = $F6           ; StartSoundTracks: start of the track's stream, first byte tested for format [shared sound-driver names] (2 bytes, to $00F7)
SndHeaderPtr = $F8          ; StartSoundTracks: sound header from the pointer table, ($F8),Y [shared sound-driver names] (2 bytes, to $00F9)
SndTrackCount = $FA         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track [shared sound-driver names]
SndPeriod = $FC             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) [shared sound-driver names] (2 bytes, to $00FD)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by NmiVramBurst through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips [shared map-scroller names] (32 bytes, to $011F)
MapColumnStrip = $0120      ; BuildMapColumn builds a column of tiles here (UploadMapColumn) [shared map-scroller names] (32 bytes, to $013F)
AttrTableCopy = $0140       ; RAM copy of the attribute tables of two nametables (DrawNametable copies 64 bytes to +0 or +$40 by the nametable; SetMetatileAttribute, CopyScreenAttribute, QueueScreenBlockX2 edit it and queue bytes to the PPU) [shared map-scroller names] (128 bytes, to $01BF)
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
SndFadeRate = $05A5         ; sound driver: squares: frames per fade step ($D command high nibble, min 1), reloads SndFadeTimer (2 bytes, to $05A6)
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
BoardTileArgs = $0802       ; QueueBoardTiles arguments copied to $02-$07 for QueueScreenBlock: PPU target lo/hi (+0/+1), screen source offset lo/hi (+2/+3), width and height in tiles (+4/+5); set by PlacePlayerStone, PlaceComputerStone, DrawRunStone, EraseRunStone, DrawDifficultyLabel (6 bytes, to $0807)
CursorX = $0808             ; player cursor X: InitRound $58, UpdatePlayerCursor moves it 16 px between $08 and $C8; PlacePlayerStone takes the column from it
CursorY = $0809             ; player cursor Y: InitRound $58, moved 16 px between $18 and $D8; PlacePlayerStone takes the row from it
LineBlockedBefore = $080A   ; ScoreLine*: 1 when the run is closed by the board edge or an opponent stone on the left/upper side, 0 when open
LineBlockedAfter = $080B    ; ScoreLine*: the same for the other end; added to LineBlockedBefore into LineBlockedEnds
LineScores = $080C          ; ScoreLine* scores per direction and colour (+0/+1 horizontal, +2/+3 vertical, +4/+5 anti-diagonal, +6/+7 diagonal; +colour index ScoreColourIndex) from the table at $D1BA; CombineCellScores reads even (computer) and odd (player) entries (8 bytes, to $0813)
LineRunLength = $0814       ; ScoreLine*: number of ScoreColour stones counted on both sides of the cell
LineBlockedEnds = $0815     ; ScoreLine*: 0-2 closed ends (2 = score 0 unless the run is four)
TurnState = $0816           ; 2 = player to move (InitRound, PlayRound after the computer's move), 1 = computer to move (PlacePlayerStone); PlayRound tests it
BestScore = $0817           ; FindBestCell: highest CellScore found so far
BestCell = $0818            ; cell the computer plays: PlayRound clears it before scoring, FindBestCell and BreakTieByCentreDistance set it; PlaceComputerStone and CheckFiveInRow read it
ScoreColourIndex = $0819    ; PlayRound: 0 while scoring computer stones, 1 for player stones; index into LineScores
ScoreSum = $081A            ; CombineCellScores: sum of the line scores / 4
ScoreMax = $081B            ; CombineCellScores: highest line score
InitRoundUnused1C = $081C   ; InitRound writes 0; no reader found
InitRoundUnused1D = $081D   ; InitRound writes $40; no reader found
LastStoneCell = $081E       ; cell of the last stone (PlacePlayerStone, PlaceComputerStone), read by InvalidateScoresThroughCell
ScoreColour = $081F         ; PlayRound: board value being scored (1 computer, 2 player), compared by ScoreLine*
RunCellsVertical = $0820    ; CollectRunVertical: cells of the run through the new stone (steps of 16); entry +4 nonzero = five (16 bytes, to $082F)
RunCellsHorizontal = $0830  ; CollectRunHorizontal: cells of the run (steps of 1); entry +4 nonzero = five (16 bytes, to $083F)
RunCellsDiagonalRest = $0841; CollectRunDiagonal list starts at $0840 (written as EVTYPosiL, a kernel name): its entries 1-15; entry 4 ($0844) nonzero = five (15 bytes, to $084F)
RunCellsAntiDiagonal = $0850; CollectRunAntiDiagonal: cells of the run (steps of 15); entry +4 nonzero = five (16 bytes, to $085F)
WinningCells = $0860        ; the five cells of the winning run copied by CollectRun*; DrawRunStone/EraseRunStone blink them, DrawRoundResultBanner and CheckFiveInRow take the colour of the first (5 bytes, to $0864)
BlinkTimer = $0871          ; CheckFiveInRow: frames 0-16 of each half of the winning-stones blink
BlinkCount = $0872          ; CheckFiveInRow: blinks done, the round ends after 16 (cleared with the game variables by InitRound)
TimerTens = $0874           ; move timer tens digit: InitRound/PlayRound 3, UpdateMoveTimer counts down; drawn by UpdateMoveTimer/DrawTimeCounter
TimerOnes = $0875           ; move timer ones digit (0-9), decremented every 30 frames by UpdateMoveTimer
TimerFrames = $0876         ; frames to the next timer step: 30 (InitRound, PlayRound), counted down by UpdateMoveTimer
WinCount = $0880            ; rounds won by the player: CheckFiveInRow INCs it when the five stones are not the computer's (board value 2); drawn by DrawWinCount
LoseCount = $0881           ; rounds lost: CheckFiveInRow, and UpdateMoveTimer when time runs out; drawn by DrawLoseCount
DrawnCount = $0882          ; drawn rounds (CheckDrawnRound), drawn by DrawDrawCount
RoundCount = $0883          ; rounds played: PlayRound INC at the end of a round, drawn by DrawRoundCount
Difficulty = $0884          ; 0 EASY, 1 HARD: RunDifficultyMenu toggles it with Up/Down, DrawDifficultyLabel
MenuSprite1 = $0885         ; RunDifficultyMenu: sprite drawn at $80/$A0 ($1B or $1D, highlighted label)
MenuSprite2 = $0886         ; RunDifficultyMenu: sprite drawn at $80/$B8 ($1E or $1C)
MenuFlagY = $0887           ; RunDifficultyMenu: Y of the flag sprite ($A0 EASY, $B8 HARD)
EmptyCellCount = $088B      ; CheckDrawnRound: empty cells counted over the board, round drawn below $30
WarningTimer = $088C        ; UpdateMoveTimer sets 5 with the time-warning sound; PlayRound counts it down and sends sound request $FE at 0
MoveCount = $088D           ; moves made: InitRound 0, PlacePlayerStone and PlayRound INC; CheckDrawnRound ends the round at $70
Board = $0900               ; board cells, index row*16 + column (13 columns, rows 1-13): 0 empty, 1 computer, 2 player; InitRound clears $0900-$09FE (256 bytes, to $09FF)
ComputerCellScore = $0A00   ; CombineCellScores: score of each cell for the computer's lines (max + sum/4); InitRound clears it (256 bytes, to $0AFF)
PlayerCellScore = $0B00     ; CombineCellScores: score of each cell for the player's lines (256 bytes, to $0BFF)
CellScore = $0C00           ; cached total score per cell (ComputerCellScore + PlayerCellScore, $FF/$F0 for a five): PlayRound skips cells with a cached score, FindBestCell picks the highest; InvalidateScoresThroughCell zeroes the lines through the last stone; InitRound sets entry $66 (centre, $0C66) to 5 (240 bytes, to $0CEF)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button) [shared sound-driver names]
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu [shared sound-driver names]
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld [shared sound-driver names] (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only [shared sound-driver names]
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only [shared sound-driver names] (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write [shared sound-driver names] (4 bytes, to $0FFF)
