# Progress, Spinners & Timers

Nine modules dedicated to terminal motion, transfer telemetry, task execution logs, countdowns, and decorative section chrome—heavily inspired by `charmbracelet/bubbles` and `bresilla/echo`.

---

## `libitea::spinner` — 48-Preset Animated `Spinner`

Pure-state spinner supporting **48 built-in presets** (`PRESET_COUNT = 48`), per-frame OKLCH rainbow hue rotation, **OSC 44105** breathing tone waves (`with_tone_ansi`), and terminal lifecycle states (`succeed`, `fail`, `warn_stop`).

### Lifecycle States

`STATE_RUNNING` (`0`), `STATE_OK` (`1`, renders `✓`), `STATE_ERR` (`2`, renders `✗`), `STATE_WARN` (`3`, renders `▲`). Once stopped, `tick` is a no-op.

### All 48 Presets

| Range | Group | Constants |
| --- | --- | --- |
| `0..11` | **Core** | `DOTS`, `LINE`, `ARC`, `PULSE`, `BOUNCE`, `MOON`, `BARS`, `POINTS`, `METER`, `HAMBURGER`, `ELLIPSIS`, `MINI_DOT` |
| `12..25` | **bresilla/echo** | `PIPE`, `SIMPLE_DOTS`, `DOTS_SCROLLING`, `FLIP`, `TOGGLE`, `LAYER`, `DQPB`, `BOUNCING_BAR`, `BOUNCING_BALL`, `AESTHETIC`, `BINARY`, `GROW_VERTICAL`, `GROW_HORIZONTAL`, `POINT_ECHO` |
| `26..47` | **Extended / Braille / Retro** | `DOTS2`, `DOTS3`, `DOTS8`, `DOTS_CIRCLE`, `SAND`, `BOX_BOUNCE`, `BOX_BOUNCE2`, `TRIANGLE`, `SQUARE_CORNERS`, `CIRCLE_QUARTERS`, `CIRCLE_HALVES`, `ARROW`, `STAR`, `STAR2`, `NOISE`, `BALLOON`, `PONG`, `SHARK`, `DNA`, `WAVE`, `ORBIT`, `HEX_SCAN` |

### Record & API

- **Record `Spinner`**: `preset`, `frame`, `prefix`, `label`, `suffix`, `rainbow` (`true`), `tone_ansi` (`-1`), `state`.
- **Builders**: `new(preset)`, `with_label(sp, label)`, `with_prefix(sp, prefix)`, `with_suffix(sp, suffix)`, `with_rainbow(sp, enabled)`, `with_tone_ansi(sp, ansi_idx)` (disables rainbow and breathes tones `44..164` on `ansi_idx`).
- **Lifecycle**: `succeed(sp, msg)`, `fail(sp, msg)`, `warn_stop(sp, msg)`.
- **Updates & introspection**: `tick(sp)`, `update(sp, ev)` (advances on `EV_TICK`), `preset_name(preset): str`, `interval_ms(preset): int`, `frames_for(preset): vec[str]`, `glyph([bor]sp): str`, `view([bor]sp, [bor]th)`.

---

## `libitea::progress` — Sub-Cell Fractional `Progress` Bar

1/8th-block (`▏▎▍▌▋▊▉█`) smooth progress bar with OKLCH gradients, 6 `echo`-inspired bar styles, 5 preset color themes, OSC 44105 dynamic tone ramps, indeterminate/bouncing modes, and transfer bytes/speed/ETA formatting.

### Constants

- **Bar styles**: `STYLE_SMOOTH` (`0`), `STYLE_BLOCKS` (`1`), `STYLE_CLASSIC` (`2`, `[===>  ]`), `STYLE_ARROWS` (`3`, `[→→⇒···]`), `STYLE_DOTS` (`4`, `[●●◉○○]`), `STYLE_ASCII` (`5`, `[###>..]`).
- **Bar themes**: `BAR_THEME_NONE` (`0`), `BAR_THEME_FIRE` (`1`), `BAR_THEME_OCEAN` (`2`), `BAR_THEME_FOREST` (`3`), `BAR_THEME_SUNSET` (`4`), `BAR_THEME_NEON` (`5`).

### Record & API

- **Record `Progress`**: `percent`, `width`, `label`, `postfix`, `show_percent`, `use_gradient`, `use_heat`, `tone_ansi`, `bar_style`, `bar_theme`, `indeterminate`, `bounce_indet`, `phase`, `empty_glyph`, `bytes_done`, `bytes_total`, `elapsed_ms`, `speed_bps`.
- **Builders & updates**: `new(width)`, `set_percent(p, pct)`, `with_label(p, label)`, `with_postfix(p, post)`, `with_style(p, st)`, `with_bar_theme(p, bt)`, `with_tone_ansi(p, ansi_idx)`, `with_heat(p, enabled)`, `with_indeterminate(p, enabled)`, `with_bounce(p, enabled)`, `with_transfer(p, done_b, total_b, elapsed_ms, speed_bps)`, `tick(p)`, `update(p, ev)`.
- **Formatters**: `format_bytes(b)`, `format_speed(bps)`, `format_duration(ms)`.
- **View**: `view([bor]p, [bor]th)`.

```fol
var tr: libitea::progress::Progress = libitea::progress::with_transfer(
    libitea::progress::with_tone_ansi(libitea::progress::new(24), 6),
    5242880,
    10485760,
    4000,
    1310720.0
);
// Renders smooth color6 tone bar + "5.0 MB/10.0 MB [4s<4s, 1.3 MB/s]"
```

