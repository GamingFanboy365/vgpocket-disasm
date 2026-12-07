# ROM map

The ROM is 4 MiB (4,194,304 bytes) of PRG data with no separate CHR chip; graphics are read from the
same ROM through the VT09 video banking registers. All offsets below are file offsets into
`baserom.bin` (no iNES header).

| File range | Owner | Notes |
|---|---|---|
| $000000-$01FFFF | Boot menu (`menu`) | Menu graphics, music and code. Contains leftover Sunplus files at $010A00-$010AFF, $010C00-$010FFF and $014C00-$014FFF (see [unused.md](unused.md)). |
| $020000-$03FFFF | Shared engine (`engine10`) | One 128 KB program holding ten sub-games; nine are on the menu, sub-game 4 is not. |
| $040000-$05FFFF | Fungi (`g11_fungi`) | 128 KB |
| $060000-$07FFFF | Boot menu (`menu`) | Fixed banks $07C000-$07FFFF hold the reset code. At power-on the CPU sees the first 512 KB window ($000000-$07FFFF); the menu uses only these two 128 KB parts of it. |
| $080000-$0BFFFF | Earth'sstarfighter | 256 KB |
| $0C0000-$0FFFFF | Fire Fight | 256 KB |
| $100000-$23FFFF | Games 12-21 | Ten 128 KB windows |
| $240000-$3FFFFF | Games 22-49 | Twenty-eight 64 KB windows |

Each game window ends with its own two fixed 8 KB banks, which the CPU sees at $C000-$FFFF and
which hold the game's vectors. Every stand-alone game except Earth'sstarfighter carries its own copy of
the JungleTac kernel (see [kernel.md](kernel.md)); Earth'sstarfighter has its own engine, which keeps
its variables in work RAM at $6000-$7FFF.

### Earth'sstarfighter's engine

RESET ($EE04) clears RAM and work RAM, copies the launch bytes `$01FD-$01FF` to `$2C-$2E` and jumps
to `Main` ($E700). The game sets `$33` when a frame is ready. The NMI ($EEDB) then uploads the
palette, flushes the queued tile and attribute writes (`NmiFlushVram`, $ECCF), copies sprite page 2
to OAM and clears `$33`; `WaitFrame` ($FC2B) waits for that. Every NMI also restarts the VT timer
IRQ from `$34`, sets the scroll and runs the sound driver (`UpdateSound`, $EF5F), which maps bank
$14 at $8000 for the call and then restores the bank kept in `$32`.

`RunScene` ($DE3E) runs one of four scenes, numbered in `$30`: 0 the title, 1 the SELECT menu, 3 the top-score table. Scene 2 has the title's routines and is never selected. It turns the screen off, saves the
scroll, maps bank 0 at $8000 and reads the scene's bank (table $8F29, into `$31`). It then loads
the scene's palette (`LoadScenePalette`, table $8F4D) and calls two routines from that bank, from
the word tables at $8F2D and $8F35 (in bank 1: `TitleSetup`/`TitleRun`, `SelectSetup`/`SelectRun`,
`TopScoreSetup`/`TopScoreRun`); it uploads the palette after the first and blacks it out after the
second. Afterwards it restores the scroll. On the SELECT menu, `SelectChoose` jumps through
`SelectActions` with the cursor `$062A` (0-3): one player, two players, the top-score scene, or
`ReturnToMenu`. The reset code runs scenes 0 and 1 and then jumps to `Main`.

| Routine | CPU | Does |
|---|---|---|
| `ReadPads` / `ReadPad` | $FBC1 / $FC04 | Pads: held `$21/$22`, newly pressed `$23/$24`, previous `$25/$26` |
| `HideUnusedSprites` | $FBA3 | Moves sprites past the count in `$45` off screen, stepping the OAM offset `$4E` by $C4 |
| `UploadPaletteDma` | $FD45 | Copies page 3 to the palette with the VT DMA ($4034 = $0F, then OAMDMA) |
| `BlackOutPalette` | $FA95 | Fills `$0300-$037F` with $0F and `$0380-$03FF` with $00, then uploads it |
| `CopyToVram` / `FillMemory` | $FC44 / $FC95 | Copy `($0A)` to VRAM `$0C/$0D`, or fill `($0C)` with X; count in `$0E/$0F` |
| `ClearVram` | $EDCE | Writes Y × 32 zero bytes to PPUDATA |

## How the menu starts a game

The menu keeps eight parallel tables of 50 bytes, one byte per game (CPU addresses in the menu's
fixed bank, $C000 = file $07C000):

| Table | CPU address | Becomes |
|---|---|---|
| Sub-game | $CC38 | `$01FF`, read by the game into `$49` |
| CHR base | $CC6A | `$01FE`, read into `$48` |
| $2018 value | $CC9C | VT video bank register |
| $201A value | $CCCE | VT video bank register |
| $410A value | $CD00 | PRG middle address (PQ3) |
| $410B value | $CD32 | PRG window size and control |
| $4106 value | $CD64 | |
| $4100 value | $CD96 | PRG outer bank |

