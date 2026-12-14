# Per-game RAM names

`tools/disasm.py` reads `data/ram/<module>.txt` (module = folder name under `src/`), writes the
names to `src/<module>/ram.inc` with their notes, and uses them for every instruction operand
that addresses that RAM. The kernel's own names (`include/jtkernel.inc`, such as `EVTType` or
`PPUCTRL_Shadow`) come first and are not repeated here.

```
; comment lines start with a semicolon
0868 EnergyTens ; energy display, tens digit (0-9); +2 per energy pickup, capped at 9
0A20-0A3F EnemyShotState ; one byte per enemy shot slot (32): $FF = in use, 0 = free
```

Each line is `ADDR Name ; note` for one variable, or `ADDR-LAST Name ; note` for a table or a
group of bytes that the code indexes; an operand inside a table is written `Name+k`. Addresses
are hex CPU addresses below $2000. A name is given only when the code that reads and writes the
address has been read, and the note gives that evidence (who writes it, what values, who reads
it). Names must not repeat a routine label or a name from `include/*.inc`.
