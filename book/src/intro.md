# Introduction

**`libitea`** (`v0.8.1`) is a pure-FOL styled ANSI widget library powered by [`libcolr`](https://github.com/fol-libs/libcolr). It provides **4 foundational modules** and **90 composable widgets**—94 exported namespaces in total—covering everything from text inputs, tables, and form pickers to 48 spinners, Braille telemetry plots, AI agent orchestration trees, developer inspectors, audio DSP meters, and world clocks.

## Design Philosophy

`libitea` follows a strict **pure-state, ANSI-string rendering model**:

1. **Explicit immutable-style state transitions**: Interactive widgets are plain FOL `rec` values updated via pure functions (`update(widget, ev)` or domain helpers like `tick`, `set_percent`, `sort_by`, `toggle`). State flows deterministically from inputs to next state without hidden global mutation.
2. **Pure ANSI string views**: Every widget renders to a standard `str` via `view([bor]widget, [bor]theme)` (or specialized renderers such as `markdown::render`, `badge::solid`, `gitgraph::view_graph`). You can print rendered strings directly to stdout, compose them side by side with `box::join_horizontal` / `box::join_vertical`, wrap them in `box::frame`, or blit them into a full-screen terminal cell grid.
3. **Zero coupling to terminal runtimes**: `libitea/src` depends **only** on `std` and `libcolr`. It never opens raw TTYs, reads stdin, manages alternate screens, or imports `libftui`.

## Separation of Concerns in `fol-libs`

The `fol-libs` terminal stack splits responsibilities cleanly across three sibling libraries:

| Library | Responsibility |
| --- | --- |
| **`libcolr`** | Color science (OKLCH, OKLab, WCAG contrast), perceptual gradients, SGR styles, color capability policies (`NO_COLOR`, RGB, ANSI), OSC 8 hyperlinks, and OSC 44xxx extensions (`44100` namespaces, `44101` per-cell opacity, `44105` dynamic palette tones). |
| **`libitea`** | Pure-state widget data models, keyboard/tick event reducers (`event::Event`), semantic themes (`theme::Theme`), ANSI-aware text/box composition (`text`, `box`), and ANSI string rendering for all 90 widgets. |
| **`libftui`** | Full-screen terminal engine, raw input loops, screen diffing, cell buffers, pane layouts, and session lifecycle. Used in `examples/gallery` to host all 90 `libitea` widgets interactively. |

## Powered by `libcolr`

Because every widget renders through a `libitea::theme::Theme`, switching themes or color policies updates the entire UI consistently:

- **Perceptual OKLCH Themes & Contrast**: Built-in presets (`theme_dark`, `theme_light`, `theme_tokyo_night`, `theme_catppuccin`, `theme_nord`), single-seed harmonious generation (`theme_from_seed`) with automatic WCAG AA (`>= 4.5`) contrast adjustment, and `distinct_palette` for readable multi-series charts.
- **OSC 44105 Dynamic Palette Tones**: Live terminal-adaptive OKLCH/OKLab tones on `color0..color255` via `theme_ansi_toned`, `theme::tone_color`, `theme::paint_toned`, `theme::paint_toned_pill`, `text::tone_gradient_text`, `text::dual_tone_gradient`, `progress::with_tone_ansi`, `spinner::with_tone_ansi`, `digits::with_tone_ansi`, and `toneramp`. With `theme::policy_smart()`, terminals without OSC 44105 support automatically receive exact baked RGB fallbacks (`TONE_FALLBACK_BAKE_RGB`).
- **OSC 44101 Per-Cell Opacity & OSC 44100 Namespaces**: Translucent surfaces and ghost text via `theme_glass`, `theme::paint_glass_pill`, `theme::paint_ghost`, and palette namespace scoping via `theme_with_ns`.
- **Rich Terminal Attributes**: SGR `4:3` curly error underlines (`theme::paint_curly_err`), SGR `4:5` dashed warning underlines, OSC 8 clickable hyperlinks (`theme::paint_link`, `markdown::render`, `breadcrumb`, `kv`), and clean `NO_COLOR` / `policy_plain()` degradation emitting zero escape sequences.

## Library Architecture (94 Modules)

`src/lib.fol` re-exports `VERSION` (`"0.8.1"`) along with every module under `libitea::<module>`:

| Category | Count | Modules |
| --- | --- | --- |
| **Foundations** | 4 | `event`, `theme`, `text`, `box` |
| **Text, Inputs & Documents** | 7 | `input`, `textarea`, `markdown`, `viewport`, `help`, `paginator`, `filepicker` |
| **Lists, Tables & Trees** | 4 | `list`, `table`, `tree`, `palette` |
| **Form Controls & Pickers** | 16 | `button`, `checkbox`, `radio`, `toggle`, `dropdown`, `slider`, `rangeslider`, `tabs`, `otpinput`, `rating`, `taginput`, `spinbox`, `menu`, `wizard`, `colorwheel`, `cronview` |
| **Progress, Spinners & Timers** | 9 | `spinner`, `progress`, `loader`, `tasklist`, `multiprogress`, `stepflow`, `banner`, `timer`, `stopwatch` |
| **Chrome, Feedback & Displays** | 11 | `badge`, `card`, `alert`, `toast`, `modal`, `bigtext`, `digits`, `statusbar`, `skeleton`, `kv`, `toneramp` |
| **Charts, Telemetry & Audio** | 21 | `gauge`, `sparkline`, `barchart`, `lineplot`, `heatmap`, `meter`, `donut`, `kpi`, `flamegraph`, `gantt`, `funnel`, `radar`, `scatter`, `candlestick`, `histogram`, `boxplot`, `treemap`, `bullet`, `waterfall`, `spectrum`, `monitor` |
| **Workflow & Navigation** | 6 | `breadcrumb`, `stepper`, `accordion`, `timeline`, `kanban`, `calendar` |
| **AI Agents, DevTools & Utilities** | 16 | `chat`, `tokenbar`, `approval`, `agenttree`, `whichkey`, `diff`, `codeview`, `logview`, `diagnostic`, `flowchart`, `reqbar`, `hexdump`, `jsonview`, `gitgraph`, `qrcode`, `worldclock` |
