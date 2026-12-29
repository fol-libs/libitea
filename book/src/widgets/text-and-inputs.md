# Text, Inputs & Documents

These seven Bubbles-inspired modules handle single-line and multi-line text editing, Markdown rendering, scrollable panes, keyboard help bars, pagination, and directory browsing.

---

## `libitea::input` — Single-Line `TextInput`

Single-line editor featuring horizontal viewport scrolling, UTF-8-safe password bullet masking (`•`), ghost autocomplete suggestions, character limits, and semantic validation with SGR `4:3` curly error underlines and `4:5` dashed warning underlines.

### Validation Constants

`VAL_NONE` (`0`), `VAL_OK` (`1`), `VAL_WARN` (`2`), `VAL_ERR` (`3`).

### State & API

- **Record `TextInput`**: `value`, `cursor`, `prompt` (default `"❯ "`), `placeholder`, `suggestion`, `width` (`32`), `char_limit` (`0` = unlimited), `focused` (`true`), `password` (`false`), `validation`, `validation_msg`.
- **Constructors & builders**: `new(placeholder)`, `set_value(inp, v)`, `set_validation(inp, state, msg)`, `with_suggestion(inp, s)`, `with_password(inp, enabled)`.
- **Update & view**: `update(inp, ev)`, `view([bor]inp, [bor]th)`.

### Key Bindings (`update` when `focused == true`)

| Key | Action |
| --- | --- |
| `KEY_LEFT` / `KEY_RIGHT` | Move cursor; `KEY_RIGHT` at end of text accepts `suggestion` when it starts with `value`. |
| `Home` / `Ctrl+A`, `End` / `Ctrl+E` | Jump to start or end of text. |
| `Ctrl+U` / `Ctrl+K` | Kill text before cursor / after cursor. |
| `Backspace` / `Delete` | Delete character before / at cursor. |
| `EV_CHAR` / `EV_PASTE` | Insert text, respecting `char_limit`. |

```fol
var[mut] inp: libitea::input::TextInput = libitea::input::with_suggestion(
    libitea::input::new("package"),
    "libitea"
);
inp = libitea::input::update(inp, libitea::event::char_ev("lib"));
inp = libitea::input::update(inp, libitea::event::key(libitea::event::KEY_RIGHT)); // accepts "libitea"
inp = libitea::input::set_validation(inp, libitea::input::VAL_OK, "Valid package");
std::io::echo_str(libitea::input::view([bor]inp, [bor]th));
```

---

## `libitea::textarea` — Multi-Line `TextArea`

Framed multi-line editor with line-number gutter, active line indicator, vertical & horizontal cursor tracking, and a `"Ln R, Col C • N lines"` status footer.

- **Record `TextArea`**: `lines: vec[str]`, `row`, `col`, `scroll`, `width` (min `16`), `height` (min `3`), `title`, `placeholder` (`"Type here..."`), `show_line_numbers` (`true`), `focused` (`true`).
- **Functions**: `new(width, height)`, `set_value(ta, content)`, `value([bor]ta): str`, `update(ta, ev)`, `view([bor]ta, [bor]th)`.
- **Keys**: Arrow keys (wrapping across line boundaries on `KEY_LEFT`/`KEY_RIGHT`), `Home`/`End`, `Enter` (splits line), `Backspace` (deletes char or merges with previous line), `EV_CHAR`.

```fol
var[mut] ta: libitea::textarea::TextArea = libitea::textarea::set_value(
    libitea::textarea::new(42, 4),
    "pro[] main(): int = {\n    return 0;\n};"
);
ta.title = "Snippet Editor";
std::io::echo_str(libitea::textarea::view([bor]ta, [bor]th));
```

---

## `libitea::markdown` — Markdown Renderer

Stateless ANSI Markdown renderer with OKLCH gradient headings, framed fenced code blocks, inline styling, and OSC 8 clickable hyperlinks.

