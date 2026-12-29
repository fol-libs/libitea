# Charts, Telemetry & Audio

Twenty-one visualization and monitoring modules ranging from classic gauges and sparklines to high-resolution 2×4 Unicode Braille plots, financial candlesticks, statistical distributions, flamegraphs, OpenTelemetry waterfalls, and real-time audio DSP analyzers. Multi-series charts automatically pull readable colors via `theme::distinct_palette`.

---

## Core Telemetry Widgets

### `libitea::gauge` — Linear & Segmented `Gauge`

Single-metric meter supporting smooth or segmented bars, `grad_heat` / `grad_cool` coloring, optional min/max bounds, and custom units.
- **Record `Gauge`**: `label`, `value`, `min`, `max`, `unit`, `width`, `segmented`, `use_heat`, `show_bounds`.
- **API**: `new(label, value, min_v, max_v)`, `with_unit(g, u)`, `with_segmented(g, s)`, `ratio([bor]g): flt`, `view([bor]g, [bor]th)`.

### `libitea::sparkline` — 8-Level Vertical `Sparkline`

Compact inline trend strip using Unicode 1/8th vertical blocks (`▁▂▃▄▅▆▇█`), per-bar OKLCH gradient coloring (`use_heat` toggles heat vs. cool gradient), optional min/max/last stats (`show_stats`), and a rolling-window `push` helper.
- **Record `Sparkline`**: `label`, `values: vec[flt]`, `use_heat`, `show_stats`.
- **API**: `new(label, [mov]values)`, `push(sp, v, max_len)` (appends `v` and trims oldest entries beyond `max_len`), `view([bor]sp, [bor]th)`.

### `libitea::barchart` — Horizontal & Vertical `BarChart`

Fractional-block bar chart supporting both horizontal (`horizontal = true`) and vertical (`horizontal = false`) orientations, per-bar color overrides, and formatted values with `unit`.
- **Records**: `Bar` (`label`, `value`, `has_color`, `color`), `BarChart` (`title`, `bars`, `width`, `height`, `horizontal`, `unit`, `show_values`).
- **API**: `bar(label, value)`, `bar_colored(label, value, col)`, `new(title, [mov]bars)`, `view([bor]bc, [bor]th)`.

### `libitea::kpi` — Executive `Kpi` Metric Card

Framed stat card pairing a bold headline `value`, trend delta badge (`TREND_FLAT` `0`, `TREND_UP` `1`, `TREND_DOWN` `2`), polarity control (`with_good_up(k, false)` marks downward latency trends as green), optional `caption`, and inline `spark` history.
- **Record `Kpi`**: `title`, `value`, `delta`, `trend`, `good_up`, `caption`, `spark`, `width`, `focused`.
- **API**: `new(title, value, delta, trend)`, `with_spark(k, [mov]values)`, `with_caption(k, cap)`, `with_good_up(k, good)`, `view([bor]k, [bor]th)`.

### `libitea::meter` — Multi-Segment Stacked `Meter`

Horizontal stacked proportion bar with seamless sub-cell boundaries and percentage legend.
- **Records**: `Slice` (`label`, `value`, `has_color`, `color`), `Meter` (`title`, `slices`, `width`, `show_legend`, `unit`).
- **API**: `slice(label, value)`, `slice_colored(label, value, col)`, `new(title, [mov]slices, width)`, `view([bor]m, [bor]th)`.

### `libitea::monitor` — `btop` / `htop` System `Monitor`

Composite system resource monitor combining segmented CPU (`user` / `sys` / `io` / `idle`) utilization bars with a live process table featuring status pills and inline per-process sparklines.
- **Records**: `ProcRow` (`name`, `state`, `cpu_pct`, `mem_str`, `history`), `Monitor` (`title`, `cpu_user`, `cpu_sys`, `cpu_io`, `cpu_idle`, `procs`, `width`).
- **API**: `proc_row(name, state, cpu_pct, mem_str, [mov]history)`, `new(title, cpu_user, cpu_sys, cpu_io, [mov]procs)`, `view([bor]mon, [bor]th)`.

---

## High-Resolution Braille & 2D Plots

### `libitea::lineplot` — 2×4 Braille Multi-Series `LinePlot`

High-resolution line and filled-area (`area = true`) chart using 2×4 Unicode Braille cells, Y-axis labels, and series legend.
- **Records**: `Series` (`name`, `values`, `has_color`, `color`), `LinePlot` (`title`, `series`, `width`, `height`, `area`, `show_legend`, `show_axes`, `unit`).
- **API**: `series(name, [mov]values)`, `series_colored(name, [mov]values, col)`, `new(title, [mov]series_list)`, `view([bor]lp, [bor]th)`.

