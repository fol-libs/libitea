# Runnable Examples

`libitea` includes **six runnable example binaries** declared in `build.fol` and wired to `oslo make run --step <name>`. Five examples are pure ANSI stdout showcases (zero `libftui` dependency); `gallery` demonstrates full-screen interactive hosting inside `libftui`.

| Step Name | Source File | Mode | Highlights |
| --- | --- | --- | --- |
| `gallery` *(default)* | `examples/gallery/main.fol` | Interactive full-screen (`libftui`) | All 90 widgets wired across 15 switchable 4-pane pages + 8 live themes. |
| `showcase` | `examples/showcase/main.fol` | Static ANSI stdout | Hero overview: gradient banner, badges, spinner, progress bars, tabs, side-by-side cards, alert, Markdown + OSC 8, command palette, help bar. |
| `forms` | `examples/forms/main.fol` | Static ANSI stdout | Form controls: ghost-suggestion & error-validated inputs, checkbox group, radio group, toggles, slider, open dropdown, button variants, confirm modal. |
| `dashboard` | `examples/dashboard/main.fol` | Static ANSI stdout | Telemetry & data: smooth/segmented gauges, heat sparkline, bar chart, sorted table, tree + toast side-by-side, timer + stopwatch. |
| `themes` | `examples/themes/main.fol` | Static ANSI stdout | 8-theme comparison grid: `dark`, `light`, `tokyo-night`, `catppuccin`, `nord`, `seed:rose`, `ansi-toned` (with `policy_smart()`), and `plain (NO_COLOR)`. |
| `audit` | `examples/audit/main.fol` | Parameterized static sheets | 17 dense per-widget visual audit sheets (`LIBITEA_SHEET=1..17`) with selectable `LIBITEA_THEME`. |

---

## 1. `gallery` — Interactive 15-Page Full-Screen Gallery

```sh
oslo make run
# or explicitly:
oslo make run --step gallery
```

`examples/gallery/main.fol` is the reference blueprint for integrating `libitea` inside `libftui`:

- **ANSI-to-Cell Blitter (`blit_ansi`)**: Parses CSI SGR attributes (`bold`, `dim`, `italic`, `reverse`, `strikethrough`, underline styles `4:1..4:5`, 256-color and 24-bit RGB foreground/background/underline colors) and **OSC 8** hyperlinks directly into `libftui::core::cell::Cell` buffers.
- **Event Translation (`key_to_itea_event`)**: Translates `libftui::protocol::input::Key` into `libitea::event::Event` so widgets receive pure key/char events without knowing about `libftui`.
- **Keyboard Controls**:
  - `Tab` / `Shift+Tab` — cycle across all 15 pages
  - `p` — cycle pane focus across the 4 panes (`1..4`)
  - `t` — cycle live across 8 synchronized `libitea` + `libftui` themes (`dark`, `tokyo-night`, `catppuccin`, `nord`, `light`, `seed:rose`, `seed:mint`, `ansi-toned`)
  - Arrow keys / `Enter` / `Space` / typing — interact directly with the focused pane's widgets
  - `q` — quit

### All 15 Gallery Pages

