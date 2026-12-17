<!-- Generated from wiki/Hardware_test_mode.wiki by tools/wiki2md.py; do not edit. -->

# Hardware test mode

The **hardware test mode** is a hidden factory test built into the [boot menu](Boot_menu.md) of the [VG Pocket 50-in-1](VG_Pocket_50-in-1.md). Nothing in normal play leads to it.

## Access

Hold **A** and **B** while switching the unit on. The menu checks the buttons only on a cold start; if it finds its warm-boot signature in RAM it skips the check (see [Boot menu#Warm and cold starts](Boot_menu.md#warm-and-cold-starts)).

## Screens

### Version and controller test

![The first test screen in the emulator](../../wiki/images/Hardware_test_mode_version_screen.png)\
*The first test screen in the emulator*

The first screen reads:

```
VERSION 0E5EACE5
TESTRAM  FAIL
```

The text is black on a white screen, with the word FAIL in red. Below it are two grey controller pictures, one for each controller port, each with a blue direction pad, two small blue buttons marked ST and SL, and two red buttons marked A and B. Each button on a picture changes colour while the matching button is held, so a technician can check every button.

The version number is printed from eight bytes stored in the menu at CPU $E001 (00 0E 05 0E 0A 0C 0E 05).

The RAM line always says FAIL. The routine meant to test the RAM (at $C8F9) never reads or writes any RAM: it stores 1 in the result variable and returns, and result 1 selects the word FAIL. The test was evidently never finished. The picture is from the emulator, where the screen shows FAIL; it has not been checked on a real unit, but since the routine does not depend on the hardware, a real unit should show FAIL too.

### Colour test

![The colour test showing green, in the emulator](../../wiki/images/Hardware_test_mode_colour_test.png)\
*The colour test showing green, in the emulator*

Holding **A** and **Down** moves on to a full-screen colour test. Each press of A changes the whole screen to the next of five colours, taken from a table at $C351: white ($30), red ($06), green ($2A), blue ($02) and black ($0D), then white again. It can be used to look for dead or stuck LCD pixels.

There is no exit from the colour test; the unit has to be switched off.

Both screens were reached in the emulator by holding A and B at power-on and then A and Down. In that run the colour test showed white, dark red, green, dark blue and black in turn, then white again.

## On other systems

The *25 Games* plug-and-play unit, which shares several games with the VG Pocket 50-in-1, has the same kind of test: holding its two action buttons while switching on shows the unit's version number and two controller pictures whose buttons light up when pressed.[^1] This suggests the test is part of JungleTac's standard menu code rather than something made for the VG Pocket.

## Code

| CPU address (menu) | Routine |
|---|---|
| $C280 | Cold-start check: reads both pads, compares A+B |
| $C2C9 | Test screen set-up and button-test loop; exits to the colour test on A+Down |
| $C311 | Colour test loop |
| $C7C8 | Prints the version digits |
| $C7F1 | Prints the RAM test result |
| $C818 | Updates the controller pictures from the held-button bytes ($36, $37) |
| $C8F9 | The RAM "test" |

*Categories: VG Pocket 50-in-1, Unused content*

## References

[^1]: [25 Games](https://plugplaytvgames.fandom.com/wiki/25_Games), Plug & Play TV Games Wiki, "Additional notes/trivia".
