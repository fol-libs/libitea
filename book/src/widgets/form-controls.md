# Form Controls & Pickers

`libitea` ships 16 interactive form controls, selectors, numeric steppers, and specialized pickers. Every interactive control follows the pure `update(state, ev) -> state` and `view([bor]state, [bor]th) -> str` contract.

---

## Core Interactive Controls

### `libitea::button` — Semantic `Button`

WCAG-auto-contrasted buttons across six semantic variants:
- **Variants**: `VARIANT_PRIMARY` (`0`), `VARIANT_SECONDARY` (`1`), `VARIANT_OUTLINE` (`2`), `VARIANT_GHOST` (`3`), `VARIANT_DANGER` (`4`), `VARIANT_SUCCESS` (`5`).
- **Record `Button`**: `label`, `icon`, `variant`, `focused`, `disabled`, `activated`.
- **API**: `new(label)`, `with_variant(b, variant)`, `with_icon(b, icon)`, `set_focused(b, f)`, `update(b, ev)` (sets `activated = true` on `Enter`/`Space` when focused and not disabled), `view([bor]b, [bor]th)`.

### `libitea::checkbox` — `Checkbox` & `CheckboxGroup`

Single checkboxes and vertically navigated multi-select groups.
- **Records**:
  - `Checkbox`: `label`, `checked`, `focused`, `disabled`.
  - `CheckboxGroup`: `title`, `items: vec[Checkbox]`, `cursor`, `focused`.
- **Single API**: `new(label, checked)`, `toggle(cb)`, `update(cb, ev)`, `view([bor]cb, [bor]th)`.
- **Group API**: `group_new(title, [mov]labels)`, `group_selected([bor]g): vec[str]`, `group_update(g, ev)` (`up`/`down` moves cursor, `Space`/`Enter` toggles item), `group_view([bor]g, [bor]th)`.

### `libitea::radio` — `RadioGroup`

Single-choice selector supporting both vertical (`horizontal = false`) and inline horizontal (`horizontal = true`) layouts.
- **Records**: `RadioOption` (`label`, `desc`), `RadioGroup` (`title`, `options`, `selected`, `horizontal`, `focused`).
- **API**: `option(label, desc)`, `new(title, [mov]options)`, `value([bor]rg): str`, `update(rg, ev)`, `view([bor]rg, [bor]th)` (active item rendered with `◉`).

### `libitea::toggle` — Pill `Toggle` Switch

Boolean switch with OKLCH active track fill and customizable `on_label` / `off_label`.
- **Record `Toggle`**: `label`, `active`, `on_label`, `off_label`, `focused`.
- **API**: `new(label, active)`, `flip(t)`, `update(t, ev)` (`Space`/`Enter` flips when `focused`), `view([bor]t, [bor]th)`.

### `libitea::dropdown` — Expandable `Select`

Collapsed trigger pill that expands into a navigable option list on `Enter`/`Space`.
- **Record `Select`**: `label`, `options: vec[str]`, `selected`, `cursor`, `open`, `width`, `focused`.
- **API**: `new(label, [mov]options)`, `value([bor]s): str`, `update(s, ev)` (`Enter` opens/commits, `Esc` closes, `up`/`down` navigates when open), `view([bor]s, [bor]th)`.

### `libitea::tabs` — Horizontal `Tabs`

Tab bar with optional per-tab badge pills and three visual styles:
- **Styles**: `STYLE_UNDERLINE` (`0`), `STYLE_PILLS` (`1`), `STYLE_BOXED` (`2`).
- **Records**: `TabItem` (`label`, `badge`), `Tabs` (`items`, `active`, `style`).
- **API**: `tab(label)`, `tab_badged(label, badge)`, `new([mov]items)`, `set_active(tb, idx)`, `update(tb, ev)` (`left`/`right`/`Tab`/`BackTab`), `view([bor]tb, [bor]th)`.

---

## Numeric, Rating & Segmented Inputs

### `libitea::slider` — Single-Value `Slider`

Continuous or stepped numeric slider with OKLCH gradient fill track and thumb indicator.
- **Record `Slider`**: `label`, `min`, `max`, `step`, `value`, `width`, `unit`, `focused`.
- **API**: `new(label, min_v, max_v, step, value)`, `set_value(sl, v)`, `ratio([bor]sl): flt`, `update(sl, ev)` (`left`/`right` steps by `step`, `Home`/`End` jumps to bounds), `view([bor]sl, [bor]th)`.

### `libitea::rangeslider` — Dual-Thumb `RangeSlider`

Two-thumb interval selector with active OKLCH interval fill, collision clamping (`low <= high`), and `Tab` switching between `active_thumb` (`0` = low, `1` = high).
- **Record `RangeSlider`**: `label`, `min_bound`, `max_bound`, `step`, `low`, `high`, `active_thumb`, `width`, `unit`, `focused`.
- **API**: `new(label, min_b, max_b, step, low, high)`, `update(rs, ev)`, `view([bor]rs, [bor]th)`.

### `libitea::spinbox` — Numeric `SpinBox`

