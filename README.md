# icetea

A bubbletea-style terminal UI library for [FOL](../fol) — the Elm
architecture in a language with real ownership. In the family line of
[bubbletea](https://github.com/charmbracelet/bubbletea) (Go) and
[bobabrew](https://github.com/bresilla/bobabrew) (Nim).

One `build.fol` at the root defines the library and every example, cargo
style. The library is the `lib/` package; each example is one executable.

## The shape of a program

A model record, an update step fed by messages, a view that renders one
frame. FOL's processor pillar is the event loop: spawn the library's
key-reader and ticker tasks, then `select` over their channels.

```fol
var keys: chn[int];
var ticks: chn[int];
[>]icetea::key::feed(keys);
[>]icetea::key::feed_ticks(ticks, 60, 80);
loop (running) {
    select {
        when keys as pressed { /* update on input */ }
        when ticks as beat { /* update on time */ }
    };
}
```

## Namespaces

| namespace | what it gives you |
| --- | --- |
| `icetea` | `Msg`, screen control (alt screen, clear, cursor), `nl()` |
| `icetea::key` | decoded input: arrows, home/end, pgup/pgdn, del, F1-F4, ctrl codes; `feed`/`feed_ticks` event tasks |
| `icetea::text` | ANSI-aware width, pad/center, repeat, line access |
| `icetea::style` | bold/dim/italic/underline/reverse/strike, 16-color + 256-color fg/bg |
| `icetea::layout` | borders (normal/rounded/thick/double/ascii), horizontal/vertical joins |
| `icetea::spin` | spinner widget (dots/line/arc) |
| `icetea::progress` | progress bar |
| `icetea::input` | single-line text input with cursor |
| `icetea::list` | pick list |
| `icetea::viewport` | scroll window with status line |
| `icetea::pager` | page dots |
| `icetea::stopwatch` / `icetea::timer` | elapsed / countdown |
| `icetea::keymap` | key bindings with help text |
| `icetea::table` | column table with row cursor |
| `icetea::textarea` | multi-line editor |
| `icetea::compose` | block compositing (`place`, `fill`) |
| `icetea::profile` | color-profile detection (none/16/256/truecolor) |
| `icetea::render` | line-diff renderer (repaint only changed lines) |
| `icetea::filepicker` | directory browser |
| `icetea::md` | compact Markdown styler |

## Examples

`hello` `keys` `counter` `spinner` `progress` `input` `list` `viewport`
`stopwatch` `timer` `demo` `tabs` `help` `table` `textarea` `mouse` `title`
`spinners` `textinputs` `pager` `splash` `fullscreen` `window_size`
`altkeys` `paste` `list_fancy` `filepicker` `glamour` — run one with:

```sh
make run E=counter FOL=/path/to/fol/target/debug/fol STORE=/path/to/fol/lang/library
```

or directly: `fol code run --step counter --package-store-root <store>`.
Built binaries install to `.fol/install/bin/<name>`.

## Status

Everything bobabrew's feature surface covers that FOL can express today:
raw mode and alt screen; a line-diff renderer; key decoding through
escape sequences, alt-combos, SGR mouse, bracketed paste, and focus
reporting; resize watching; wide-character text shaping, word wrap, and
compositing; styling through truecolor with color-profile detection;
thirteen widgets including table, textarea, filtered lists, and a file
picker; a compact Markdown styler; and `std::env`/`std::shell`/
`std::dir_list`/`std::read_file` underneath — across twenty-eight
examples. The one architectural gap is the generic `Program` runner,
blocked on FOL cross-package generics; each program owns its small
explicit loop instead. `PLAN.md` tracks that and the cell-level diff
renderer.