| Page | Title | Featured Modules |
| --- | --- | --- |
| 1 | Hero & Chrome | `bigtext`, `statusbar`, `badge`, `card`, `alert`, `tabs`, `markdown`, `banner` |
| 2 | 48 Spinners Live | All 48 `spinner` presets animating live (including OSC 44105 toned columns) |
| 3 | Loaders & Progress | All 6 `loader` kinds, `progress` echo themes/styles/bounce, `multiprogress`, `tasklist`, `stepflow` |
| 4 | Text & Tag Inputs | `input` (ghost, error, password), `textarea`, `taginput`, `otpinput`, `wizard` |
| 5 | Controls & Overlays | `checkbox`, `radio`, `toggle`, `dropdown`, `slider`, `rangeslider`, `spinbox`, `rating`, `button`, `modal`, `help`, `menu`, `whichkey` |
| 6 | Lists, Tables & Files | `list`, `palette`, `table`, `viewport`, `filepicker`, `tree`, `toast`, `timer`, `stopwatch` |
| 7 | Charts & Telemetry | `kpi`, `gauge`, `sparkline`, `lineplot`, `barchart`, `meter`, `donut`, `heatmap` |
| 8 | Finance & Stats Viz | `candlestick`, `histogram`, `boxplot`, `treemap`, `bullet`, `Waffle` |
| 9 | Advanced Viz & Monitor | `flamegraph`, `gantt`, `funnel`, `radar`, `scatter`, `monitor` |
| 10 | Workflow & Planning | `breadcrumb`, `stepper`, `accordion`, `timeline`, `kanban`, `calendar` |
| 11 | Code, Diff & Logs | `diff`, `codeview`, `logview`, `diagnostic`, `kv`, `skeleton` |
| 12 | Net, Binary & Diagrams | `reqbar`, `JwtView`, `FlowMirror`, `waterfall`, `hexdump`, `jsonview`, `gitgraph`, `DiffStat`, `flowchart`, `Sequence` |
| 13 | AI Agents & OSC 44 | `chat`, `tokenbar`, `approval`, `agenttree`, `toneramp`, `digits` |
| 14 | Color, Audio & Clocks | `colorwheel`, `cronview`, `spectrum`, `VuMeter`, `Oscilloscope`, `qrcode`, `Barcode`, `SysFetch`, `worldclock`, `AnalogClock`, `WeatherCard` |
| 15 | Themes & Policies | Live side-by-side comparison of presets, seed themes, OSC 44105 toned, glass, and plain policies |

---

## 2. `showcase` — Static Widget Gallery

```sh
oslo make run --step showcase
```

Demonstrates composing pure `libitea` output straight to stdout via `std::io::echo_str`:
- `text::gradient_text_bold` headline and `box::divider`
- `badge::solid`, `badge::soft`, `badge::outline`, and `badge::status_dot`
- `spinner` paired horizontally with standard and `with_heat` `progress` bars
- `tabs` with badged tab counts
- Two `card` panels (one embedding an `alert`) placed side by side using `box::join_horizontal`
- `markdown::render` with bold, italic, inline code, blockquote, and OSC 8 link
- Filtered `palette` (`event::char_ev("th")`) and `help` keybinding bar

---

## 3. `forms` — Form Controls Showcase

```sh
oslo make run --step forms
```

Renders a complete form stack demonstrating pure state transitions before rendering:
- Focused `input` with `"libitea"` ghost suggestion and unfocused `VAL_ERR` input with SGR `4:3` curly underline
- `checkbox::CheckboxGroup` (toggled via `KEY_SPACE` / `KEY_DOWN`) beside a `radio::RadioGroup`
- Focused and unfocused `toggle` switches and a percentage `slider`
- Expanded `dropdown::Select` opened and stepped with `KEY_ENTER` + `KEY_DOWN`
- `button` variants (`VARIANT_PRIMARY` with `"✓"` icon, `VARIANT_OUTLINE`, `VARIANT_DANGER`)
- Shadowed `modal::confirm` dialog with custom `"Publish"` / `"Cancel"` labels

---

## 4. `dashboard` — Telemetry & Data Dashboard

```sh
oslo make run --step dashboard
```

Renders a multi-row observability view:
- Side-by-side continuous (`show_bounds = true`) and segmented `gauge` meters
- Heat-colored `sparkline` (`use_heat = true`) and horizontal `barchart`
- Bordered `table` with `ALIGN_LEFT` / `ALIGN_CENTER` columns and active cursor row
- Expanded `tree` paired beside a ticking `toast` notification
- Ticked `timer` countdown and lapped `stopwatch`

---

## 5. `themes` — Theme & Policy Matrix

```sh
oslo make run --step themes
```

