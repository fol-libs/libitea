# Workflow & Navigation

Six widgets for navigation trails, multi-step progress rails, collapsible sections, chronological event timelines, Kanban boards, and interactive monthly calendars.

---

## `libitea::breadcrumb` — Smart-Truncating `Breadcrumb`

Horizontal navigation path with automatic middle-segment ellipsis (`…`) when exceeding `max_width`, optional leaf pill styling (`pill_leaf`), and **OSC 8** hyperlinks per crumb.

- **Records**: `Crumb` (`label`, `url`), `Breadcrumb` (`items: vec[Crumb]`, `sep`, `max_width`, `pill_leaf`).
- **API**: `crumb(label)`, `crumb_link(label, url)`, `new([mov]labels)`, `from_crumbs([mov]items)`, `view([bor]bc, [bor]th)`.

```fol
var bc_items: vec[str] = { "fol-libs", "libitea", "src", "widgets", "kanban" };
var[mut] bc: libitea::breadcrumb::Breadcrumb = libitea::breadcrumb::new([mov]bc_items);
bc.pill_leaf = true;
bc.max_width = 40;
std::io::echo_str(libitea::breadcrumb::view([bor]bc, [bor]th));
```

---

## `libitea::stepper` — Horizontal / Vertical `Stepper`

Multi-step wizard rail tracking completed, active, pending, and errored steps with keyboard navigation (`left`/`right` or `up`/`down`).

- **State constants**: `STEP_PENDING` (`0`), `STEP_ACTIVE` (`1`), `STEP_DONE` (`2`), `STEP_ERR` (`3`).
- **Records**: `StepItem` (`title`, `desc`, `state`), `Stepper` (`steps: vec[StepItem]`, `current`, `vertical`).
- **API**: `step(title, desc, state)`, `new([mov]titles, current)`, `from_steps([mov]items, vertical)`, `set_current(s, idx)`, `update(s, ev)`, `view([bor]s, [bor]th)`.

---

## `libitea::accordion` — Collapsible `Accordion`

Vertical stack of expandable sections with disclosure chevrons, right-aligned `meta` tags, and vertical guide rails.

- **Records**: `Section` (`title`, `meta`, `body`, `expanded`), `Accordion` (`sections`, `cursor`, `width`, `allow_multiple`, `focused`).
- **API**: `section(title, meta, body, expanded)`, `new([mov]sections)`, `toggle_at(ac, idx)`, `update(ac, ev)` (`up`/`down` navigates, `Enter`/`Space` toggles), `view([bor]ac, [bor]th)`.

---

## `libitea::timeline` — Chronological `Timeline`

Vertical deployment or audit event log with timestamp rail, semantic status nodes, detail lines, and tags.

- **Status constants**: `STATUS_DONE` (`0`), `STATUS_ACTIVE` (`1`), `STATUS_PENDING` (`2`), `STATUS_ERR` (`3`).
- **Records**: `TimelineEvent` (`time`, `title`, `detail`, `tag`, `status`), `Timeline` (`title`, `events`, `width`).
- **API**: `item(time, title, detail, tag, status)`, `new(title, [mov]events)`, `view([bor]tl, [bor]th)`.

---

## `libitea::kanban` — Multi-Column `Kanban` Board

Side-by-side task board with priority-colored accent stripes and 2D keyboard navigation across columns and cards (`left`/`right` switches `col_cursor`, `up`/`down` switches `card_cursor`).

- **Priority constants**: `PRIO_LOW` (`0`), `PRIO_MED` (`1`), `PRIO_HIGH` (`2`).
- **Records**: `KanbanCard` (`id`, `title`, `meta`, `priority`), `KanbanColumn` (`title`, `cards`), `Kanban` (`columns`, `col_cursor`, `card_cursor`, `col_width`, `focused`).
- **API**: `card(id, title, meta, priority)`, `column(title, [mov]cards)`, `new([mov]columns)`, `update(kb, ev)`, `view([bor]kb, [bor]th)`.

---

## `libitea::calendar` — Interactive Monthly `Calendar`

Month grid with today highlight (`today_day`), selected cursor (`selected_day`), event indicator dots (`event_days`), and keyboard date navigation (`left`/`right` ±1 day, `up`/`down` ±7 days, crossing month/year boundaries accurately via `days_in_month`).

- **Record `Calendar`**: `year`, `month`, `selected_day`, `today_day`, `event_days: vec[int]`, `focused`.
- **API**: `days_in_month(y, m): int`, `new(year, month, selected_day, today_day)`, `with_events(cal, [mov]days)`, `update(cal, ev)`, `view([bor]cal, [bor]th)`.

```fol
var events: vec[int] = { 4, 12, 19, 29 };
var[mut] cal: libitea::calendar::Calendar = libitea::calendar::with_events(
    libitea::calendar::new(2026, 12, 15, 29),
    [mov]events
);
cal = libitea::calendar::update(cal, libitea::event::key(libitea::event::KEY_RIGHT));
// cal.selected_day == 16
```
