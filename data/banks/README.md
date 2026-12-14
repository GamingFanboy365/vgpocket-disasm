# Banks seen at run time

One file per module (`<module>.txt`, module names as in `src/modules.txt`). Each line names a
reference into the switchable windows ($8000-$BFFF) whose bank the code alone does not tell, and
the banks it reached when the games were played in the emulator:

    BANK CPU TARGETBANK[,TARGETBANK...] [NAME] ; evidence

* BANK, CPU: where the reference is, in hex: the instruction (an absolute or indexed operand, a
  `JSR`/`JMP`; for a pointer built from two immediates, the `LDA #<` of the low byte), or the
  data word that holds the address.
* TARGETBANK: the 8 KB banks (hex bank numbers, as in `bank_XXX.s`) it reached.
* NAME: only when several banks were reached. The same `LDA $8001,Y` reads whichever bank is
  mapped, so no single label can be right; the banks keep their table at the same address by
  construction. `tools/disasm.py` writes the reference as NAME (plus an offset for the other
  references with that name), defines NAME in `main.s` as the lowest address the references
  with that name use, and puts `.assert * - BankXXX = NAME - $8000, error, ...` at that address
  in every bank listed, so that moving bytes in such a bank in front of its table fails to
  assemble instead of breaking the game.
* TARGETBANK `-`: not an address (written by hand): two immediates that look like a pointer but
  that the code uses otherwise, e.g. the engine's pause text, whose `LDA #$60 / STA $E0 /
  LDA #$xx / STA $E1` are a sprite's Y and X. `disasm.py` leaves them as numbers and does not
  count them.
* evidence: the instruction or word, the routine it is in, and the runs that reached it.
  "not reached" with a bank list: the instruction itself never ran, and the banks are those
  mapped at that window when the instruction just before it ran (it falls through to it with no
  call, jump or branch target in between), e.g. `LDA $8101,Y` after `BCC` for frames 128 and up.

Lines that start with `;` are comments; `; BANK CPU not reached in the logs: ...` lists the
references no run reached, which stay numbers.

The files are written by `tools/banklog.py write LOG...` from logs that `tools/banklog.py run`
records with furb_cli patched by `tools/furb_banklog_patch.py` (`--banklog`). The patched
emulator watches every instruction the CPU runs from ROM: the file offset each absolute or
indexed operand, `JSR` or `JMP` reaches, the banks mapped at $8000 and $A000, and, for every
pointer read through (`(zp),Y`, `(zp,X)`, `JMP (ind)`), where it points and which ROM bytes its
two bytes were loaded from (followed through registers, the stack and RAM). The files here come
from two sets of runs of all 50 games and the hidden game, merged by one `write`:

    python3 tools/banklog.py run FURB_CLI logs1 --hidden                          # 20000 frames, seed 1
    python3 tools/banklog.py run FURB_CLI logs2 --pause --seed 1001 --frames 14000 --hidden
    python3 tools/banklog.py write logs1/*.txt logs2/*.txt

Rows marked "pointer word read at run time" are words in ROM that a run loaded and
read through as a pointer but that no code `disasm.py` follows points to (tables walked with
computed offsets); they are labelled as pointers in the bank they reached. The logs are not
kept here; a rewrite keeps the names given by hand. Only addresses, bank numbers and notes go
here, never ROM bytes.