Renders an identical sample card (`badge::solid`, `badge::soft`, `badge::outline`, `progress` at 68%) across 8 themes in a 4×2 grid (`box::join_horizontal`):
1. `dark` (`theme_dark()`)
2. `light` (`theme_light()`, with `c.fill_bg = true` so inner backgrounds stay crisp on dark terminals)
3. `tokyo-night` (`theme_tokyo_night()`)
4. `catppuccin` (`theme_catppuccin()`)
5. `nord` (`theme_nord()`)
6. `seed:rose` (`theme_from_seed(color_rgb(244, 63, 94), true)`)
7. `ansi-toned` (`theme_ansi_toned(4)` with `policy_smart()`)
8. `plain (NO_COLOR)` (`theme_with_policy(theme_dark(), libcolr::policy_plain())`)

---

## 6. `audit` — Visual Audit Sheets (`LIBITEA_SHEET=1..17`)

```sh
LIBITEA_SHEET=1 LIBITEA_THEME=dark oslo make run --step audit
LIBITEA_SHEET=7 LIBITEA_THEME=toned oslo make run --step audit
LIBITEA_SHEET=13 LIBITEA_THEME=catppuccin oslo make run --step audit
```

`examples/audit/main.fol` renders **17 curated high-density visual sheets** (`sheet_1` through `sheet_17`) used for per-widget screenshot audits. Controlled by two environment variables:

- `LIBITEA_SHEET`: `"1"` through `"17"` (defaults to `"1"`):
  - `1`: BigText, StatusBar, Badges, Spinners, Progress, Tabs (all 3 styles)
  - `2`: List, Palette, Viewport, FilePicker, Paginator (all 3 styles)
  - `3`: Full Forms sheet (Input states, TextArea, Checkbox, Radio, Toggle, Rating, Slider, Dropdown, Buttons, Modal)
  - `4`: KPIs, Braille LinePlot, Donut, Meter, Heatmap, Vertical BarChart
  - `5`: Breadcrumb, Stepper, Accordion, Timeline, Kanban, Calendar
  - `6`: DiffView, CodeView, LogView, KvCard, Skeleton, Bordered Alert, Toast
  - `7`: OSC 44105 `ToneRamp` studio, `Digits`, `tone_gradient_text`, `dual_tone_gradient`, toned `Progress` bars, and OSC 44101 glass/ghost pills
  - `8`: FlameGraph, Gantt, Funnel, Scatter, Radar
  - `9`: ChatThread, JsonView, HexDump, GitGraph, DiffStat
  - `10`: Monitor, ContextMenu, Wizard, TagInput, SpinBox
  - `11`: Complete 4×12 catalog of all 48 Spinners + lifecycle states + all 6 Kinetic Loaders
  - `12`: Echo BarThemes/Styles, MultiProgress, TaskList, StepFlow, Heavy Banner
  - `13`: AI Agent UX (`TokenBar`, `OtpInput`, `RangeSlider`, `ApprovalCard`, `WhichKey`, `AgentTree`)
  - `14`: Financial & Stats (`Candlestick`, `Histogram`, `BoxPlot`, `Treemap`, `BulletGraph`, `Waffle`)
  - `15`: DevTools & Tracing (`ReqBar`, `Waterfall`, `Diagnostic`, `Flowchart`, `Sequence`, `JwtView`, `FlowMirror`)
  - `16`: Pickers & Audio DSP (`ColorWheel`, `CronView`, `Spectrum`, `VuMeter`, `Oscilloscope`)
  - `17`: Optics & Clocks (`QrCode`, `Barcode`, `SysFetch`, `WorldClock`, `AnalogClock`, `WeatherCard`)
- `LIBITEA_THEME`: `"dark"` (default), `"light"`, `"catppuccin"`, `"nord"`, `"tokyo"`, `"toned"`, or `"plain"`. All non-plain themes apply `theme::policy_smart()`.
