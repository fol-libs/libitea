# Lists, Tables & Trees

Structured collection widgets with fuzzy filtering, sorting, zebra tinting, collapsible hierarchies, and keyboard cursor navigation.

---

## `libitea::list` — Filterable Paginated `List`

Framed item list with optional descriptions, secondary badges, fuzzy search highlighting (`text::fuzzy_score` + `text::highlight_query`), and automatic `paginator` controls when items exceed `per_page`.

### Types & Constructors

- `ListItem`: `title`, `desc`, `badge`. Construct with `item(title, desc)` or `item_badged(title, desc, badge)`.
- `List`: `title`, `items: vec[ListItem]`, `filter`, `cursor`, `per_page` (`6`), `width` (`48`), `focused` (`true`), `show_desc` (`true`). Construct with `new(title, [mov]items)`.

### Operations

- `set_filter(l, query)` — sets `filter` and resets `cursor = 0`.
- `filtered_indices([bor]l): vec[int]` — indices whose `title` or `desc` match `filter`.
- `selected([bor]l): opt[ListItem]` — returns the currently highlighted item (or `nil`).
- `update(l, ev)` — supports `up`, `down`, `pgup`, `pgdn`, `home`, `end`.
- `view([bor]l, [bor]th)` — highlights the selected row with a `▎` accent rail and `theme::paint_on_selection`, underlines fuzzy match characters, and shows an item count footer.

```fol
var items: vec[libitea::list::ListItem] = {
    libitea::list::item_badged("libcolr", "Color science & OSC 44xxx", "v0.1.0"),
    libitea::list::item_badged("libitea", "Pure-FOL ANSI widgets", "v0.7.0"),
};
var[mut] lst: libitea::list::List = libitea::list::new("Packages", [mov]items);
lst = libitea::list::update(lst, libitea::event::key(libitea::event::KEY_DOWN));
lst = libitea::list::set_filter(lst, "itea");
```

---

## `libitea::table` — Sortable Data `Table`

Columnar data table with per-column alignment (`text::ALIGN_*`), subtle OKLab zebra row striping, lexicographical column sorting with `▲`/`▼` header indicators, scrolling, and active-row highlighting.

### Types & Constructors

- `Column`: `title`, `width` (min `3`), `align`. Construct with `col(title, width, align)`.
- `Table`: `title`, `columns: vec[Column]`, `rows: vec[vec[str]]`, `cursor`, `scroll`, `height` (`8`), `focused` (`true`), `zebra` (`true`), `border` (`box::BORDER_ROUNDED`), `sort_col` (`-1`), `sort_asc` (`true`). Construct with `new([mov]columns, [mov]rows)`.

### Operations

- `selected_row([bor]t): opt[vec[str]]`
- `sort_by(t, col_idx, asc): Table` — stably sorts `rows` by column `col_idx` ascending or descending and updates `sort_col` / `sort_asc`.
- `update(t, ev)` — `up`, `down`, `pgup`, `pgdn`, `home`, `end` with automatic viewport scroll tracking.
- `view([bor]t, [bor]th)` — frames columns with `"Row X/N"` footer.

```fol
var cols: vec[libitea::table::Column] = {
    libitea::table::col("Library", 12, libitea::text::ALIGN_LEFT),
    libitea::table::col("Version", 8, libitea::text::ALIGN_CENTER),
};
var rows: vec[vec[str]] = { { "libitea", "0.7.0" }, { "libcolr", "0.1.0" } };
var tbl: libitea::table::Table = libitea::table::sort_by(
    libitea::table::new([mov]cols, [mov]rows),
    0,
    true
);
```

---

## `libitea::tree` — Hierarchical `Tree`

Collapsible tree view using flat depth-annotated nodes rendered with Unicode box connectors (`├─ `, `└─ `, `│ `) and disclosure glyphs (`▾` / `▸` for branches, `•` for leaves).

### Types & Constructors

- `TreeNode`: `label`, `depth`, `has_children`, `expanded`, `badge`.
  - `branch(label, depth, expanded): TreeNode`
  - `leaf(label, depth, badge): TreeNode`
- `Tree`: `title`, `nodes: vec[TreeNode]`, `cursor`, `width` (`44`), `focused` (`true`). Construct with `new(title, [mov]nodes)`.

### Operations

- `visible_indices([bor]tr): vec[int]` — skips descendants of collapsed branches.
- `selected([bor]tr): opt[TreeNode]` — returns currently focused visible node.
- `update(tr, ev)`:
  - `up` / `down` — move cursor across visible nodes.
  - `Enter` / `Space` — toggle `expanded` on a branch.
  - `Right` / `Left` — explicitly expand or collapse a branch.
- `view([bor]tr, [bor]th)` — renders framed tree with `"N nodes"` footer.

---

## `libitea::palette` — Fuzzy Command `Palette`

Spotlight/VSCode-style command palette with live fuzzy ranking, category tags, right-aligned shortcut hints, and match highlighting.

### Types & Constructors

- `CommandItem`: `id`, `title`, `category`, `shortcut`. Construct with `command(id, title, category, shortcut)`.
- `Palette`: `title`, `query`, `commands: vec[CommandItem]`, `cursor`, `max_visible` (`7`), `width` (`58`), `chosen_id` (`""`), `closed` (`false`). Construct with `new(title, [mov]commands)`.

### Operations

- `matched_indices([bor]p): vec[int]` — scores every command against `title` and `category` with `text::fuzzy_score` and sorts descending by match score.
- `selected([bor]p): opt[CommandItem]` — currently highlighted match.
- `update(p, ev)`:
  - Resets `chosen_id = ""` on every event.
  - `KEY_ESC` sets `closed = true` (`view` returns `""` when closed).
  - `KEY_UP` / `KEY_DOWN` moves selection; `KEY_ENTER` commits `chosen_id = cmd.id`.
  - `EV_CHAR` appends to `query` and resets `cursor = 0`; `KEY_BACKSPACE` trims `query`.
- `view([bor]p, [bor]th)` — renders `⌘` search prompt, divider, highlighted matches, and `"N commands"` footer inside a gradient-titled frame.