- **API**: `pro[exp] render(src: str, width: int, th[bor]: theme::Theme): str` (minimum effective width `20`).
- **Supported syntax**:
  - Headings: `# H1` (OKLCH gradient + `━` underline), `## H2` (`▌` accent title), `### H3` (`▸` secondary).
  - Horizontal rules: `---` or `***` via `box::divider`.
  - Fenced code blocks: ```` ```lang ```` rendered inside a rounded `box::frame` titled with `lang`.
  - Blockquotes: `> text` word-wrapped with accent `┃ ` bar and italic muted text.
  - Unordered lists: `- item` or `* item` with accent `• ` bullet.
  - Inline spans: `` `code` `` (`theme::paint_inline_code`), `**bold**`, `*italic*`, `~~strike~~`, and `[label](url)` (underlined OSC 8 link via `theme::paint_link`).

```fol
var md: str = "# Markdown + OSC 8\nBuilt on **libcolr** with `inline code` and [fol-libs](https://github.com/fol-libs).\n> Pure ANSI widgets.";
std::io::echo_str(libitea::markdown::render(md, 64, [bor]th));
```

---

## `libitea::viewport` — Scrollable `Viewport`

Framed read-only scrollable content window with optional line numbers, scrollbar gutter, and percentage indicator in the footer.

- **Record `Viewport`**: `title`, `lines: vec[str]`, `y_offset`, `width`, `height`, `show_scrollbar`, `show_line_numbers`, `focused`.
- **Functions**:
  - `new(width, height)`
  - `set_content(vp, content)` (splits lines and resets/clamps scroll)
  - `max_offset([bor]vp): int`
  - `scroll_percent([bor]vp): int` (`0..100`)
  - `scroll_to(vp, offset)`
  - `update(vp, ev)` (`up`/`down`/`pgup`/`pgdn`/`home`/`end`)
  - `view([bor]vp, [bor]th)`

---

## `libitea::help` — KeyMap Help Bar

Compact single-line or expanded multi-category keybinding cheatsheet using styled keycaps (`badge::keycap`).

- **Records**:
  - `KeyBinding`: `keys`, `desc`, `category`, `enabled`.
  - `KeyMap`: `bindings: vec[KeyBinding]`, `show_all: bol`, `sep: str`.
- **Functions**:
  - `binding(keys, desc)` and `binding_cat(keys, desc, category)`
  - `new(bindings)`
  - `toggle_full(km)` (flips `show_all`)
  - `view_short([bor]km, [bor]th)` — single horizontal row separated by `sep`
  - `view_full([bor]km, [bor]th)` — expanded vertical/categorized layout
  - `view([bor]km, [bor]th)` — dispatches to `view_full` if `show_all` else `view_short`

---

## `libitea::paginator` — Page Indicator & Slicer

Tracks current page index and computes item slice bounds, rendering as dots, `"2 / 3"` Arabic numerals, or pill buttons.

- **Style constants**: `STYLE_DOTS` (`0`), `STYLE_ARABIC` (`1`), `STYLE_PILLS` (`2`).
- **Record `Paginator`**: `page` (0-indexed), `per_page`, `total_items`, `style`.
- **Functions**: `new(total_items, per_page)`, `total_pages([bor]p)`, `set_page(p, idx)`, `next(p)`, `prev(p)`, `slice_start([bor]p)`, `slice_end([bor]p)`, `update(p, ev)` (`left`/`right`/`pgup`/`pgdn`), `view([bor]p, [bor]th)`.

---

## `libitea::filepicker` — Directory Browser

Interactive directory browser with file-type icons (`▸ ` for directories, `◈ ` for `.fol` files, `▪ ` for others), dotfile toggle, and optional extension filtering.

- **Record `FilePicker`**: `cwd`, `entries: vec[str]`, `cursor`, `scroll`, `height` (`10`), `width` (`48`), `show_hidden` (`false`), `ext_filter` (`""`), `focused` (`true`), `picked` (`""`).
- **Constructors**:
  - `pro new(cwd: str): FilePicker` — reads live entries via `std::fs::dir_list(cwd)`.
  - `fun from_entries(cwd: str, entries: vec[str]): FilePicker` — pure constructor for deterministic tests or virtual trees (directory names end with `"/"`).
- **Queries & updates**:
  - `visible_entries([bor]fp): vec[str]` — filters dotfiles (unless `show_hidden`) and non-directory extensions (when `ext_filter` is non-empty).
  - `selected([bor]fp): str` — currently highlighted entry name.
  - `fun update_pure(fp, ev)` — pure reducer: `.` toggles `show_hidden`, `up`/`down` moves cursor, `Enter` on a file sets `picked = cwd + "/" + sel`.
  - `pro update(fp, ev)` — filesystem-aware wrapper: `Backspace` ascends to `cwd + "/.."`, `Enter` on a directory descends via `new(cwd + "/" + dir)`, otherwise delegates to `update_pure`.
  - `pro view([bor]fp, [bor]th)`.
