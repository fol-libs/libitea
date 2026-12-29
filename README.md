# libitea

Pure-FOL styled ANSI widget library powered by [libcolr](https://github.com/fol-libs/libcolr).

`libitea` focuses exclusively on composable, pure-state widgets and ANSI string rendering — independent of any terminal engine or layout manager (`libftui` owns full-screen cells, input loops, and pane layouts; `libcolr` owns color science and OSC 44xxx styling).

## Powered by `libcolr`

- **OSC 44105 Dynamic Palette Tones & Gradients**: `theme::policy_smart()`, `theme::tone_color`, `theme::paint_toned`, `theme::paint_toned_pill`, `text::tone_gradient_text`, `text::dual_tone_gradient`, `progress::with_tone_ansi`, `digits::with_tone_ansi`, `toneramp` studio — emit live terminal-adaptive OKLCH/OKLab tones on `color0..color255` with automatic `TONE_FALLBACK_BAKE_RGB` fallback.
- **OSC 44101 Per-Cell Opacity & OSC 44100 Namespaces**: `theme::paint_glass_pill`, `theme::paint_ghost`, `theme_glass`, `theme_with_ns`.
- **Perceptual OKLCH themes, gradient borders & contrast**: `theme_dark`, `theme_light`, `theme_tokyo_night`, `theme_catppuccin`, `theme_nord`, `theme_from_seed`, `distinct_palette`, `box` `gradient_border` / `fill_bg` / `shadow`, SGR `4:3` curly & `4:5` dashed underlines, and OSC 8 hyperlinks.

## Modules (4 Foundations + 90 Widgets)

| Category | Namespaces |
| --- | --- |
| **Foundations** | `event`, `theme`, `text`, `box` |
| **Spinners, Loaders & Progress** | `spinner` (48 presets + echo/cli-spinners), `progress` (6 echo styles + 5 themes + bytes/speed/ETA), `loader` (6 kinetic multi-cell loaders), `tasklist`, `multiprogress`, `stepflow`, `banner` |
| **Bubbles Core** | `input`, `textarea`, `list`, `table`, `viewport`, `paginator`, `filepicker`, `help`, `timer`, `stopwatch`, `markdown` |
| **Form Controls & Pickers** | `button`, `checkbox`, `radio`, `toggle`, `dropdown`, `slider`, `rangeslider`, `otpinput`, `colorwheel`, `cronview`, `tabs`, `rating`, `taginput`, `spinbox`, `menu`, `wizard` |
| **Data Visualization & Audio** | `gauge`, `sparkline`, `barchart`, `lineplot`, `heatmap`, `meter`, `donut`, `kpi`, `flamegraph`, `gantt`, `funnel`, `radar`, `scatter`, `candlestick`, `histogram`, `boxplot`, `treemap`, `bullet` (+ `Waffle`), `waterfall`, `spectrum` (+ `VuMeter`, `Oscilloscope`), `monitor` |
| **Workflow & Navigation** | `breadcrumb`, `stepper`, `accordion`, `timeline`, `kanban`, `calendar` |
| **AI Agents, DevTools, Optics & Clocks** | `badge`, `card`, `alert`, `toast`, `modal`, `tree`, `palette`, `diff`, `codeview`, `logview`, `diagnostic`, `flowchart` (+ `Sequence`), `reqbar` (+ `JwtView`, `FlowMirror`), `bigtext`, `digits`, `statusbar`, `skeleton`, `kv`, `toneramp`, `chat`, `tokenbar`, `approval`, `agenttree`, `whichkey`, `hexdump`, `jsonview`, `gitgraph`, `qrcode` (+ `Barcode`, `SysFetch`), `worldclock` (+ `AnalogClock`, `WeatherCard`) |

## Commands

```sh
oslo make verify                   # fmt-check + check + test
oslo make build                    # build library + examples
oslo make run                      # interactive 15-page gallery wiring all 90 widgets (Tab/Shift+Tab)
oslo make run --step showcase      # static widget gallery
oslo make run --step forms         # form controls gallery
oslo make run --step dashboard     # telemetry & charts dashboard
oslo make run --step themes        # OKLCH presets, seed, OSC 44xxx & plain themes
oslo make run --step audit         # per-widget visual audit sheets (LIBITEA_SHEET=1..16)
```
