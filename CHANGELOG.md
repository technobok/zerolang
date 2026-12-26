# Changelog

## 0.2.0-alpha.1

The first version for people outside of the project.

### What it contains

- The language, as [the language reference](docs/spec.pdoc) describes it: value types and
  reference types, ownership with `.take`, `.borrow` and `.view`, generics, protocols
  and facets, generators, compile-time evaluation, and `final` for a value that must
  release something.
- `zc`, the compiler. It writes C17 and calls a C compiler. `zc run`, `zc build`,
  `zc check` and `zc test` are the commands to know, and `zc explain E0200` explains an
  error.
- `zl`, the linter and formatter, and `zls`, the language server for editors.
- The standard library: texts, numbers of any size, collections, files and paths,
  processes, threads, time, random numbers, sockets, SQLite, JSON, CSV, hexadecimal
  and Base64, hashes, command lines, and tests.
- The documentation, with a [tutorial](docs/tutorial.pdoc).

### What is missing

- Time zones other than the local one and fixed offsets, and arithmetic with months.
- HTTP, encrypted connections and other network protocols above a socket.
- Reading a CSV file in pieces: the whole text must be in memory.
- A package manager. A project uses the units in its own folders and the library.
- Tests on macOS. On Linux for arm64, only a part is tested.

### What can change

Anything, until version 1.0. A new version can refuse a program that this one accepts,
and names in the library can change.
