# lean-scan

A minimal analyzer for Lean 4 files: one shell script, no Lean needed.

    ./scan.sh [files...]     # default: *.lean next to the script

It prints one row per file: lines, theorems, definitions, occurrences of
`sorry` / `admit` / `axiom`, theorems without a status label, and imports.
It exits 1 if any file contains `sorry`, `admit` or an `axiom` declaration.

Status labels are comments such as `[toy]`, `[by construction]`, `[proved]`
or `[prelim]` next to a theorem.

**It is a text scan. It compiles nothing and proves nothing.** A clean scan
means only that the obvious holes are absent; run `lean` for the real check.

## License

MIT, see `LICENSE`.
