# Verdicts on code that was never seen running

One file per module (`tools/neverrun.py` lists the code and what leads to it). Each line:

    START END VERDICT ; HOW: reason

* START, END: file offsets in hex, END exclusive.
* VERDICT: `reachable` (a player can make the unmodified game run it), `dead` (it cannot run: nothing
  leads to it, only dead code does, or its condition cannot hold) or `undetermined`.
* HOW: `read` (from the code) or `forced` (it ran in the emulator in a copy of the ROM with changed
  bytes, or with a value written to RAM).

Only code that no recording in `data/vgpocket.cdl.gz` ran is listed. When a new recording of the
unmodified ROM is merged, code it ran drops out: `python3 tools/neverrun.py --check` names those lines,
and code that has no verdict yet. `dead` is a conclusion from the code and is never shown by a run.
Library code that sits in many games was judged once per routine, but the verdict is per copy: the same
routine can be used by one game and dead in another.
