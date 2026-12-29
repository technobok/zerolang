# tools

Programs a developer runs to regenerate files the repository commits. Nothing
in a build of `zc`, `zl` or `zls`, and nothing in `make test`, runs them: what
they write is committed, and a ci guard regenerates it into the build
directory and compares, so a stale file fails `make ci` rather than passing
unnoticed.

Each tool lives in a directory of its own. A zerolang tool is one unit per
file, built by an `out/<tool>` rule in the Makefile and linted, formatted and
complexity-checked with the rest of the tree. testgen is Python, because its
job needs an arithmetic independent of the zerolang code it tests; its README
says why.

| Tool | Writes | Regenerate | Check |
|---|---|---|---|
| [asmgen](asmgen/asmgen.z) | `lib/system/math/nativec/asm.zd`, math's word-vector kernels as GNU inline asm, one text per architecture | `make regen-math-asm` | `make math-asm-guard` |
| [vendor-sqlite](vendor-sqlite/vendor-sqlite.sh) | `vendor/sqlite/sqlite3.c` and `sqlite3.h`, a SQLite release's amalgamation, checked against its published SHA3-256 | `tools/vendor-sqlite/vendor-sqlite.sh VERSION YEAR SHA3` (vendor/sqlite/VERSION.md) | `make ci` (the sqlite drift guard and programs) |
| [ztzdata](ztzdata/ztzdata.z) | `vendor/tzdata/zones.c`, the time zone database that a program for Windows carries, from a signed IANA release | `out/ztzdata vendor RELEASE CLDR SHA256 DIR` (vendor/tzdata/VERSION.md) | `make tzdata-guard`: the file is whole and the `time` unit reads it; `make tz-check`: whether IANA has a newer release |
| [testgen](testgen/README.md) | math's table-driven fixtures under `tests/fixtures/emitc_corpus/math/`, their expected values from Python's exact arithmetic and Go's math/big tests | the script, by hand (testgen/README.md) | the fixtures are the corpus's own run cases |
