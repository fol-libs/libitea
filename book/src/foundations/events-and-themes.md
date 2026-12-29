# Events & Themes

The `event` and `theme` modules form the behavioral and visual backbone of `libitea`. Every interactive widget consumes `event::Event`, and every renderer accepts `[bor]theme::Theme`.

---

## `libitea::event`

Pure input event representation and keyboard predicates with built-in vim-style (`h`/`j`/`k`/`l`) and Emacs-style (`Ctrl+A`/`Ctrl+E`) navigation helpers.

### Event Kind Constants

| Constant | Value | Meaning |
| --- | --- | --- |
| `EV_NONE` | `0` | No-op / empty event |
| `EV_KEY` | `1` | Special key press (arrows, enter, tab, ctrl chords, etc.) |
| `EV_CHAR` | `2` | Printable UTF-8 character input |
| `EV_TICK` | `3` | Elapsed time / animation tick (`dt_ms`) |
| `EV_PASTE` | `4` | Bracketed paste string payload |

### Key Constants (`EV_KEY`)

| Constant | Value | Constant | Value | Constant | Value |
| --- | --- | --- | --- | --- | --- |
| `KEY_NONE` | `0` | `KEY_BACKTAB` | `8` | `KEY_CTRL_A` | `16` |
| `KEY_UP` | `1` | `KEY_SPACE` | `9` | `KEY_CTRL_C` | `17` |
| `KEY_DOWN` | `2` | `KEY_BACKSPACE` | `10` | `KEY_CTRL_D` | `18` |
| `KEY_LEFT` | `3` | `KEY_DELETE` | `11` | `KEY_CTRL_E` | `19` |
| `KEY_RIGHT` | `4` | `KEY_HOME` | `12` | `KEY_CTRL_K` | `20` |
| `KEY_ENTER` | `5` | `KEY_END` | `13` | `KEY_CTRL_U` | `21` |
| `KEY_ESC` | `6` | `KEY_PGUP` | `14` | `KEY_CTRL_W` | `22` |
| `KEY_TAB` | `7` | `KEY_PGDN` | `15` | | |

### `Event` Record & Constructors

```fol
typ[exp] Event: rec = {
    kind: int,
    key: int,
    ch: str,
    dt_ms: int,
};
```

- `none(): Event` — empty event (`EV_NONE`).
- `key(k: int): Event` — special key event (`EV_KEY`).
- `char_ev(s: str): Event` — character input (`EV_CHAR`).
- `tick(dt_ms: int): Event` — animation/timer tick (`EV_TICK`).
- `paste(s: str): Event` — pasted text chunk (`EV_PASTE`).

### Event Predicates

All predicates borrow the event (`ev[bor]: Event`):

| Predicate | Matches |
| --- | --- |
| `is_key(ev, k)` | `ev.kind == EV_KEY and ev.key == k` |
| `is_char(ev)` | `ev.kind == EV_CHAR` with non-empty `ev.ch` |
| `is_char_eq(ev, s)` | `ev.kind == EV_CHAR and ev.ch == s` |
| `is_tick(ev)` | `ev.kind == EV_TICK` |
| `is_paste(ev)` | `ev.kind == EV_PASTE` with non-empty `ev.ch` |
| `is_up(ev)` / `is_down(ev)` | `KEY_UP` or `"k"` / `KEY_DOWN` or `"j"` |
| `is_left(ev)` / `is_right(ev)` | `KEY_LEFT` or `"h"` / `KEY_RIGHT` or `"l"` |
| `is_enter(ev)` / `is_esc(ev)` | `KEY_ENTER` / `KEY_ESC` |
| `is_space(ev)` | `KEY_SPACE` or `" "` |
| `is_tab(ev)` / `is_backtab(ev)` | `KEY_TAB` / `KEY_BACKTAB` |
| `is_backspace(ev)` / `is_delete(ev)` | `KEY_BACKSPACE` / `KEY_DELETE` |
| `is_home(ev)` / `is_end(ev)` | `KEY_HOME` or `KEY_CTRL_A` / `KEY_END` or `KEY_CTRL_E` |
| `is_pgup(ev)` / `is_pgdn(ev)` | `KEY_PGUP` / `KEY_PGDN` |

