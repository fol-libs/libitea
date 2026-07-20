# icetea

A tiny terminal UI kit for [FOL](../fol), in the spirit of
[bubbletea](https://github.com/charmbracelet/bubbletea) by way of
[bobabrew](https://github.com/bresilla/bobabrew).

Programs follow the Elm shape: own a model, read messages, update, render a
frame. FOL's processor pillar supplies the runtime architecture — a spawned
task reads keys, another produces ticks, and the main loop `select`s over
both channels.

## Layout

- `lib/` — the framework package (`use icetea: loc = {...}`): screen control
  and styling as ANSI string builders, key codes, message vocabulary, and the
  quit-key convention.
- `examples/hello` — one styled frame, quit on `q`/`esc`/`ctrl-c`.
- `examples/counter` — the classic counter: `j`/`k` or `+`/`-`, quit on `q`.
- `examples/timer` — the full event loop: key-reader task + ticker task +
  `select`.

## Running

Requires the `fol` toolchain and its bundled `std` package store:

```sh
make run EXAMPLE=counter FOL=/path/to/fol/target/debug/fol STORE=/path/to/fol/lang/library
```

or from an example directory:

```sh
cd examples/counter
fol code run --package-store-root /path/to/fol/lang/library
```

## Status

Early but working (v0): raw mode, unbuffered frame rendering, single-byte key
input, ticks, colors/bold/dim, alt-screen and cursor helpers. Multi-byte keys
(arrows), mouse, widgets, and a first-class `Program` runner are future work —
the update loop is written by hand in each example for now.

The std primitives underneath (`std::io::write`, `std::io::read_key`,
`std::term::raw_mode`, `std::term::cols/rows`, `std::time::sleep_ms/now_ms`,
`std::fmt::int_to_str`) landed in the FOL toolchain together with this
project.
