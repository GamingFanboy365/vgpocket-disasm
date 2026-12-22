; RAM names of Sky Mission, from data/ram/g45_sky_mission.txt

ScreenOffset = $17          ; (from g5) DrawNametablesLayoutN store 0/1/2/3, DrawNametable/CopyScreenAttribute add it to StageFirstScreen; MapScreenIndex reuses it as the map screen index
QueueBlockArgs = $18        ; QueueScreenBlockBoth keeps the QueueScreenBlock arguments $02-$07 here (copies $18-$1C back before the second call) (5 bytes, to $001C)
FrameCounterMid = $2C       ; middle byte of the 24-bit FrameCounter (NMIAPPFun adds the carry)
FrameCounterHi = $2D        ; high byte of the 24-bit FrameCounter
NmiClearedBytes = $2E       ; [g5] set to 0 by NMIAPPFun at every NMI, read nowhere (Bulls-eye, Pool Pro ...) (3 bytes, to $0030)
OAMRotate = $3D             ; OAM offset of the next sprite: DrawObjectSprites starts at it and adds $C4 per sprite, ClrACTFun adds $4C each frame (sprite rotation)
NmiSavedSP = $3E            ; NmiVramBurst/NmiVramBurstColumn: TSX/STX before using the stack page as a source, TXS after
IRQFunPtrHi = $40           ; high byte of IRQFunPtr (ProMain/SetVect)
NMIFunPtrHi = $42           ; high byte of NMIFunPtr (ProMain/SetVect)
StageLayout = $4F           ; record byte 0: DrawStageNametables picks the nametable layout from bits 0-1
StageGfxBits = $50          ; record byte 1: ORed into Reg2010_Shadow / $2010 by LoadStage
StageChrBank0 = $51         ; record byte 4: plus LaunchChrBase, to ChrBank0000
StageChrBank1 = $52         ; record byte 5: plus LaunchChrBase, to ChrBank0800
StageFirstScreen = $53      ; record bytes 8-9: number of the stage's first 1 KB screen; DrawNametable takes bank (n+$17)/8 and offset ((n+$17)&7)*1KB; QueueScreenBlock and CopyScreenAttribute add it too (2 bytes, to $0054)
StagePalettePtr = $55       ; record bytes 10-11: palette data LoadStage copies to PaletteBuffer (2 bytes, to $0056)
StageNumber = $57           ; set by the game before LoadStage, indexes the stage record table
StageChrHiBits = $58        ; record byte 6: ORed into Reg2018_Shadow / $2018
StageRecordByte7 = $59      ; record byte 7, stored only
StageStartNametable = $5A   ; set by the game; LoadStage puts bits 0-1 in PPUCTRL_Shadow
StageRecordByte3 = $5B      ; record byte 3, stored only
StageRecordByte2 = $5C      ; record byte 2, stored only
StageStartScrollY = $5D     ; set by the game: LoadStage ScrollY = low nibble * 16, bit 4 selects the lower nametable
StageStartScrollX = $5E     ; set by the game: LoadStage ScrollX = low nibble * 16, bit 4 selects the right nametable
CamScreenRow = $63          ; camera: screen row (MoveMapCamera, compared with MapHeight); copied to MapScreenRow
CamScreenCol = $64          ; camera: screen column (compared with MapWidth)
MapScreenRow = $65          ; map position being drawn: screen row (GetMapScreenInfo, DrawMapEdge*)
MapScreenCol = $66          ; map position: screen column
CamMetaRow = $67            ; camera: metatile row inside the screen
CamMetaCol = $68            ; camera: metatile column inside the screen
MapMetaRow = $69            ; map position: metatile row (GetMapMetatile, BuildMapColumn steps it)
MapMetaCol = $6A            ; map position: metatile column (BuildMapRow steps it)
CamTileRow = $6B            ; camera: nametable tile row (ApplyMapScroll compares it; LoadMap 0)
CamTileCol = $6C            ; camera: nametable tile column
MapTileRow = $6D            ; map position: tile row (BuildMapColumn/Row, GetMapMetatile quadrant bit 0)
MapTileCol = $6E            ; map position: tile column
MapWidth = $74              ; LoadMap header byte 1: map width in screens (MapScreenIndex multiplies the row by it)
MapScreenTable = $77        ; LoadMap header: pointer to the screen table (GetMapMetatile) (2 bytes, to $0078)
MapMetatileTable = $79      ; LoadMap header: pointer to the metatiles (5 bytes each: four tiles and an attribute byte), GetMapMetatile adds it (2 bytes, to $007A)
MapScrollRequest = $8C      ; bit 7 ($80) = scrolling on (UpdateMapScroll, SpawnMapObjects run only then); ApplyMapScroll sets bits 0-3 (right, left, down, up) for MoveMapCamera / DrawMapEdge*; LoadStage/LoadMap 0
MapRowPpuAddr = $8D         ; BuildMapRow: PPU address of the row strip ($0100), read by NmiVramBurst (2 bytes, to $008E)
MapColPpuAddr = $8F         ; BuildMapColumn: PPU address of the column strip ($0120), read by UploadMapColumn (2 bytes, to $0090)
SprDrawY = $AD              ; Y position added to each sprite's Y offset by DrawSpriteRecord (DrawSpriteAt: from Y)
SprDrawX = $AF              ; X position added to each sprite's X offset by DrawSpriteRecord (DrawSpriteAt: from X); sprites more than 128 pixels from it are hidden
SprDrawFlip = $B2           ; AND #$21 then EORed into each sprite's attribute byte by DrawSpriteRecord (bit 5 priority, bit 0 palette); DrawSpriteAt 0
SprChrSetup = $B7           ; sprite CHR setup: high nibble added to every tile number by DrawSpriteRecord; for SetSpriteChrBanks bits 0-2 = number of 1 KB banks, bits 6-7 = first sprite bank slot; DrawSpriteAt $0C
LayoutPtr = $B9             ; LoadStageLayout: pointer from the stage table $B305 by CurrentStage - 1, read as LDA ($B9),Y with Y = LayoutReadIndex (2 bytes, to $00BA)
SndStreamPtr = $F0          ; pointer into the current channel's data stream, loaded from SndStreamLo/Hi by UpdateSoundChannel, read ($F0),Y by ParseCommandsFormat0/1 (2 bytes, to $00F1)
SndPtr = $F2                ; scratch: envelope table pointer (StepVolumeEnvelope, UpdatePitchEnvelope), jump pointer for JMP ($00F2) (command handlers, EndChannelSound), saved X/Y, multiplier (ScalePitchStep) (2 bytes, to $00F3)
SndScratch = $F4            ; StartSoundTracks saves X/Y here; ScaleNoteLength 16-bit product; loop counter in StorePeriodHistory (2 bytes, to $00F5)
SndTrackPtr = $F6           ; StartSoundTracks: start of the track's stream, first byte tested for format (2 bytes, to $00F7)
SndHeaderPtr = $F8          ; StartSoundTracks: sound header from the pointer table, ($F8),Y (2 bytes, to $00F9)
SndTrackCount = $FA         ; StartSoundTracks: header byte 0 (tracks - 1), counted down per track
SndPeriod = $FC             ; period being built: SetNotePeriod (note table), Add/SubtractPitchStep, ApplyPeriodOffset; written to the APU by WriteChannelPeriod(Regs) (2 bytes, to $00FD)
MapRowStrip = $0100         ; BuildMapRow builds a row of tiles here (copied by NmiVramBurst through the stack); conflicts with KERNEL-MISC ReturnStub, which holds where the module has no map strips (32 bytes, to $011F)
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
FrameCount = $0600          ; 16-bit, + 1 by CountFrames every title/play frame; cleared by InitGameVariables; low byte used for timing (AND #1/3/7/$0F/$1F) and as a random source (2 bytes, to $0601)
LoopIndex = $0602           ; entry number in the walks of the $0800 list (UpdateMovingEntries, DrawSpriteEntries, CheckPlayerBlockCollision, from $FF); cell column 1-16 in LoadStageLayout; frame 1-16 in CopyBackdropBand; shift index in UpdateHitEffects/UpdateRemovalEffects
LayoutUnused = $0603        ; cleared by LoadStageLayout ($A2BA) only, never read
CurType = $0604             ; type of the entry being handled (UpdateMovingEntries, DrawSpriteEntries; FindOverlappingEntry result in CheckPlayerContacts/CheckType11Contacts/CheckShotHits); cell row 0-10 in LoadStageLayout; low byte of the divisor (10, $3E8) in DrawStageNumber/DrawScore
DivisorHi = $0605           ; high byte of the divisor with CurType in DrawStageNumber/DrawScore; cleared by LoadStageLayout
CurrentStage = $0606        ; stage 1-10: InitGameVariables 1, AdvanceToNextStage + 1; LoadStageLayout picks the backdrop and the layout by it, DrawStageNumber shows it
PlayerX = $0608             ; player X: cell $18 of the layout (LoadStageLayout), UpdatePlayerMotion and the pad code move it; SetPlayerEntryPosition copies it to the type-0 entry
PlayerY = $060A             ; player Y (as PlayerX); compared with $B0 as the ground line
WorkWord = $060C            ; scratch: AddEnergy sum (16-bit, capped at $270F), SpeedToPixelStep quotient (ROL $060C/$060D), cell byte in LoadStageLayout, sprite number / counter value in the effects and CheckShotHits, argument copy in the Push* routines (2 bytes, to $060D)
Work2 = $060E               ; DrawStageNumber dividend (ROL $060E/$060F; $060F is never stored); nametable offset low byte in LoadStageLayout; entry index (FindEntryOfTypeAt) in CheckShotHits; sprite X in the effect loops (2 bytes, to $060F)
SpeedWork = $0610           ; SpeedToPixelStep: speed argument and quotient (ROL $0610/$0611, result in A); entry type (then x2) in CheckPlayerBlockCollision (2 bytes, to $0611)
DivWork = $0612             ; SpeedToPixelStep divisor ($78/4 = $1E, then $1E - remainder) and dividend (ROL $0612/$0613); X save in RemoveNthEntryOfType (2 bytes, to $0613)
ScanIndex = $0614           ; entry number in the list scans of RemoveNthEntryOfType/SetNthEntryPosition; UpdateMovingEntries type $10 uses ROL $0614,X / ROL $060C,X with X = TypeIndex+2
DivRemainder = $0616        ; remainder / dividend in DrawScore and SpeedToPixelStep; sprite number in UpdateHitEffects/UpdateRemovalEffects (2 bytes, to $0617)
Remainder = $061A           ; remainder in DrawStageNumber/DrawScore/SpeedToPixelStep ($061B only rotated); result of CountEntriesOfType; type-$16 count in UpdateMovingEntries (2 bytes, to $061B)
FireDirection = $061C       ; 0 up, 1 down, 2 left, 3 right from the pad (RunPlayScreen), InitPlayVariables 2; ApplyShotRecoil, new shots ($0D5E), player sprite in DrawSpriteEntries
LayoutEntryCount = $061E    ; LoadStageLayout: number of 3-byte entries written to the $0800 list (index * 3), $FF end mark after the last; InitPlayVariables 0
Score = $0620               ; 24-bit score: InitGameVariables 0, AddScore, DrawScore (five digits) (3 bytes, to $0622)
EntryX = $0623              ; X of the entry being handled (UpdateMovingEntries, DrawSpriteEntries, CheckPlayerBlockCollision); lowest byte of the 32-bit DrawScore dividend
ScoreWork = $0624           ; second byte of the DrawScore dividend (copy of Score+1)
EntryY = $0625              ; Y of the entry being handled; cell Y in LoadStageLayout; third byte of the DrawScore dividend
ScoreWorkTop = $0626        ; top byte of the DrawScore dividend, only rotated (ROL), never stored
PlayerSpeedX = $0628        ; player X speed 0-$78 (PushPlayerRight/Left, UpdatePlayerMotion, SpeedToPixelStep); on the title screen the X of the moving sprites
PlayerDirX = $0629          ; 0 = moving +X, 1 = -X (PushPlayerRight/Left, UpdatePlayerMotion bounces)
PlayerSpeedY = $062A        ; player Y speed 0-$78 (PushPlayerDown/Up, UpdatePlayerMotion)
PlayerDirY = $062B          ; 0 = moving down, 1 = up (PushPlayerDown/Up, UpdatePlayerMotion)
LayoutReadIndex = $062C     ; LoadStageLayout: Y index into the layout bytes, + 1 per cell; InitPlayVariables 0
PlayUnused = $062D          ; cleared by InitPlayVariables only, never read
CellOffset = $062E          ; LoadStageLayout: 16-bit nametable offset of the cell ($FFFE start, + 2 per cell, + $20 per row) for QueueCellBlock; $062E is also the shift index of RemoveType0E/0F/15/16Entry and RemoveShotEntry (2 bytes, to $062F)
LayoutFrameToggle = $0630   ; LoadStageLayout: bit 3 of LayoutEntryCount; when it changes EndFrame is run (a frame every 8 entries)
ArgX = $0632                ; X argument of AppendEntry/SetNthEntryPosition (0 keeps the old X); sprite Y in the effect loops
ArgY = $0634                ; Y argument of AppendEntry/SetNthEntryPosition (0 keeps the old Y)
ContactY = $0636            ; CheckPlayerBlockCollision: 2 = block (or ground) below the player, 1 = block above, 0 none; RunPlayScreen clears it each frame; UpdatePlayerMotion, ApplyShotRecoil, DrawSpriteEntries
ContactX = $0638            ; CheckPlayerBlockCollision: 1 = block on the left (UpdatePlayerMotion puts X at BoxRight + 1), 2 = on the right (BoxLeft - 1)
FireFrames = $063A          ; 3 when a shot is fired (RunPlayScreen); DrawSpriteEntries counts it down and shows the firing frame meanwhile
CountType = $0640           ; CountEntriesOfType: the type counted
ArgType = $0642             ; type argument of RemoveNthEntryOfType/AppendEntry/SetNthEntryPosition
ArgNth = $0644              ; n of the entry to remove/update (TypeIndex + type - $0E, or X for types 4/7), counted down while scanning; AppendEntry list index
NewEntryType = $0646        ; SetNthEntryPosition writes it over the entry's type when not 0; only ever set to 0 (InitPlayVariables, SetNthEntryPosition)
WalkIndex = $0648           ; shot/entry number in CheckShotHits and CheckType11Contacts, effect number in UpdateHitEffects/UpdateRemovalEffects
WalkEnd = $064A             ; count + 1 for CheckShotHits/CheckType11Contacts loops; shift index in UpdateMovingEntries removals
FindType = $064C            ; type argument of FindOverlappingEntry/FindEntryOfTypeAt
OtherType = $0650           ; FindOverlappingEntry: type of the entry compared ($18 for the player)
CountIndex = $0652          ; CountEntriesOfType: entry number in the list scan
FindIndex = $0656           ; entry number in the scans of FindOverlappingEntry and FindEntryOfTypeAt
FoundType = $0658           ; FindOverlappingEntry result: type of the first overlapping entry ($18 = player, 0 = none)
OverlapAbove = $065A        ; Y returned by FindOverlappingEntry (1 = the other entry's centre is above, 0 = not), stored by the three Check* routines
BoxTop = $065C              ; top of the box being tested: block box in CheckPlayerBlockCollision, entry box in FindOverlappingEntry
BoxBottom = $065E           ; bottom of that box
BoxLeft = $0660             ; left edge of that box
BoxRight = $0662            ; right edge of that box; FindOverlappingEntry gets n (X) here first
MiscTemp = $0664            ; DrawEnergyCounter remainder (16-bit, ROL), extent subtracted in FindOverlappingEntry, type copy in FindEntryOfTypeAt (2 bytes, to $0665)
OtherTop = $0666            ; FindOverlappingEntry: top of the other entry's box
OtherBottom = $0668         ; bottom of the other box
OtherLeft = $066A           ; left edge of the other box
OtherRight = $066C          ; right edge of the other box
CountBefore = $066E         ; FindEntryOfTypeAt result (entries of the type before the one at X/Y); FindOverlappingEntry: centre Y of the box
OtherX = $0670              ; X of the other entry (FindOverlappingEntry) / X argument of FindEntryOfTypeAt
OtherY = $0672              ; Y of the other entry / Y argument of FindEntryOfTypeAt
HitX = $0674                ; FindOverlappingEntry: X of the overlapping entry, used by the Check* routines for FindEntryOfTypeAt and the effects
HitY = $0676                ; Y of the overlapping entry
HurtTimer = $0678           ; $3C when the player is hit (CheckPlayerContacts, CheckType11Contacts), $FF when E runs out (CheckEnergyOut); counted down by DrawSpriteEntries (hurt sprite); no new hits while not 0
PendingDrain = $067A        ; energy still to take off: + 1 per shot, + $28 per hit; DrainEnergy takes 1 a frame
ClearDelay = $067E          ; InitPlayVariables $64; CheckStageClear counts it down once no type $0E/$15 entries are left
Energy = $0680              ; E counter (16-bit, 50 at the start): AddEnergy (cap 9999), DrainEnergy, DrawEnergyCounter (2 bytes, to $0681)
GameOverDelay = $0682       ; $A0 while playing; CheckEnergyOut counts it down once Energy is 0, ShowGameOver at 0
EnergyDividend = $0684      ; DrawEnergyCounter: copy of Energy divided by 100 and 10 (2 bytes, to $0685)
DigitDivisor = $0686        ; DrawEnergyCounter divisor (100, then 10)
EnergyDigit2 = $0688        ; DrawEnergyCounter: second digit (remainder of the division by 10)
EnergyDigit4 = $068A        ; DrawEnergyCounter: last digit
ScreenOffsetHi = $068B      ; PixelToScreenOffset: high byte of (Y + $20) * 4 until the X column is added
PrevPlayerX = $0690         ; CheckPlayerBlockCollision: player X at the end of the last check, compared with the block box
PrevPlayerY = $0692         ; player Y at the end of the last check
PrevContactY = $0694        ; ContactY of the last check, reused when the player was already beside a block
PrevContactX = $0696        ; ContactX copy, stored only, never read
GameState = $0698           ; 0 playing, 1 back to the title (ShowGameOver, last stage done), 2 next stage (AdvanceToNextStage); RunGame
Type0EBaseY = $0D00         ; per type-$0E entry: base Y (LoadStageLayout), bobbing around it (UpdateMovingEntries); index TypeIndex+0 (6 bytes, to $0D05)
Type0EPhase = $0D06         ; per type-$0E entry: bob phase + 1 a frame (start index * $20) (6 bytes, to $0D0B)
Type0FBaseY = $0D0C         ; per type-$0F entry: base Y (6 bytes, to $0D11)
Type0FPhase = $0D12         ; per type-$0F entry: bob phase (6 bytes, to $0D17)
Type10Facing = $0D18        ; per type-$10 entry: 0/1 as it moves +X/-X, picks the sprite in DrawSpriteEntries (2 bytes, to $0D19)
Type10Mode = $0D1A          ; per type-$10 entry: 0 wander, 1 follow the player (player Y + $12 >= $B0), 2 stopped after a shot (CheckShotHits) (2 bytes, to $0D1B)
Type10TargetX = $0D1C       ; per type-$10 entry: X it walks toward (random from FrameCount, or PlayerX) (2 bytes, to $0D1D)
Type10StopTimer = $0D1E     ; per type-$10 entry: $78 when shot, counted down in mode 2 (2 bytes, to $0D1F)
Type11Dir = $0D20           ; per type-$11 entry: direction 0/1, flipped by CheckType11Contacts (3 bytes, to $0D22)
Type12Dir = $0D23           ; per type-$12 entry: 1 = +X (turns at X $11 / $F1) (5 bytes, to $0D27)
Type13Dir = $0D28           ; per type-$13 entry: direction (random at start) (5 bytes, to $0D2C)
Type13Mode = $0D2D          ; per type-$13 entry: 1 = shot and resting (CheckShotHits), 0 moving (5 bytes, to $0D31)
Type13Timer = $0D32         ; per type-$13 entry: $F0 when shot, counted down (5 bytes, to $0D36)
Type14Dir = $0D37           ; per type-$14 entry: direction (5 bytes, to $0D3B)
Type14Timer = $0D3C         ; per type-$14 entry: timer of modes 1-2 (5 bytes, to $0D40)
Type14Mode = $0D41          ; per type-$14 entry: 0 moving, 1 about to fire a type-$16 entry, 2 shot (5 bytes, to $0D45)
Type15Falling = $0D46       ; per type-$15 entry: 1 = falling (set where it is spawned) (6 bytes, to $0D4B)
Type15Speed = $0D4C         ; per type-$15 entry: fall speed + 1 a frame (6 bytes, to $0D51)
Type16Dir = $0D52           ; per type-$16 entry: direction (Type14Dir EOR 1) (6 bytes, to $0D57)
Type16Speed = $0D58         ; per type-$16 entry: speed ($50 at the start) (6 bytes, to $0D5D)
ShotDir = $0D5E             ; per shot (type $17): FireDirection when fired (3 bytes, to $0D60)
ShotDistance = $0D61        ; per shot: + 7 a frame, removed at $32 (3 bytes, to $0D63)
Type04Hits = $0D64          ; per type-4 block: hits left ($1E from LoadStageLayout), CheckShotHits changes the tiles at $14/$0A, removes it at 0 (8 bytes, to $0D6B)
Type07Hits = $0D6C          ; per type-7 block: hits left ($1E) (8 bytes, to $0D73)
TypeIndex = $0D74           ; per type $0E-$17 (index type - $0E; +10 / +11 for types 4 and 7 in LoadStageLayout): number of entries of that type passed in the current list walk; ClearTable0D74 clears it after each walk (12 bytes, to $0D7F)
HitEffectCount = $0D80      ; number of hit effects
HitEffectTimer = $0D81      ; per hit effect: 6 (or 1) at the start, - 1 every 8 frames (UpdateHitEffects), sprite from $B284 by it (10 bytes, to $0D8A)
HitEffectX = $0D8B          ; per hit effect: X (10 bytes, to $0D94)
HitEffectY = $0D95          ; per hit effect: Y (10 bytes, to $0D9E)
RemovalCount = $0D9F        ; number of removal effects (added where an entry is removed)
RemovalTimer = $0DA3        ; per removal effect: 1 at the start, - 1 every 16 frames (UpdateRemovalEffects), sprite from $B28B (4 bytes, to $0DA6)
RemovalX = $0DA7            ; per removal effect: X (4 bytes, to $0DAA)
RemovalY = $0DAB            ; per removal effect: Y (4 bytes, to $0DAE)
PowerSwitchState = $0FF0    ; CheckPowerSwitch: last $412C bit 7 (power button)
PowerPressTime = $0FF1      ; CheckPowerSwitch: frames the button is held, up to $FF; < PowerShortPress returns to the menu
IdleTimer = $0FF2           ; UpdateIdleTimer: 16-bit frames without a held button; cleared by PadHeld (2 bytes, to $0FF3)
PowerShortPress = $0FF4     ; compared with PowerPressTime by CheckPowerSwitch; read only
IdleLimit = $0FF6           ; UpdateIdleTimer: power off ($411C = 4) when IdleTimer reaches it; read only (2 bytes, to $0FF7)
WarmBootSignature = $0FFC   ; cleared by CheckPowerSwitch and UpdateIdleTimer before the power-off write (4 bytes, to $0FFF)