---

## `libitea::theme`

Semantic themes backed by `libcolr` OKLCH color harmonies, automatic WCAG readable foreground selection, three perceptual gradients, and OSC 44xxx terminal extensions.

### The `Theme` Record

`Theme` bundles raw semantic colors, prebuilt `libcolr::Style` roles, three OKLCH gradients, a `libcolr::ColorPolicy`, and OSC 44100/44101 metadata:

| Field Group | Fields |
| --- | --- |
| **Metadata & Policy** | `name: str`, `is_dark: bol`, `policy: libcolr::ColorPolicy`, `ns_slot: int`, `glass_bg_opacity: int` |
| **Semantic Colors (`libcolr::Color`)** | `surface_bg`, `panel_bg`, `fg`, `muted_fg`, `accent`, `accent_fg`, `secondary`, `border_fg`, `border_focus_fg`, `ok`, `warn`, `err`, `info` |
| **Prebuilt Styles (`libcolr::Style`)** | `text`, `muted`, `bold`, `title`, `accent_style`, `accent_solid`, `secondary_style`, `panel`, `border`, `border_focus`, `selection`, `ok_style`, `warn_style`, `err_style`, `info_style` |
| **OKLCH Gradients (`libcolr::Gradient`)** | `grad_accent` (`accent` → `secondary`), `grad_heat` (`ok` → `warn` → `err` at `0.0 / 0.55 / 1.0`), `grad_cool` (`info` → `accent` → `secondary` at `0.0 / 0.5 / 1.0`) |

### Built-in Theme Constructors

| Function | Description |
| --- | --- |
| `theme_dark()` | Default slate + indigo dark theme (`policy_term_full()`). |
| `theme_light()` | Crisp paper + cobalt light theme (`is_dark = false`). |
| `theme_tokyo_night()` | Deep indigo Tokyo Night palette (`#1a1b26` surface, `#7aa2f7` accent). |
| `theme_catppuccin()` | Catppuccin Mocha palette (`#1e1e2e` surface, `#cba6f7` mauve accent). |
| `theme_nord()` | Polar Night & Frost Nord palette (`#2e3440` surface, `#88c0d0` frost accent). |
| `theme_ansi()` | 16-color terminal ANSI theme using `color_default()` surfaces and ANSI slots. |
| `theme_from_seed(seed, is_dark)` | Generates a full harmonious theme from a single `libcolr::Color` seed using `harmony_oklch_analogous(seed, 38.0)`. Mixes tinted dark/light surfaces in OKLab and enforces WCAG AA (`color_contrast_ratio(surf, col) >= 4.5`) by lightening (dark) or darkening (light) `accent`, `secondary`, and `info` in OKLCH. |
| `theme_ansi_toned(accent_idx)` | ANSI palette theme enhanced with **OSC 44105** dynamic OKLCH/OKLab tones (`0` = white, `128` = base palette slot, `255` = black) derived from `accent_idx` (`0..255`). |
| `build_theme(...)` | Low-level constructor accepting all 14 base parameters; automatically derives `accent_fg` via `color_text_color`, `selection` background via OKLab 24% blend, all 15 `libcolr::Style` roles, and all 3 OKLCH gradients. |

### Theme Modifiers & Policy Helpers