`LaunchSelectedGame` ($CDC8) pushes the eight values and copies `LaunchStub` ($CE9F) to $0100. The
stub runs from RAM, pops the values into $4100, $4106, $410B and $410A, sets $4109=$FE,
$4108=$FF and $4107=$FF, writes $201A and $2018, and jumps through the new reset vector at $FFFC.
The three bytes still on the stack ($01FD-$01FF) are how the game learns which sub-game to run.

Other menu tables: `CategoryFirstEntry` $C495 = 0, 5, 9, 15, 19; `CategoryEntryCount` $C49A = 5, 4,
6, 4, 31; `GameNamePointers` $C96D; `MenuOrderToGame` $CC06.

## Game table

"Menu slot" counts from 1 within the category. "Sub-game" is the byte the shared engine uses to
pick a game; stand-alone games ignore it. The engine also has a sub-game 4, *Aero Engine*, that no
entry uses (see [unused.md](unused.md)).

| # | Game | Category | Menu slot | Window (file) | Size | Module | Sub-game | $4100 | $410A | $410B | $2018 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | Motor Rally | Racing | 2 | $020000-$03FFFF | 128 KB | `engine10` | 1 | $00 | $10 | $02 | $00 |
| 1 | Bandit Racer | Racing | 1 | $020000-$03FFFF | 128 KB | `engine10` | 0 | $00 | $10 | $02 | $00 |
| 2 | Air War | Shooting | 1 | $020000-$03FFFF | 128 KB | `engine10` | 3 | $00 | $10 | $02 | $00 |
| 3 | River Racing | Wits | 26 | $020000-$03FFFF | 128 KB | `engine10` | 2 | $00 | $10 | $02 | $00 |
| 4 | Pipelines | Wits | 22 | $020000-$03FFFF | 128 KB | `engine10` | 6 | $00 | $10 | $02 | $00 |
| 5 | Spin Ball | Wits | 30 | $020000-$03FFFF | 128 KB | `engine10` | 9 | $00 | $10 | $02 | $00 |
| 6 | Butterfly Catch | Wits | 4 | $020000-$03FFFF | 128 KB | `engine10` | 5 | $00 | $10 | $02 | $00 |
| 7 | Bird Droppings | Wits | 2 | $020000-$03FFFF | 128 KB | `engine10` | 7 | $00 | $10 | $02 | $00 |
| 8 | Go Ball | Wits | 13 | $020000-$03FFFF | 128 KB | `engine10` | 8 | $00 | $10 | $02 | $00 |
| 9 | Earth'sstarfighter | Shooting | 2 | $080000-$0BFFFF | 256 KB | `g09_earth_sstarfighter` | 0 | $00 | $40 | $09 | $10 |
| 10 | Fire Fight | Wits | 9 | $0C0000-$0FFFFF | 256 KB | `g10_fire_fight` | 0 | $00 | $60 | $09 | $10 |
| 11 | Fungi | Wits | 11 | $040000-$05FFFF | 128 KB | `g11_fungi` | 0 | $00 | $20 | $0A | $00 |
| 12 | Quick Shot | Shooting | 3 | $100000-$11FFFF | 128 KB | `g12_quick_shot` | 0 | $00 | $80 | $0A | $20 |
| 13 | Leap | Action | 3 | $120000-$13FFFF | 128 KB | `g13_leap` | 0 | $00 | $90 | $0A | $20 |
| 14 | Sky Fighter | Shooting | 4 | $140000-$15FFFF | 128 KB | `g14_sky_fighter` | 0 | $00 | $A0 | $0A | $20 |
| 15 | Road Race | Racing | 4 | $160000-$17FFFF | 128 KB | `g15_road_race` | 0 | $00 | $B0 | $0A | $20 |
| 16 | Matching Diamonds | Wits | 17 | $180000-$19FFFF | 128 KB | `g16_matching_diamonds` | 0 | $00 | $C0 | $0A | $30 |
| 17 | Paddle Ball | Wits | 19 | $1A0000-$1BFFFF | 128 KB | `g17_paddle_ball` | 0 | $00 | $D0 | $0A | $30 |
| 18 | Smart Monkey | Wits | 29 | $1C0000-$1DFFFF | 128 KB | `g18_smart_monkey` | 0 | $00 | $E0 | $0A | $30 |
| 19 | Fun Moves | Wits | 18 | $1E0000-$1FFFFF | 128 KB | `g19_fun_moves` | 0 | $00 | $F0 | $0A | $30 |
| 20 | Pool Pro | Wits | 23 | $200000-$21FFFF | 128 KB | `g20_pool_pro` | 0 | $10 | $00 | $0A | $40 |
| 21 | Get it Right | Action | 1 | $220000-$23FFFF | 128 KB | `g21_get_it_right` | 0 | $10 | $10 | $0A | $40 |
| 22 | Smash Ball | Action | 5 | $240000-$24FFFF | 64 KB | `g22_smash_ball` | 0 | $10 | $20 | $0B | $40 |
| 23 | Wake the Baby | Wits | 31 | $250000-$25FFFF | 64 KB | `g23_wake_the_baby` | 0 | $10 | $28 | $0B | $40 |
| 24 | Globs | Wits | 12 | $260000-$26FFFF | 64 KB | `g24_globs` | 0 | $10 | $30 | $0B | $40 |
| 25 | Free Throws | Sports | 2 | $270000-$27FFFF | 64 KB | `g25_free_throws` | 0 | $10 | $38 | $0B | $40 |
| 26 | Chuck Holes | Wits | 5 | $280000-$28FFFF | 64 KB | `g26_chuck_holes` | 0 | $10 | $40 | $0B | $50 |
| 27 | Space Shooter | Shooting | 5 | $290000-$29FFFF | 64 KB | `g27_space_shooter` | 0 | $10 | $48 | $0B | $50 |
| 28 | Ricochet | Wits | 25 | $2A0000-$2AFFFF | 64 KB | `g28_ricochet` | 0 | $10 | $50 | $0B | $50 |
| 29 | Bounce | Wits | 3 | $2B0000-$2BFFFF | 64 KB | `g29_bounce` | 0 | $10 | $58 | $0B | $50 |
| 30 | Bird Craze | Wits | 1 | $2C0000-$2CFFFF | 64 KB | `g30_bird_craze` | 0 | $10 | $60 | $0B | $50 |
| 31 | Patch'n Go | Wits | 21 | $2D0000-$2DFFFF | 64 KB | `g31_patch_n_go` | 0 | $10 | $68 | $0B | $50 |
| 32 | Go Bang | Wits | 14 | $2E0000-$2EFFFF | 64 KB | `g32_go_bang` | 0 | $10 | $70 | $0B | $50 |
| 33 | Road Works | Action | 4 | $2F0000-$2FFFFF | 64 KB | `g33_road_works` | 0 | $10 | $78 | $0B | $50 |
| 34 | Egg Catcher | Wits | 8 | $300000-$30FFFF | 64 KB | `g34_egg_catcher` | 0 | $10 | $80 | $0B | $60 |
| 35 | Drop and Stock | Wits | 7 | $310000-$31FFFF | 64 KB | `g35_drop_and_stock` | 0 | $10 | $88 | $0B | $60 |
| 36 | Target Shoot | Sports | 4 | $320000-$32FFFF | 64 KB | `g36_target_shoot` | 0 | $10 | $90 | $0B | $60 |
| 37 | Dragon's Tail | Wits | 6 | $330000-$33FFFF | 64 KB | `g37_dragon_s_tail` | 0 | $10 | $98 | $0B | $60 |
| 38 | Flying Fish | Wits | 10 | $340000-$34FFFF | 64 KB | `g38_flying_fish` | 0 | $10 | $A0 | $0B | $60 |
| 39 | Bulls-eye | Sports | 1 | $350000-$35FFFF | 64 KB | `g39_bulls_eye` | 0 | $10 | $A8 | $0B | $60 |
| 40 | Grow and Mow | Wits | 15 | $360000-$36FFFF | 64 KB | `g40_grow_and_mow` | 0 | $10 | $B0 | $0B | $60 |
| 41 | Jewels | Wits | 16 | $370000-$37FFFF | 64 KB | `g41_jewels` | 0 | $10 | $B8 | $0B | $60 |
| 42 | Paint | Wits | 20 | $380000-$38FFFF | 64 KB | `g42_paint` | 0 | $10 | $C0 | $0B | $70 |
| 43 | Road Ace | Racing | 3 | $390000-$39FFFF | 64 KB | `g43_road_ace` | 0 | $10 | $C8 | $0B | $70 |
| 44 | Sea Destroyer | Wits | 27 | $3A0000-$3AFFFF | 64 KB | `g44_sea_destroyer` | 0 | $10 | $D0 | $0B | $70 |
| 45 | Sky Mission | Wits | 28 | $3B0000-$3BFFFF | 64 KB | `g45_sky_mission` | 0 | $10 | $D8 | $0B | $70 |
| 46 | Surfs Up | Sports | 3 | $3C0000-$3CFFFF | 64 KB | `g46_surfs_up` | 0 | $10 | $E0 | $0B | $70 |
| 47 | Lawn Gems | Action | 2 | $3D0000-$3DFFFF | 64 KB | `g47_lawn_gems` | 0 | $10 | $E8 | $0B | $70 |
| 48 | Rainbows | Wits | 24 | $3E0000-$3EFFFF | 64 KB | `g48_rainbows` | 0 | $10 | $F0 | $0B | $70 |
| 49 | Sub Hunter | Shooting | 6 | $3F0000-$3FFFFF | 64 KB | `g49_sub_hunter` | 0 | $10 | $F8 | $0B | $70 |
