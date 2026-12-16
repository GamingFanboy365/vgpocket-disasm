# Data regions

One file per module (`<module>.txt`, module names as in `src/modules.txt`). Each line names a
range of ROM bytes whose purpose was worked out by reading the code that uses it, for bytes that
no emulator recording touched:

    START END KIND ; evidence

* START, END: file offsets in hex, END exclusive.
* KIND: `map`, `table`, `text`, `sound`, `palette`, `sprite`, `chr`, `code` or `other` for bytes
  that code reads; `unused` for bytes that nothing in the game refers to but whose contents are
  identified by their format (a sound stream the driver would play, sprite records, tiles, a
  routine that nothing calls, a copy of another game's table); `gap` (only in
  `zz_table_gaps.txt`, written by `tools/tablegaps.py`) for unread bytes inside a table that is
  read before and after them.
* For `unused`, the evidence names what the bytes are, how that was told (the format, and what
  reading them as that format gives), and how it was checked that nothing refers to them: no
  pointer to the address in the module's banks, no instruction operand or table entry reaching
  it, and no recording reading it.
* evidence: the routine (bank and CPU address) that reads the range, and how the range's bounds
  follow from it (e.g. "stage table at $A000, 10 entries of 16 bytes indexed by $0604 (0-9)").

`tools/progress.py` counts these bytes as identified, `tools/disasm.py` prints each note above
its bytes in the generated source, and `tools/unknown.py` lists what is
still unknown. Only names, offsets and notes go here, never ROM bytes.