| Symbol | Description |
| --- | --- |
| `policy_smart()` (`pro`) | Calls `libcolr::detect_policy()`. When color output is enabled but the terminal does not advertise OSC 44105 tone support (`not caps_has_tones`), sets `pol.tone_fallback = libcolr::TONE_FALLBACK_BAKE_RGB` so toned widgets render exact OKLCH/OKLab colors on every terminal. |
| `theme_named(base, name)` | Returns a copy of `base` with `t.name = name`. |
| `theme_with_policy(base, pol)` | Replaces `base.policy` (e.g., `libcolr::policy_plain()` for `NO_COLOR`, or `policy_smart()`). |
| `theme_glass(base, bg_opacity)` | Applies **OSC 44101** per-cell background opacity (`0..100`) to `panel` (`bg_opacity`) and `selection` (`clamp(bg_opacity + 12, 0, 100)`), appending `"-glass"` to `name`. Also propagates `glass_bg_opacity` to `paint_soft_pill`. |
| `theme_with_ns(base, slot)` | Attaches an **OSC 44100** palette namespace slot to every `libcolr::Style` field on `Theme` when `libcolr::ns_slot_valid(slot)` is true. |
| `track_bg(th)` | Returns the muted bar/slider track background (OKLab 45% mix of `panel_bg` and `border_fg`, or `color_default()` on ANSI themes). |
| `selection_bg(th)` | Returns the active row selection background (OKLab 24% mix of `panel_bg` and `accent`). |
| `distinct_palette(count, th)` | Generates `count` perceptually separated `libcolr::Color` values (seeded `libcolr::distinct_colors`) with contrast >= `4.0` against `th.surface_bg` (or samples `grad_cool` on ANSI themes). Used by multi-series charts (`lineplot`, `barchart`, `donut`, `meter`, `radar`, `scatter`). |

### Example: Composing Themes & Policies

```fol
// 1. Seed-derived OKLCH theme with guaranteed >= 4.5 WCAG contrast
var rose: libitea::theme::Theme = libitea::theme::theme_named(
    libitea::theme::theme_from_seed(libcolr::color_rgb(244, 63, 94), true),
    "seed:rose"
);

// 2. OSC 44105 dynamic toned theme with smart RGB fallback
var[mut] toned: libitea::theme::Theme = libitea::theme::theme_ansi_toned(4);
toned.policy = libitea::theme::policy_smart();

// 3. OSC 44101 translucent glass + OSC 44100 namespace slot 4
var glass_ns: libitea::theme::Theme = libitea::theme::theme_with_ns(
    libitea::theme::theme_glass(libitea::theme::theme_dark(), 80),
    4
);

// 4. Strict NO_COLOR plain policy (emits zero escape codes)
var plain: libitea::theme::Theme = libitea::theme::theme_with_policy(
    libitea::theme::theme_dark(),
    libcolr::policy_plain()
);
```

### Painting Procedures

All painting procedures take `th[bor]: Theme` and honor `th.policy`:

- **Role painters**: `paint(th, [bor]st, s)`, `paint_text`, `paint_muted`, `paint_bold`, `paint_title`, `paint_accent`, `paint_accent_solid`, `paint_secondary`, `paint_border`, `paint_selection`, `paint_panel`, `paint_ok`, `paint_warn`, `paint_err`, `paint_info`.
- **Direct color painters**: `paint_fg(th, c, s)`, `paint_fg_bold(th, c, s)`, `paint_bg(th, bg, s)` (auto WCAG fg), `paint_on_bg(th, fg, bg, bold, s)`, `paint_on_selection(th, fg, bold, s)`.
- **Pills & code**: `paint_pill(th, bg, s)`, `paint_soft_pill(th, c, s)` (falls back to `[s]` under plain policy; blends 22% OKLab tint on RGB themes; applies `glass_bg_opacity` if set), `paint_inline_code(th, s)`.
- **Terminal extensions**:
  - `paint_link(th, [bor]st, label, url)` — emits **OSC 8** clickable hyperlink (`\e]8;;<url>`).
  - `paint_curly_err(th, s)` — emits **SGR `4:3`** curly underline colored with `th.err`.
  - `tone_color(ansi_idx, tone, mode)` (`fun`) — constructs a `libcolr::Color` on palette slot `0..255` with tone `0..255` and mode (`TONE_MODE_OKLCH` or `TONE_MODE_OKLAB`).
  - `paint_toned(th, ansi_idx, tone, mode, bold, s)` — paints foreground text using OSC 44105 dynamic tone.
  - `paint_toned_pill(th, ansi_idx, fg_tone, bg_tone, mode, s)` — paints a bold padded pill with independent foreground/background OSC 44105 tones.
  - `paint_glass_pill(th, col, bg_opacity_pct, s)` — paints a bold pill using **OSC 44101** `bg_opacity(op)` (switches foreground to `color_text_color(col)` when `op >= 65`).
  - `paint_ghost(th, col, fg_opacity_pct, s)` — paints italic translucent ghost text using **OSC 44101** `fg_opacity(op)`.