Integer stepper with `[-]` / `[+]` affordances, bound dimming at `min`/`max`, optional `unit`, and `compact` mode.
- **Record `SpinBox`**: `label`, `value`, `min`, `max`, `step`, `unit`, `compact`, `focused`.
- **API**: `new(label, value, min_v, max_v, step)`, `with_unit(sb, u)`, `update(sb, ev)`, `view([bor]sb, [bor]th)`.

### `libitea::rating` — Interactive `Rating`

Star, dot, or diamond rating control (`0..max`) with keyboard stepping.
- **Styles**: `STYLE_STARS` (`0`), `STYLE_DOTS` (`1`), `STYLE_DIAMONDS` (`2`).
- **Record `Rating`**: `label`, `value`, `max`, `style`, `focused`.
- **API**: `new(label, value, max_v)`, `update(r, ev)`, `view([bor]r, [bor]th)`.

### `libitea::otpinput` — Segmented `OtpInput`

Boxed passcode / 2FA cell input with group dash separators (`group_size`), active slot highlight, optional masking (`masked`), and inline `error_msg`.
- **Record `OtpInput`**: `label`, `slots`, `group_size`, `value`, `masked`, `focused`, `error_msg`.
- **API**: `new(label, slots)`, `set_value(otp, v)`, `update(otp, ev)` (appends typed characters up to `slots`, `Backspace` removes last char), `view([bor]otp, [bor]th)`.

### `libitea::taginput` — Multi-Chip `TagInput`

Inline tag editor combining removable toned pills with a live `draft` typing cursor.
- **Record `TagInput`**: `label`, `tags: vec[str]`, `draft`, `placeholder`, `width`, `focused`.
- **API**: `new(label, [mov]tags)`, `update(ti, ev)` (typing edits `draft`, `Enter` commits `draft` as a new tag, `Backspace` pops from `draft` or removes the last tag), `view([bor]ti, [bor]th)`.

---

## Menus, Wizards & Domain Pickers

### `libitea::menu` — Floating `ContextMenu`

Popover menu with drop shadow (`shadow`), item icons, keyboard shortcut hints, toggle checkmarks, submenu arrows, danger styling, and non-focusable dividers that cursor navigation skips automatically.
- **Kind constants**: `ITEM_ACTION` (`0`), `ITEM_DIVIDER` (`1`), `ITEM_SUBMENU` (`2`), `ITEM_DANGER` (`3`).
- **Records**: `MenuItem` (`kind`, `icon`, `label`, `shortcut`, `checked`, `show_check`), `ContextMenu` (`title`, `items`, `cursor`, `width`, `shadow`).
- **API**: `action(icon, label, shortcut)`, `toggle_item(label, checked, shortcut)`, `submenu(icon, label)`, `danger(icon, label, shortcut)`, `divider(label)`, `new(title, [mov]items)`, `update(cm, ev)`, `view([bor]cm, [bor]th)`.

### `libitea::wizard` — Multi-Step Form `Wizard`

`huh`-inspired multi-step form composite combining a step header (`"Step X of N"`), left-rail field blocks with hints and inline errors, and Back/Next action buttons.
- **Records**: `WizardField` (`label`, `value`, `hint`, `error`, `focused`), `Wizard` (`title`, `steps`, `current_step`, `fields`, `back_label`, `next_label`, `width`).
- **API**: `field(label, value, hint, error, focused)`, `new(title, [mov]steps, current_step, [mov]fields)`, `view([bor]wz, [bor]th)`.

### `libitea::colorwheel` — 2D OKLCH `ColorWheel` Picker

Interactive half-block 2D lightness × chroma (`L × C`) color plane paired with a hue rail, live hex swatch, and WCAG contrast readout against dark/light backgrounds.
- **Record `ColorWheel`**: `title`, `lightness`, `chroma`, `hue`, `plane_w`, `plane_h`.
- **API**: `new(title, l, c, h)`, `update(cw, ev)` (navigates `L`, `C`, `H`), `selected_color([bor]cw): libcolr::Color`, `view([bor]cw, [bor]th)`.

### `libitea::cronview` — `CronView` Schedule Dissector

Cron expression inspector with aligned per-field pointers, plain-English `summary`, `next_run` countdown, and a 24-hour firing ruler (`24h:`).
- **Records**: `CronField` (`raw`, `name`, `meaning`), `CronView` (`title`, `fields`, `summary`, `next_run`, `active_hours: vec[int]`, `width`).
- **API**: `field(raw, name, meaning)`, `new(title, [mov]fields, summary, next_run, [mov]active_hours)`, `view([bor]cv, [bor]th)`.

```fol
// Quick form slice: OTP + RangeSlider + ColorWheel
var otp: libitea::otpinput::OtpInput = libitea::otpinput::set_value(
    libitea::otpinput::new("2FA Code", 6),
    "482"
);
var[mut] rs: libitea::rangeslider::RangeSlider = libitea::rangeslider::new("Temp", 0.0, 100.0, 5.0, 25.0, 75.0);
rs.unit = "°";
var cw: libitea::colorwheel::ColorWheel = libitea::colorwheel::new("OKLCH", 0.72, 0.18, 250.0);
```
