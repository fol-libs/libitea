# Chrome, Feedback & Displays

Eleven widgets for badges, cards, callouts, ephemeral toasts, confirmation dialogs, oversized typography, status bars, loading skeletons, metadata cards, and interactive OSC 44105/44101 tone inspection.

---

## `libitea::badge` — Pills, Dots & Keycaps

Stateless inline semantic pills with automatic WCAG contrast (`STYLE_SOLID`), 22% OKLab tinted surfaces (`STYLE_SOFT`), bordered tags (`STYLE_OUTLINE`), status dots, and keyboard keycaps.

- **Tone constants**: `TONE_NEUTRAL` (`0`), `TONE_ACCENT` (`1`), `TONE_SECONDARY` (`2`), `TONE_OK` (`3`), `TONE_WARN` (`4`), `TONE_ERR` (`5`), `TONE_INFO` (`6`).
- **Style constants**: `STYLE_SOLID` (`0`), `STYLE_SOFT` (`1`), `STYLE_OUTLINE` (`2`).
- **Procedures**:
  - `custom(label, col, style, [bor]th)`
  - `view(label, tone, style, [bor]th)`
  - `solid(label, tone, [bor]th)`, `soft(label, tone, [bor]th)`, `outline(label, tone, [bor]th)`
  - `status_dot(label, tone, [bor]th)` — colored dot + label
  - `keycap(keys, [bor]th)` — styled keyboard shortcut cap

---

## `libitea::card` — Structured `Card` Container

High-level wrapper over `box::frame` adding an optional header badge (`badge_text` / `badge_tone`), `subtitle`, `footer`, `gradient_title`, `fill_bg`, and `shadow`.

- **Record `Card`**: `title`, `subtitle`, `badge_text`, `badge_tone`, `body`, `footer`, `width`, `border`, `focused`, `gradient_title`, `fill_bg`, `shadow`.
- **API**: `new(title, body)`, `with_subtitle(c, s)`, `with_footer(c, f)`, `with_width(c, w)`, `with_badge(c, text_s, tone)`, `view([bor]c, [bor]th)`.

---

## `libitea::alert` — Semantic `Alert` Banner

Callout banner with severity icons, colored accent rail, optional full border (`bordered`), and word-wrapped body text.

- **Level constants**: `LEVEL_INFO` (`0`), `LEVEL_OK` (`1`), `LEVEL_WARN` (`2`), `LEVEL_ERR` (`3`). (Also reused by `toast`.)
- **Record `Alert`**: `level`, `title`, `message`, `width`, `bordered`.
- **API**: `new(level, title, message)`, `view([bor]a, [bor]th)`.

---

## `libitea::toast` — Ephemeral TTL `Toast`

Self-expiring notification banner featuring a shrinking bottom TTL progress bar. Renders `""` once expired (`remaining_ms == 0`) or dismissed (`Esc`).

- **Record `Toast`**: `level` (`alert::LEVEL_*`), `title`, `message`, `ttl_ms` (min `100`), `remaining_ms`, `width` (`40`), `dismissed`.
- **API**: `new(level, title, message, ttl_ms)`, `is_visible([bor]t): bol`, `tick(t, dt_ms)`, `dismiss(t)`, `update(t, ev)` (decrements on `EV_TICK`, dismisses on `KEY_ESC`), `view([bor]t, [bor]th)`.

---

## `libitea::modal` — Confirmation `Modal` Dialog

Shadowed dialog box with wrapped message text and keyboard-focusable Confirm/Cancel `button` controls.

- **State constants**: `STATE_PENDING` (`0`), `STATE_CONFIRMED` (`1`), `STATE_CANCELLED` (`2`).
- **Record `Modal`**: `title`, `message`, `confirm_label` (`"Confirm"`), `cancel_label` (`"Cancel"`), `danger` (`false`), `focus_confirm` (`true`), `state`, `width` (`46`).
- **API**: `confirm(title, message)`, `with_danger(m, d)`, `with_labels(m, ok_lbl, cancel_lbl)`, `update(m, ev)` (`Left`/`Right`/`Tab`/`BackTab` switches button focus, `Enter`/`Space` commits, `Esc` cancels), `view([bor]m, [bor]th)`.

---

## `libitea::bigtext` — 3-Row Half-Block `BigText`

Compact 3-row Unicode half-block banner font painted with a horizontal OKLCH gradient (`grad_accent` or `grad_cool`).

- **Record `BigText`**: `content`, `use_gradient`, `use_cool`.
- **API**: `new(content)`, `view([bor]bt, [bor]th)`.

---

## `libitea::digits` — 3×3 Heavy Box-Drawing `Digits`

Textual-inspired 3-row heavy box-drawing digital display (`0-9`, `:`, `.`, `%`, `-`, `+`, etc.) for clocks, counters, and KPI readouts, with optional **OSC 44105** palette tone coloring (`with_tone_ansi`) and `subtitle`.

- **Record `Digits`**: `value`, `use_gradient`, `tone_ansi`, `subtitle`.
- **API**: `new(value)`, `with_tone_ansi(d, ansi_idx)`, `with_subtitle(d, sub)`, `view([bor]d, [bor]th)`.

---

## `libitea::statusbar` — 3-Zone `StatusBar`

Full-width status bar aligning `left`, `center`, and `right` segment groups with optional pure-Unicode half-block pill caps (`pill_caps`) and clean `NO_COLOR` output.

- **Records**: `BarItem` (`text`, `tone`, `solid`), `StatusBar` (`left`, `center`, `right`, `width`, `pill_caps`).
- **API**: `item(text_s, tone, solid)`, `new([mov]left, [mov]center, [mov]right, width)`, `view([bor]sb, [bor]th)`.

---

## `libitea::skeleton` — Animated Shimmer `Skeleton`

OKLab shimmer loading placeholder with configurable line count, width, optional circular/block `avatar`, and advancing wave `phase`.

- **Record `Skeleton`**: `width`, `lines`, `avatar`, `phase`.
- **API**: `new(width, lines)`, `with_avatar(sk, enabled)`, `tick(sk)`, `update(sk, ev)`, `view([bor]sk, [bor]th)`.

---

## `libitea::kv` — Key-Value Inspector `KvCard`

Aligned key-value metadata card supporting plain values, semantically toned values (`badge::TONE_*`), and clickable **OSC 8** hyperlinks.

- **Records**: `KvRow` (`key`, `value`, `tone`, `url`), `KvCard` (`title`, `rows`, `width`, `bordered`).
- **API**: `row(key, value)`, `row_toned(key, value, tone)`, `row_link(key, label, url)`, `new(title, [mov]rows)`, `view([bor]kv, [bor]th)`.

---

## `libitea::toneramp` — OSC 44105 / 44101 `ToneRamp` Studio

Live terminal palette inspector rendering multi-step **OSC 44105** OKLCH/OKLab tone ramps across arbitrary ANSI palette indices (`color1..color6` in `default_studio()`), paired with toned pill previews (`show_pills`) and **OSC 44101** translucent glass opacity swatches (`show_glass`).

- **Record `ToneRamp`**: `title`, `indices: vec[int]`, `steps`, `use_oklch`, `show_pills`, `show_glass`, `width`.
- **API**: `new(title, [mov]indices)`, `default_studio()`, `view([bor]tr, [bor]th)`.
