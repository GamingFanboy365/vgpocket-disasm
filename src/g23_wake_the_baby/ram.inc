; RAM names of Wake the Baby, from data/ram/g23_wake_the_baby.txt

JumpTablePtr = $10          ; JumpTableA pulls the caller's return address here and reads the .word table after the JSR; BuildMapRow/BuildMapColumn also count their 16 metatiles in $10 (2 bytes, to $0011)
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
MapNumber = $60             ; set by the game; LoadMap indexes the map table with it, SpawnMapObjects picks the object records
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
MapBank = $85               ; LoadMap header byte: bank of the map data, mapped at $8000 by UpdateMapScroll/SpawnMapObjects
MapScrollRequest = $8B      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0
MapRowPpuAddr = $8C         ; BuildMapRow: PPU address of the row strip ($0100), read by UploadMapRow (2 bytes, to $008D)
MapColPpuAddr = $8E         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $008F)
CameraY = $90               ; camera Y in the map (low, high): UpdateMapScroll adds MapSpeedY; DrawObjects/SpawnMapObjects subtract it (2 bytes, to $0091)
CameraX = $92               ; camera X in the map (low, high) (2 bytes, to $0093)
MapBlockBank = $98          ; bank of the screen info and block map, mapped for UpdateScreenScrollFlags and the block lookup
MapAttrRowPpuAddr = $99     ; PPU address (high $9A, low $99) of the attribute row UploadMapRow sends from the $0140 buffer; read only (nothing in the module writes it) (2 bytes, to $009A)
MapWrap = $9B               ; bit 6 wrap horizontally, bit 7 vertically (MoveMapCamera, never run); LimitMapScrollX/LimitMapScrollX_2 test it
SprDrawY = $AF              ; Y position added to each sprite's Y offset by DrawSpriteRecord (DrawSpriteAt: from Y)
SprDrawX = $B1              ; X position added to each sprite's X offset by DrawSpriteRecord (DrawSpriteAt: from X); sprites more than 128 pixels from it are hidden
SprDrawFlip = $B4           ; AND #$21 then EORed into each sprite's attribute byte by DrawSpriteRecord (bit 5 priority, bit 0 palette); DrawSpriteAt 0
SprChrSetup = $B9           ; sprite CHR setup: high nibble added to every tile number by DrawSpriteRecord; for SetSpriteChrBanks bits 0-2 = number of 1 KB banks, bits 6-7 = first sprite bank slot; DrawSpriteAt $0C
PieceMapPtr = $BB           ; LoadLevel: pointer to the level's 64-cell piece map ($A56B table by level), copied to EVTDispX ($08A0) (2 bytes, to $00BC)
OccupancyMapPtr = $BF       ; LoadLevel: pointer to the level's occupancy map ($A001 table by level), copied to CellOccupied (2 bytes, to $00C0)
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
PlayState = $0801           ; jump table index of PlayLevel: 0 run, 1 paused (UpdatePieces on Start), 2 cleared (CheckBabyOut), 3 time up (UpdateCryTimer), 4 exit, 5 all levels done (AdvanceLevel)
Level = $0802               ; InitGame 0, AdvanceLevel +1 (state 5 after $16); indexes LoadLevel's tables, drawn by DrawLevelNumber
BabyChoice = $0803          ; baby 0-2 chosen on the instruction screen (SelectBabyFromPad); picks the pram tiles, portraits and item times
HandX = $0805               ; hand cursor X (LoadLevel $50; MoveHandCursor +/-2; the slides move it with the piece); PickPieceAtCursor, UpdateItemColumn test it
HandY = $0806               ; hand cursor Y (LoadLevel $50)
MarkerX = $0807             ; X of the corner marker sprite of the picked piece (FindAnchorType*), moved 2 per frame by the slides
MarkerY = $0808             ; Y of the corner marker sprite
MoveDigits = $0809          ; MOVE counter: units, tens, hundreds (AddMove; LoadLevel 0) (3 bytes, to $080B)
AnchorCell = $0811          ; first cell of the picked piece (FindAnchorType*); the slides step it by 1 or 8 (MoveSelectedType*)
PickedCell = $0812          ; cell under the hand: column + row*8 (PickPieceAtCursor)
PickedColumn = $0813        ; (HandX - $20) / 24 (PickPieceAtCursor, DivideBy24)
PickedRow = $0814           ; (HandY - $18) / 24
SlideDir = $0815            ; slide direction set by MoveSelectedType*: 0 left/up, 2 right/down
SlideFrames = $0816         ; frames left of a slide, $0C at start; MoveSelectedType* moves the hand and marker 2 pixels per frame while it counts down
BannerTimer = $0818         ; LoadLevel $A1; ShowLevelBanner counts it down, PlayLevel shows the banner while it runs
CryFrameCount = $0819       ; UpdateCryTimer: frames up to $3C
TimeLeft = $081A            ; time left, 20 at LoadLevel; UpdateCryTimer -1 every 600 frames (state 3 at 0), items add to it (HandleItemSlot0/3/4, AddItem*Time); time bar and portrait follow it
CrySeconds = $081B          ; UpdateCryTimer: seconds up to 10
PortraitTime = $0820        ; TimeLeft value the baby's portrait was last drawn for (UpdateBabyPortrait, RedrawTimeBar)
WipePos = $0821             ; tile position of the wipe / reveal (InitGame $00A0): WipeScreenStep and RevealScreenStep step it, GetWipeColumn takes it mod 32 (2 bytes, to $0822)
WipeTileCount = $0823       ; WipeScreenStep: tiles covered in this call, stops at $14
ItemDrawIndex = $0830       ; UpdateItemColumn draws held item 0-4, one per frame, while it is below 5 (LoadLevel 0)
ItemSlot = $0831            ; item slot under the hand (UpdateItemColumn, FindItemSlotAtCursor), jump table index of HandleItemSlot
ItemHeld = $0832            ; six item slots, 1 = still held (InitGame); RemoveItem clears one; HandleItemSlot0-5 test them (6 bytes, to $0837)
RandomItemTimer = $0838     ; HandleItemSlot5: counts to 8, then a new random item (reloaded from RandomNext)
RandomItem = $0839          ; HandleItemSlot5: random item 0-4 (RandomSeed & 7, & 3 above 4); jump table index for AddItem0Time-AddItem4Time
RandomItemSprite = $083A    ; HandleItemSlot5: sprite of the random item (table $AD3F), LoadLevel $21
CellOccupied = $0860        ; 8x8 floor cells, nonzero = taken (LoadLevel copies the level's map; the slides move the marks); PickPieceAtCursor reads the piece type there, CheckBabyOut tests cell $1F (64 bytes, to $089F)
WorkByte = $08E0            ; scratch: DivideBy24 dividend/remainder, GetWipeColumn result, target cell of a slide, time-bar loop counter (RedrawTimeBar)
OldTimeLeft = $08E3         ; TimeLeft before an item changed it (HandleItemSlot*), RedrawTimeBar redraws the bar from it
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
