# icetea

A bubbletea-style terminal UI library for [FOL](../fol) — the Elm
architecture in a language with real ownership. In the family line of
[bubbletea](https://github.com/charmbracelet/bubbletea) (Go) and
[bobabrew](https://github.com/bresilla/bobabrew) (Nim).

One `build.fol` at the root defines the library (`src/`), tests (`test/`), and
every example (`examples/`), cargo style.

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
| `icetea::caps` | zero-latency `$TERM_EXT_OSC` & modern terminal capability detection |
| `icetea::osc` | OSC framing, Synchronized Output (`?2026`), reply parsing, standard/Kitty OSCs + `term` 44xxx (`44000`/`44001`/`44100`/`44400`/`44401`) |
| `icetea::layer` | full OSC `44200–44204` v2 multi-layer GPU compositor (`LayerCfg`, `DoubleLayer`, hit-testing, native animations) |
| `icetea::border` | OSC `44103` per-cell pixel borders (layer-bound) |
| `icetea::canvas` | OSC `44300` GPU vector primitives (gradient rects, rings, circles, lines, shadows) |
| `icetea::gfx` | Kitty Graphics Protocol (`APC G`, automatic 4096-byte chunked PNG/file/RGBA) |
| `icetea::ui` | GPU-native `Modal`, `Toast`, `Drawer`, `ScrollBox`, and `Card` with plain-terminal fallback |

`icetea::render` diffs at cell granularity (changed spans repaint in place);
`icetea::key` decodes legacy CSI, kitty CSI-u (keyboard-enhancement
protocol), SGR mouse, bracketed paste, and focus reporting; the core adds
cursor shapes (DECSCUSR) and OSC default-color control.

## Examples & Commands

Seventy of them — every example in bobabrew's suite has a counterpart here
(same name or a direct equivalent), from `simple` and `hello` through
`doom_fire`, `split_editors`, `package_manager`, `chat`, `exec`, `http`,
and `tui_daemon_combo`.

Requires the [FOL](https://github.com/fol-lang/fol) toolchain (provided by
`flake.nix`). Build recipes live in `.make.lua` for
[oslo](https://github.com/termworks/oslo):

```sh
oslo make build                 # library + all 70 examples -> .fol/install/
oslo make run --step counter    # run a single example (default: hello)
oslo make test                  # run the test suite
oslo make check                 # typecheck and verify proofs
oslo make verify                # fmt-check + check + test
```

Or invoke `fol` directly:

```sh
fol code --profile release build
fol code run --step counter
fol code test
```

## Status

Everything bobabrew's feature surface covers that FOL can express today:
raw mode and alt screen; a line-diff renderer; key decoding through
escape sequences, alt-combos, SGR mouse, bracketed paste, and focus
reporting; resize watching; wide-character text shaping, word wrap, and
compositing; styling through truecolor with color-profile detection;
thirteen widgets including table, textarea, filtered lists, and a file
picker; a compact Markdown styler; and `std::env`/`std::shell`/
`std::dir_list`/`std::read_file` underneath — across twenty-eight
examples. The `program` example shows the Model-Update-View pattern with the runner
loop delimited; a generic library `Program` awaits FOL cross-package
generics, tracked in `PLAN.md` alongside SIGWINCH (polling covers resize
today, by the runtime's zero-dependency design).
