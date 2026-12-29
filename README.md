# Zerolang

Zerolang is a systems programming language. Its compiler, `zc`, writes C, which
your C compiler turns into a program.

- **Memory without a collector.** Every value ends at a known place in the program.
  The compiler refuses a program that would use a value after its end.
- **One rule for reading an expression.** Operators have no precedence: they go
  from left to right.
- **Small tools, one repository.** The compiler, the linter and formatter, the
  language server and the standard library are all written in Zerolang.

```zerolang
fib: function {n: i64} out i64 is {
    if n < 2 then return n
    a: 0
    b: 1
    i: 2
    for i <= n loop {
        next: a + b
        a = b
        b = next
        i = i + 1
    }
    return b
}

main: function is {
    print "fib 10 is \{fib 10}"
}
```

## Documentation

Start with the [tutorial](https://technobok.github.io/zerolang/tutorial.html).

- [All pages](https://technobok.github.io/zerolang/)
- [Glossary](https://technobok.github.io/zerolang/glossary.html): what each term means
- [Standard library](https://technobok.github.io/zerolang/stdlib_index.html)
- [Ownership](https://technobok.github.io/zerolang/ownership.html)
- [Language specification](https://technobok.github.io/zerolang/spec.html)
- [`zc` command reference](https://technobok.github.io/zerolang/zc.html)

## State of the project

This is an alpha version, for people who want to try the language and tell us what
they find. The language and the library can still change in ways that break
programs. [CHANGELOG.md](CHANGELOG.md) says what each version contains and what is
missing.

| Platform | C compilers | State |
|---|---|---|
| Linux on x86-64 | gcc, clang, tcc | supported |
| Windows 11 on x86-64 | MSVC, gcc of MinGW-w64, tcc | supported |
| Linux on arm64 | gcc | in part: only the mathematics and SQLite programs are tested, in an emulator |
| macOS | | not tested |

The type `f128` exists only on x86-64 with gcc or clang.

## Quick Start

### What you need

- a C compiler: `gcc` or `clang`; on Windows, the UCRT64 `gcc` of MSYS2 or the `cl`
  of MSVC
- `make`
- `git`

### Build the compiler

```bash
git clone --depth 1 https://github.com/technobok/zerolang.git
cd zerolang
make zc            # -> ./bin/zc
```

`--depth 1` leaves out the history, which is large. Clone without it to work on
Zerolang itself.

The compiler is written in Zerolang, so the repository carries a copy of it in C, the
seed (`bootstrap/zc.c`). `make zc` compiles the seed, and the seed compiles `src/`. To
use another C compiler, write `make zc CC=clang`.

The seed is a complete compiler. This is enough to build it:

```bash
cc -std=c17 -o zc bootstrap/zc.c
cl -std:c17 -experimental:c11atomics -utf-8 -O2 bootstrap/zc.c -Fe:zc.exe   # MSVC
```

### Write and run a program

Create `hello.z`:

```zerolang
main: function is {
    print "Hello, World!"
}
```

Run it:

```bash
./bin/zc run hello.z                # build it and run it
./bin/zc build hello.z -o hello     # build it only
./hello
```

`zc` finds its standard library from its own place, so it needs no flags.

The programs in `examples/` run the same way, with their folder named:

```bash
./bin/zc run fibonacci --src examples
```

[Its README](examples/README.md) says which to read first.

### Install

```bash
make install                                  # into ~/.local
make install ROOT=/opt/zerolang BINDIR=/usr/local/bin
```

`ROOT` is the folder for the tools and the library, and `BINDIR` the one for the
links to `zc`, `zl` and `zls`. Put `BINDIR` on your `PATH`.

On Windows there are no links. Put the folder `bin` of `ROOT` on your `PATH`: that is
`~/.local/lib/zerolang/bin`, unless you choose another `ROOT`.

## Working on Zerolang

```bash
make check             # the lint and the formatter check
make test              # the tests
make ci                # every check that this machine can run
```

The tests need only the C compiler. `make ci` also checks the Windows build when
`wine` and `mingw-w64` are installed. See:

- [docs/testing.pdoc](docs/testing.pdoc): what each target runs, and how to add a test
- [docs/styleguide.pdoc](docs/styleguide.pdoc): how the code and the pages are written
- [tools/windows/README.md](tools/windows/README.md): how to set up a Windows machine
  for the tests

## License

Licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or
  <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <http://opensource.org/licenses/MIT>)

at your option. SPDX: `MIT OR Apache-2.0`.

Copyright is held collectively by The Zerolang Authors; see [AUTHORS](AUTHORS).

### Contribution

Unless you explicitly state otherwise, any contribution intentionally submitted
for inclusion in this project by you, as defined in the Apache-2.0 license,
shall be dual licensed as above, without any additional terms or conditions.

### Compiled output

A program you build contains the parts of the standard library (`lib/system/`) that
it uses. Those parts keep their licenses: this project's and, for a part that comes from
another project, that project's too (see the table below). Whoever gives a program to
others includes the notices for what it contains. None of these licenses applies
to your own source, which you may license as you choose.

## Third-party components

The compiler vendors third-party source under `vendor/`. Each directory keeps
its upstream license alongside a `VERSION.md` recording the origin, the pinned
commit, and exactly what was copied. A standard-library unit ported from another
language keeps the upstream license beside its files instead, and each ported
file names the source file and commit it came from.

| Component | License | Linked |
|---|---|---|
| [mimalloc](vendor/mimalloc) | MIT | statically, into the driver binaries; `make MIMALLOC=0` builds without it |
| [Go math/big](lib/system/math/LICENSE-GO), ported to `lib/system/math/` | BSD-3-Clause | compiled into programs that reach `math` |
| [SQLite](vendor/sqlite) | public domain | statically, into programs that reach `sqlite`; `zc` compiles it on demand into its object cache |
| [IANA time zone database](vendor/tzdata), with Windows' zone names from Unicode CLDR | public domain; Unicode License v3 | statically, into programs for Windows that use `time.zone` |
| [tinycc](vendor/tinycc) | LGPL-2.1 | never. `zc` reaches libtcc only at run time, `libtcc.so` through `dlopen` and on Windows `libtcc.dll` through `LoadLibraryW`, so no binary here is a combined work; the test runner's statictcc kind fails `make test` if a libtcc symbol appears in one |

These licenses govern those components, not the rest of the project.

`bin/tcc` and `lib/tcc/` in an installed tree are tinycc, under its own
license: upstream at the pinned commit, with the local patches listed in
[vendor/tinycc/VERSION.md](vendor/tinycc/VERSION.md) (all for Windows), whose
sources are in the tree. `make install` places them, and `zc --cc tcc` invokes
them the way it would any other C compiler on the system.
