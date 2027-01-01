# Text & Box Composition

`libitea::text` and `libitea::box` provide ANSI-aware string measurement, truncation, wrapping, OKLCH/OSC 44105 gradients, fuzzy matching, framed containers, and horizontal/vertical composition.

---

## `libitea::text`

All width, padding, alignment, and truncation functions operate on **visible terminal cell columns** (ignoring CSI SGR and OSC escape sequences and accounting for UTF-8 character widths via `libcolr::utf8_char_width`).

### Alignment Constants

| Constant | Value |
| --- | --- |
| `ALIGN_LEFT` | `0` |
| `ALIGN_CENTER` | `1` |
| `ALIGN_RIGHT` | `2` |

### Measurement, Padding & Line Operations

| Function | Signature | Behavior |
| --- | --- | --- |
| `width` | `fun width(s: str): int` | Visible display column width (`libcolr::visible_len`). |
| `strip` | `fun strip(s: str): str` | Removes all ANSI/OSC escape sequences (`libcolr::strip_ansi`). |
| `repeat` | `fun repeat(s: str, count: int): str` | Repeats `s` `count` times (empty if `count <= 0`). |
| `pad_right` | `fun pad_right(s: str, target_w: int): str` | Pads right with spaces to at least `target_w` visible columns. |
| `pad_left` | `fun pad_left(s: str, target_w: int): str` | Pads left with spaces to at least `target_w` visible columns. |
| `center` | `fun center(s: str, target_w: int): str` | Centers `s` within `target_w` visible columns. |
| `align` | `fun align(s: str, target_w: int, mode: int): str` | Dispatches to `pad_right`, `center`, or `pad_left` using `ALIGN_*`. |
| `split_lines` | `fun split_lines(s: str): vec[str]` | Splits on `\n` and strips trailing `\r`. Returns `{""}` for empty string. |
| `join_lines` | `fun join_lines(lines[bor]: vec[str]): str` | Joins lines with `"\n"`. |
| `max_line_width` | `fun max_line_width(lines[bor]: vec[str]): int` | Maximum visible column width across all lines. |

### ANSI-Safe Truncation, Fitting & Wrapping

- `truncate(s: str, max_w: int, ellipsis: str): str` — Truncates `s` to `max_w` visible columns, preserving leading ANSI CSI/OSC sequences. If an escape sequence or OSC 8 hyperlink was opened before the cut point, cleanly appends `\e]8;;\e\\` and `\e[0m` before appending `ellipsis`.
- `fit(s: str, target_w: int, mode: int): str` — Truncates `s` with `"…"` if wider than `target_w`, then aligns to exact `target_w`.
- `wrap(s: str, max_w: int): vec[str]` — Word-wraps plain text on spaces while preserving hard line breaks.

### OKLCH & OSC 44105 Gradient Text

| Procedure | Signature | Description |
| --- | --- | --- |
| `gradient_text` | `pro gradient_text(s: str, grad[bor]: libcolr::Gradient, pol[bor]: libcolr::ColorPolicy): str` | Paints each UTF-8 character across `grad` (non-bold). |
| `gradient_text_bold` | `pro gradient_text_bold(s: str, grad[bor]: libcolr::Gradient, pol[bor]: libcolr::ColorPolicy): str` | Bold per-character OKLCH gradient text. |
| `gradient_text_styled` | `pro gradient_text_styled(s: str, grad[bor]: libcolr::Gradient, bold: bol, pol[bor]: libcolr::ColorPolicy): str` | Configurable bold flag for per-character gradient text. |
| `tone_gradient_text` | `pro tone_gradient_text(s: str, ansi_idx: int, tone_start: int, tone_end: int, mode: u8, bold: bol, pol[bor]: libcolr::ColorPolicy): str` | Sweeps OSC 44105 tones from `tone_start` to `tone_end` across a single ANSI palette index (`0..255`). |
| `dual_tone_gradient` | `pro dual_tone_gradient(s: str, idx_a: int, idx_b: int, tone_a: int, tone_b: int, mode: u8, bold: bol, pol[bor]: libcolr::ColorPolicy): str` | Two-stop OSC 44105 tone sweep: first half sweeps `idx_a` from `tone_a` → `128`, second half sweeps `idx_b` from `128` → `tone_b`. |

### Fuzzy Scoring & Match Highlighting

Used by `list` and `palette`:

- `fuzzy_score(text: str, query: str): int` — Case-insensitive scorer returning `0` on empty query, `-1` on mismatch, high bonus (`100..140`) on contiguous substring/prefix matches, and streak-weighted subsequence scores otherwise.
- `highlight_query(s: str, query: str, base_st[bor]: libcolr::Style, match_st[bor]: libcolr::Style, pol[bor]: libcolr::ColorPolicy): str` — Renders `s` with matching substring or subsequence characters painted in `match_st` and remaining characters in `base_st`.

```fol
var title: str = libitea::text::gradient_text_bold("OKLCH Banner", [bor]th.grad_accent, [bor]th.policy);
var clipped: str = libitea::text::truncate(title, 8, "…");
var flame: str = libitea::text::tone_gradient_text("FLAME", 1, 45, 180, libcolr::TONE_MODE_OKLCH, true, [bor]th.policy);
var dual: str = libitea::text::dual_tone_gradient("SAPPHIRE→CYAN", 4, 6, 48, 86, libcolr::TONE_MODE_OKLCH, true, [bor]th.policy);
```

---

## `libitea::box`

Declarative box framing, horizontal rules, and multi-block grid composition.

### Border Presets

| Constant | Value | Corners & Edges |
| --- | --- | --- |
| `BORDER_NONE` | `0` | Spaces (invisible frame) |
| `BORDER_NORMAL` | `1` | `┌ ─ ┐ │ └ ┘` |
| `BORDER_ROUNDED` | `2` | `╭ ─ ╮ │ ╰ ╯` (default) |
| `BORDER_THICK` | `3` | `┏ ━ ┓ ┃ ┗ ┛` |
| `BORDER_DOUBLE` | `4` | `╔ ═ ╗ ║ ╚ ╝` |
| `BORDER_ASCII` | `5` | `+ - + \| + +` |
| `BORDER_BLOCK` | `6` | `▛ ▀ ▜ ▌ ▐ ▙ ▄ ▟` |
| `BORDER_DASHED` | `7` | `╭ ┄ ╮ ┆ ╰ ╯` |

`border_chars(kind: int): BorderChars` returns the 8-field `BorderChars` record (`tl`, `t`, `tr`, `l`, `r`, `bl`, `b`, `br`).

### `FrameOpts` & `frame`

Construct default options with `frame_opts(): FrameOpts` and customize fields directly:

```fol
typ[exp] FrameOpts: rec = {
    border: int,          // default: BORDER_ROUNDED
    title: str,           // embedded in top border
    subtitle: str,        // muted text after title in top border
    footer: str,          // right-aligned muted label in bottom border
    width: int,           // 0 = auto-size to content/title/footer
    pad_x: int,           // default: 1
    pad_y: int,           // default: 0
    focused: bol,         // switches border to th.border_focus
    gradient_title: bol,  // renders title with text::gradient_text_bold
    accent_border: bol,   // forces th.border_focus even when unfocused
    gradient_border: bol, // paints top/bottom/sides with th.grad_accent
    fill_bg: bol,         // fills interior with th.surface_bg, reinjecting bg after inner SGR resets
    shadow: bol,          // draws a 1-cell drop shadow using "░" on right and bottom
};
```

> **Background Re-injection (`fill_bg`)**: When `opts.fill_bg = true` on a theme with an RGB `surface_bg`, `box::frame` automatically scans inner lines for `\e[0m` resets and re-injects the surface background SGR sequence so styled child widgets inside a light or tinted card never leave dark holes.

### Dividers & Block Joining

- `divider(label: str, width: int, th[bor]: theme::Theme): str` — Renders a horizontal rule (`─`) of at least 4 columns, optionally centering `label` in `th.muted`.
- `join_horizontal(gap: int, blocks[bor]: vec[str]): str` — Places multi-line ANSI string blocks side by side separated by `gap` spaces, padding each block's lines to its own maximum visible width and balancing block heights with blank rows.
- `join_vertical(gap: int, blocks[bor]: vec[str]): str` — Stacks multi-line string blocks vertically with `gap` empty lines between them.

```fol
var[mut] opts: libitea::box::FrameOpts = libitea::box::frame_opts();
opts.title = "Engine";
opts.subtitle = "v0.8.1";
opts.footer = "OKLCH • OSC 44xxx";
opts.width = 36;
opts.gradient_title = true;
opts.gradient_border = true;
opts.shadow = true;

var left: str = libitea::box::frame("Pure ANSI string framing.", [bor]opts, [bor]th);
var right: str = libitea::box::frame("Side-by-side block joining.", [bor]opts, [bor]th);
var row: vec[str] = { left, right };
std::io::echo_str(libitea::box::join_horizontal(2, [bor]row));
```