### `libitea::donut` — Braille Radial `Donut` / Pie Chart

Radial Braille ring chart with configurable `radius`, `inner_ratio` (`0.0` for filled pie), `center_label`, and side percentage legend.
- **Records**: `Wedge` (`label`, `value`, `has_color`, `color`), `Donut` (`title`, `wedges`, `radius`, `inner_ratio`, `center_label`, `show_legend`).
- **API**: `wedge(label, value)`, `wedge_colored(label, value, col)`, `new(title, [mov]wedges)`, `view([bor]d, [bor]th)`.

### `libitea::radar` — Braille Polar `Radar` / Spider Chart

Multi-series polar spider chart with concentric guide rings, named spokes (`axes`), and distinct OKLCH overlays.
- **Records**: `RadarSeries` (`name`, `values`), `Radar` (`title`, `axes`, `series`, `radius`, `max_val`).
- **API**: `series(name, [mov]values)`, `new(title, [mov]axes, [mov]series_list)`, `view([bor]rd, [bor]th)`.

### `libitea::scatter` — Braille 2D `Scatter` Plot

Multi-series XY scatter plot with dotted grid, labeled axes (`x_label`, `y_label`), and legend.
- **Records**: `Point` (`x`, `y`), `ScatterSeries` (`name`, `points`), `Scatter` (`title`, `series`, `width`, `height`, `x_label`, `y_label`).
- **API**: `pt(x, y)`, `series(name, [mov]points)`, `new(title, [mov]series_list)`, `view([bor]sc, [bor]th)`.

### `libitea::heatmap` — 2D OKLCH `Heatmap`

Contribution grid and density matrix with optional row labels, column header, and `"Less … More"` gradient legend.
- **Record `Heatmap`**: `title`, `rows_labels`, `col_header`, `grid: vec[vec[flt]]`, `use_heat`, `show_legend`, `width`.
- **API**: `new(title, [mov]grid)`, `with_row_labels(hm, [mov]labels)`, `with_col_header(hm, hdr)`, `view([bor]hm, [bor]th)`.

---

## Financial, Statistical & Proportional Charts

### `libitea::candlestick` — OHLC `Candlestick` Chart

Financial OHLC candlestick plot with hairline high/low wicks, solid/half-block bullish/bearish bodies, price axis, last-price summary, and optional `show_volume` strip.
- **Records**: `Candle` (`open`, `high`, `low`, `close`, `volume`), `Candlestick` (`title`, `symbol`, `candles`, `height`, `show_volume`).
- **API**: `candle(o, h, l, c, vol)`, `new(title, symbol, [mov]candles)`, `view([bor]cs, [bor]th)`.

### `libitea::histogram` — Distribution `Histogram`

Fractional eighth-block frequency/latency histogram with optional OKLCH tail heat coloring (`use_heat`), per-bucket percentile callout markers (`"p50"`, `"p95"`, `"p99"`), and summary footer.
- **Records**: `HistBucket` (`label`, `count`, `callout`), `Histogram` (`title`, `buckets`, `summary`, `width`, `use_heat`).
- **API**: `bucket(label, count, callout)`, `new(title, [mov]buckets, summary)`, `view([bor]h, [bor]th)`.

### `libitea::boxplot` — Statistical `BoxPlot`

Box-and-whisker distribution and `hyperfine`-style benchmark comparator displaying `min`, `q1`, `median`, `q3`, `max`, optional `outliers`, and speedup `delta_tag`.
- **Records**: `BoxSeries` (`label`, `min_v`, `q1`, `median`, `q3`, `max_v`, `outliers`, `delta_tag`), `BoxPlot` (`title`, `series`, `unit`, `width`).
- **API**: `series(label, min_v, q1, median, q3, max_v, delta_tag)`, `with_outliers(s, [mov]outs)`, `new(title, [mov]series_list, unit)`, `view([bor]bp, [bor]th)`.

### `libitea::treemap` — 2D Proportional `Treemap`

Space-partitioning treemap coloring tiles via OSC 44105 / OKLCH branch tones with WCAG-contrasted centered labels and size captions.
- **Records**: `TreeTile` (`label`, `size_str`, `value`, `tone_ansi`), `Treemap` (`title`, `tiles`, `width`, `height`).
- **API**: `tile(label, size_str, value, tone_ansi)`, `new(title, [mov]tiles)`, `view([bor]tm, [bor]th)`.