---

## `libitea::loader` — 6 Kinetic Multi-Cell Loaders

Full-width animated terminal loaders driven by `tick` / `EV_TICK`:

- **Kinds**: `PULSE_WAVE` (`0`), `KNIGHT_RIDER` (`1`), `BRAILLE_WAVE` (`2`), `DNA_HELIX` (`3`), `ORBIT_RINGS` (`4`), `MATRIX_RAIN` (`5`).
- **Record `Loader`**: `kind`, `width`, `frame`, `label`, `tone_ansi`.
- **API**: `new(kind, width)`, `with_label(ld, label)`, `with_tone_ansi(ld, ansi_idx)`, `tick(ld)`, `update(ld, ev)`, `view([bor]ld, [bor]th)`.

---

## `libitea::tasklist` — Animated Multi-Task Runner

Combines live spinners, inline progress bars, nested subtasks (`indent`), status icons, durations, and a `"X/N done"` summary footer.

- **Status constants**: `TASK_PENDING` (`0`), `TASK_RUNNING` (`1`), `TASK_DONE` (`2`), `TASK_FAILED` (`3`), `TASK_SKIPPED` (`4`).
- **Records**: `TaskItem` (`label`, `detail`, `status`, `indent`, `progress_pct`, `show_bar`, `spinner_preset`, `tone_ansi`, `duration_s`), `TaskList` (`title`, `tasks`, `frame`, `width`).
- **API**: `task(label, detail, status, duration_s)`, `subtask(label, detail, status, duration_s)`, `running_bar(label, pct, preset, tone_ansi, duration_s)`, `new(title, [mov]tasks)`, `tick(tl)`, `update(tl, ev)`, `view([bor]tl, [bor]th)`.

---

## `libitea::multiprogress` — Concurrent Transfer Board

Renders multiple concurrent download/build jobs with individual spinners, styles/bar themes/OSC 44105 tones, byte/speed/ETA metrics, and an overall `"X/N complete"` bar.

- **Records**: `JobBar` (`name`, `done_bytes`, `total_bytes`, `elapsed_ms`, `speed_bps`, `bar_style`, `bar_theme`, `tone_ansi`, `spinner_preset`), `MultiProgress` (`title`, `jobs`, `frame`, `width`, `show_overall`).
- **API**: `job(name, done_bytes, total_bytes, elapsed_ms, speed_bps, tone_ansi)`, `job_themed(name, done_bytes, total_bytes, elapsed_ms, speed_bps, bar_theme)`, `new(title, [mov]jobs)`, `tick(mp)`, `update(mp, ev)`, `view([bor]mp, [bor]th)`.

---

## `libitea::stepflow` — Vertical Connected Step Log

`echo::steps` / `clack`-style connected vertical execution rail supporting both finite step fractions (`"Step X/N"`) and `infinite` mode.

- **Status constants**: `STEP_PENDING` (`0`), `STEP_ACTIVE` (`1`), `STEP_DONE` (`2`), `STEP_FAILED` (`3`).
- **Records**: `FlowStep` (`name`, `note`, `status`, `elapsed`), `StepFlow` (`title`, `steps`, `infinite`, `spinner_preset`, `frame`, `width`).
- **API**: `step(name, note, status, elapsed)`, `new(title, [mov]steps)`, `tick(sf)`, `update(sf, ev)`, `view([bor]sf, [bor]th)`.

---

## `libitea::banner` — Decorative Banners & Headers

Stateless section dividers, centered titles, double-line headers, and styled banners (`STYLE_SINGLE` `0`, `STYLE_DOUBLE` `1`, `STYLE_ROUNDED` `2`, `STYLE_HEAVY` `3`, `STYLE_DASHED` `4`, `STYLE_ASCII` `5`):

- `separator(label, rule_ch, width, [bor]th)` — bracketed rule (`=== [ LABEL ] ===`).
- `title(label, rule_ch, width, [bor]th)` — centered titled rule.
- `header(label, width, [bor]th)` — double-line (`╔═╗`) header banner.
- `banner(label, subtitle, style, width, [bor]th)` — framed decorative hero banner.

---

## `libitea::timer` & `libitea::stopwatch`

### `libitea::timer` — Countdown `Timer`

Counts down from `total_ms` to `0` on `EV_TICK`, shifting color along `th.grad_heat` (`ok` → `warn` → `err`) as remaining time approaches zero.

- **Record `Timer`**: `total_ms`, `remaining_ms`, `running`, `label`.
- **API**: `new(total_ms)`, `with_label(t, label)`, `start(t)`, `stop(t)`, `toggle(t)`, `reset(t)`, `done([bor]t): bol`, `tick(t, dt_ms)`, `update(t, ev)`, `format_ms(ms): str`, `view([bor]t, [bor]th)`.

### `libitea::stopwatch` — Elapsed `Stopwatch`

Counts upward on `EV_TICK` and records split timestamps in `laps: vec[int]`.

- **Record `Stopwatch`**: `elapsed_ms`, `running`, `laps: vec[int]`, `label`.
- **API**: `new()`, `with_label(sw, label)`, `start(sw)`, `stop(sw)`, `toggle(sw)`, `reset(sw)`, `lap(sw)`, `tick(sw, dt_ms)`, `update(sw, ev)`, `view([bor]sw, [bor]th)`.
