# Testing & Acknowledgments

---

## Test Suite (`test/main.fol`)

`libitea` ships a comprehensive, deterministic pure-FOL test suite in `test/main.fol` executed via `fol code test` (or `oslo make test`). Every assertion prints `ok   <label>` or `FAIL <label>` and accumulates failure counts returned as the process exit code.

### Test Groups

| Procedure | Scope Verified |
| --- | --- |
| `test_foundations` | `VERSION == "0.8.0"`, `theme_from_seed` WCAG AA contrast (`>= 4.5`), `policy_plain()` zero escape codes, `theme_ansi_toned` OSC 44105 inline tone (`35:82`), `theme_glass` OSC 44101 (`44101;use;`), `theme_with_ns` OSC 44100 (`44100;use;4`), `paint_curly_err` SGR `4:3`, `paint_link` OSC 8, `text::gradient_text_bold` width preservation, `text::truncate`, `text::fuzzy_score`, `box::frame`, and `box::join_horizontal`. |
| `test_bubbles_widgets` | `spinner` ticks/glyphs, `progress` percent & indeterminate width, `input` ghost suggestion acceptance, backspace, and SGR `4:3` error underline, `textarea` newline & footer, `paginator` slicing & Arabic view, `list` cursor & fuzzy filter, `table` sorting & cursor, `viewport` scroll percentage, `filepicker` dotfile toggle, `help` short/full views, `timer` completion, `stopwatch` elapsed & laps, and `markdown` OSC 8 rendering. |
| `test_forms_and_data_widgets` | `button`, `checkbox` group toggle, `radio` selection, `toggle` flip, `dropdown` open/navigate/pick, `slider` step increment, `tabs`, `badge`, `card`, `alert`, `toast` TTL expiration, `modal` Tab+Enter cancel, `tree` expand/collapse, `gauge`, `sparkline` `max_len` push, `barchart` horizontal & vertical, and `palette` fuzzy filter + commit. |
| `test_new_widgets` | `lineplot`, `heatmap`, `meter`, `donut`, `kpi`, `breadcrumb` middle truncation, `stepper`, `accordion`, `timeline`, `kanban`, `calendar` day stepping, `diff` unified & split, `codeview` diagnostic, `logview`, `bigtext` 3-row output, `rating`, `statusbar` plain `NO_COLOR`, `skeleton`, `kv`, and password UTF-8 bullet slicing regression test. |
| `test_round2_widgets` | `text::tone_gradient_text`, `text::dual_tone_gradient`, `progress::with_tone_ansi`, `toneramp`, `digits`, `flamegraph`, `gantt`, `funnel`, `radar`, `scatter`, `chat`, `hexdump`, `jsonview`, `taginput`, `spinbox`, `menu` divider skipping, `gitgraph` + `DiffStat`, `monitor`, and `wizard`. |
| `test_round3_motion` | All 48 `spinner` presets (`PRESET_COUNT == 48`), spinner lifecycle states (`succeed`, `fail`) and `with_tone_ansi`, `progress` echo styles/themes/transfer/bounce, `tasklist`, `multiprogress`, `banner` (`banner`, `header`, `separator`), all 6 `loader` kinds, and `stepflow`. |
| `test_round4_scout_widgets` | `tokenbar`, `approval`, `agenttree`, `whichkey` + `kbd`, `otpinput`, `rangeslider`, `colorwheel`, `cronview`, `candlestick`, `histogram`, `boxplot`, `treemap`, `bullet` + `Waffle`, `waterfall`, `diagnostic`, `flowchart` + `Sequence`, `reqbar` + `JwtView` + `FlowMirror`, `spectrum` + `VuMeter` + `Oscilloscope`, `qrcode` + `Barcode` + `SysFetch`, and `worldclock` + `AnalogClock` + `WeatherCard`. |

### Verification Commands

Run the full local quality gate before committing or tagging a release:

```sh
# Recommended full gate: fmt-check + check + test
oslo make verify

# Individual stages:
oslo make fmt-check   # verify formatting across build.fol, src/**/*.fol, test/**/*.fol
oslo make check       # typecheck and verify proofs (fol code check)
oslo make test        # run test/main.fol (fol code test)
oslo make build       # compile static library and all 6 example binaries
```

---

## Acknowledgments

As recorded in `ACKNOWLEDGMENT.md`, `libitea`'s component taxonomy, pure-state update/view architecture, and motion primitives draw inspiration from the broader terminal ecosystem and sibling FOL libraries:

### Upstream Inspiration

- **[`charmbracelet/bubbles`](https://github.com/charmbracelet/bubbles)** (MIT, Charmbracelet, Inc. & contributors) — inspired the composable TUI widget set and pure-state `update` / `view` patterns (`spinner`, `progress`, `input`, `textarea`, `list`, `table`, `viewport`, `paginator`, `filepicker`, `help`, `timer`, `stopwatch`).
- **[`charmbracelet/lipgloss`](https://github.com/charmbracelet/lipgloss)** (MIT, Charmbracelet, Inc. & contributors) — inspired declarative ANSI box, border, badge, and chrome styling conventions.
- **`bresilla/echo` & `cli-spinners`** — inspired the extended spinner presets, progress bar styles/themes, decorative banners/headers/separators, and connected `stepflow` logs.

### Sibling FOL Libraries

- **[`libcolr`](https://github.com/fol-libs/libcolr)** (MIT) — powers OKLCH perceptual themes and gradients, WCAG readable contrast derivation, SGR styling, and `term` OSC 44xxx tone/opacity/namespace extensions.
- **[`libftui`](https://github.com/fol-libs/libftui)** (MIT) — powers the interactive full-screen `gallery` example.

---

## License

`libitea` is licensed under the **MIT License**:

> Copyright (c) 2026 bresilla (trim.bresilla@bresilla.com)
>
> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files (the "Software"), to deal
> in the Software without restriction, including without limitation the rights
> to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
> copies of the Software, and to permit persons to whom the Software is
> furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all
> copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