### `libitea::bullet` — `BulletGraph` & 100-Unit `Waffle`

Combines two compact KPI widgets in one module:
- **Stephen Few `BulletGraph`**: 3-band qualitative background (`poor_end`, `ok_end`, `max_v`), actual bar, and perpendicular target tick (`actual/target`).
  - Records: `BulletItem`, `BulletGraph`.
  - API: `item(label, actual, target, max_v, poor_end, ok_end, unit)`, `new(title, [mov]items)`, `view([bor]bg, [bor]th)`.
- **100-Unit Half-Block `Waffle` Grid**: Proportional 10×10 percentage matrix with legend.
  - Records: `WaffleSlice` (`label`, `percent`, `tone_ansi`), `Waffle` (`title`, `slices`).
  - API: `waffle_slice(label, percent, tone_ansi)`, `new_waffle(title, [mov]slices)`, `view_waffle([bor]wf, [bor]th)`.

### `libitea::funnel` — Conversion `Funnel`

Centered symmetric conversion funnel with trapezoidal connectors and stage-to-stage drop-off percentages.
- **Records**: `Stage` (`label`, `value`), `Funnel` (`title`, `stages`, `width`, `tone_ansi`).
- **API**: `stage(label, value)`, `new(title, [mov]stages)`, `view([bor]fn, [bor]th)`.

---

## Profiling, Scheduling & Tracing

### `libitea::flamegraph` — Icicle / `FlameGraph`

Call-stack profiler rendering nested horizontal `levels: vec[vec[Span]]` with 1/8-cell hairline gaps, focused span highlighting, and warm OKLCH / OSC 44105 palettes (`use_osc_tone`).
- **Records**: `Span` (`name`, `start_pct`, `width_pct`, `focused`), `FlameGraph` (`title`, `levels`, `width`, `use_osc_tone`).
- **API**: `span(name, start_pct, width_pct)`, `span_focused(name, start_pct, width_pct)`, `new(title, [mov]levels)`, `view([bor]fg, [bor]th)`.

### `libitea::gantt` — `Gantt` Schedule Chart

Timeline schedule with fractional progress bars, diamond milestones (`milestone`), state colors (`STATE_QUEUED` `0`, `STATE_ACTIVE` `1`, `STATE_DONE` `2`, `STATE_RISK` `3`), and a vertical `today_unit` marker.
- **Records**: `GanttTask` (`name`, `start`, `duration`, `progress`, `state`, `milestone`), `Gantt` (`title`, `tasks`, `total_units`, `today_unit`, `ruler_labels`, `width`).
- **API**: `task(name, start, duration, progress, state)`, `milestone(name, day, state)`, `new(title, [mov]tasks, total_units, today_unit)`, `view([bor]g, [bor]th)`.

### `libitea::waterfall` — Trace Span `Waterfall`

HTTP phase and OpenTelemetry distributed trace waterfall displaying depth-indented spans aligned against a millisecond ruler (`total_ms`) with error markers (`is_err`).
- **Records**: `TraceSpan` (`name`, `depth`, `start_ms`, `dur_ms`, `tone_ansi`, `is_err`), `Waterfall` (`title`, `spans`, `total_ms`, `width`).
- **API**: `span(name, depth, start_ms, dur_ms, tone_ansi, is_err)`, `new(title, [mov]spans, total_ms)`, `view([bor]wf, [bor]th)`.

---

## Audio & Signal DSP (`libitea::spectrum`)

Three real-time signal widgets exported from `libitea::spectrum`:

| Widget | Record & Fields | Constructor & Renderer |
| --- | --- | --- |
| **FFT Spectrum** (`cava`-style) | `Spectrum` (`title`, `bands`, `peaks`, `height`, `bar_w`) | `new_spectrum(title, [mov]bands, [mov]peaks)` / `view_spectrum([bor]sp, [bor]th)` |
| **Ballistic VU Meter** (`vumz`-style) | `VuMeter` (`title`, `left_db`, `right_db`, `peak_l`, `peak_r`, `width`) | `new_vu(title, left_db, right_db, peak_l, peak_r)` / `view_vu([bor]vu, [bor]th)` |
| **Braille Oscilloscope** (`scope-tui`-style) | `Oscilloscope` (`title`, `samples`, `width`, `height`) | `new_scope(title, [mov]samples)` / `view_scope([bor]sc, [bor]th)` |
