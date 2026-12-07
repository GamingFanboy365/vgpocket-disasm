# Per-game routine names

`tools/disasm.py` reads `data/labels/<module>.txt` (module = folder name under `src/`) and puts
each name, with its note as a comment, on that address in the generated source.

```
; comment lines start with a semicolon
11F E4D2 CheckBallHitsBrick ; ball X/Y against the brick map; carry set on a hit
```

Each line is `BANK CPU Name ; note`: BANK is the hex bank number from the file name
`src/<module>/bank_BANK.s`, CPU the hex address as shown in that file's comments. A name is given
only when the code has been read and the name says what it does; the note gives the evidence
(what it reads and writes). Names must not repeat a name from `include/*.inc`.
