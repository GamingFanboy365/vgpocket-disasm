# Data regions

One file per module (`<module>.txt`, module names as in `src/modules.txt`). Each line names a
range of ROM bytes whose purpose was worked out by reading the code that uses it, for bytes that
no emulator recording touched:

    START END KIND ; evidence

* START, END: file offsets in hex, END exclusive.
* KIND: `map`, `table`, `text`, `sound`, `palette`, `sprite`, `chr`, `code` or `other`.
* evidence: the routine (bank and CPU address) that reads the range, and how the range's bounds
  follow from it (e.g. "stage table at $A000, 10 entries of 16 bytes indexed by $0604 (0-9)").

`tools/progress.py` counts these bytes as identified, `tools/disasm.py` prints each note above
its bytes in the generated source, and `tools/unknown.py` lists what is
still unknown. Only names, offsets and notes go here, never ROM bytes.
