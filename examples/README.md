# Examples

Each file here is a small program, or a unit that one of them uses. Run one by
its name, without `.z`:

```bash
bin/zc run hello --src examples
```

The test suite builds them, so each one works with the compiler beside it. This page lists the ones to read first. The others each show one
narrow rule, and say which in their first line.

## Start here

| Program | Shows |
|---|---|
| `hello.z` | the smallest program |
| `fibonacci.z`, `factorial.z` | functions, loops, recursion |
| `control.z`, `forloop.z`, `range_forms.z` | `if`, `for`, `with` |
| `strings.z`, `strview.z` | text and interpolation |
| `defaults.z` | default values of parameters and fields |
| `multimod.z` | a program of two units, with `mathutil.z` |
| `visibility.z` | public and private names |

## Types

| Program | Shows |
|---|---|
| `records.z`, `variants.z`, `facets.z` | the types that are copied |
| `classes.z`, `unions.z`, `protocols.z` | the types that have an owner |
| `case.z`, `narrowing.z`, `ifnarrow.z` | `match`, and what a test tells the compiler |
| `constructors.z` | building a value |
| `equality.z` | what `==` compares |
| `typedefs.z` | a new type over another |
| `generics.z`, `genericfunctions.z`, `genericunit.z` | generic types, functions and units |
| `static_data.z`, `typed_lists.z` | constant data built into the program |

## Ownership

| Program | Shows |
|---|---|
| `ownership.z` | who owns a value, and how it moves |
| `path_locks.z` | what a borrow locks |
| `field_reassign.z`, `swap.z` | replacing and exchanging values |
| `linkedlist.z`, `selfref.z` | a class that holds others of its kind |

## The library

| Program | Shows |
|---|---|
| `lists.z`, `maps.z`, `set_uniq.z` | the containers |
| `listiter.z`, `generator_counter.z` | writing an iterator, writing a generator |
| `result.z`, `numeric_convert_result.z` | errors as values |
| `io_read_text.z`, `io_write_text.z`, `io_textreader.z` | files |
| `io_fs_ops.z`, `io_list_dir.z`, `paths.z` | folders and paths |
| `os_command.z`, `os_env.z` | other programs, the environment |
| `cli_basic.z`, `cli_driver.z` | command lines |
