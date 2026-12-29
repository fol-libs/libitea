# AI Agents, DevTools & Utilities

Sixteen specialized modules built for AI agent interfaces, developer inspection workflows, network/protocol debugging, optical codes, and world/system dashboards.

---

## AI Agent & Shortcut UX

### `libitea::chat` — AI `ChatThread`

Conversation transcript supporting four distinct turn roles:
- **Roles**: `ROLE_USER` (`0`), `ROLE_ASSISTANT` (`1`), `ROLE_TOOL` (`2`), `ROLE_THINK` (`3`).
- **Records**: `Message` (`role`, `author`, `meta`, `body`, `ok`), `ChatThread` (`messages`, `width`, `streaming`).
- **API**: `user(author, time, body)`, `assistant(model, time, body)`, `tool_call(tool_name, duration, summary, ok)`, `thinking(duration, thought)`, `new([mov]messages, width)`, `view([bor]ct, [bor]th)`.

### `libitea::tokenbar` — Context Window `TokenBar`

Segmented token-budget bar showing per-category usage (`TokenBucket`), auto-compact threshold marker (`compact_pct`), prompt cache hit ratio (`cache_hit_pct`), and session cost (`cost_str`).
- **Records**: `TokenBucket` (`label`, `tokens`, `tone_ansi`), `TokenBar` (`model`, `buckets`, `limit_tokens`, `compact_pct`, `cache_hit_pct`, `cost_str`, `width`).
- **API**: `bucket(label, tokens, tone_ansi)`, `new(model, [mov]buckets, limit_tokens)`, `view([bor]tb, [bor]th)`.

### `libitea::approval` — Tool Permission `ApprovalCard`

Interactive agent tool-approval card displaying severity risk badge (`RISK_LOW` `0`, `RISK_MED` `1`, `RISK_HIGH` `2`), parsed context `tokens`, raw `command` preview, and keyboard-selectable `choices`.
- **Record `ApprovalCard`**: `tool_name`, `risk`, `tokens`, `command`, `choices`, `cursor`, `width`.
- **API**: `new(tool_name, risk, [mov]tokens, command, [mov]choices)`, `update(ac, ev)` (`up`/`down` moves `cursor`), `view([bor]ac, [bor]th)`.

### `libitea::agenttree` — Multi-Agent `AgentTree`

Orchestration tree showing parent-to-child delegation (`depth`), model badges, context usage %, active step summary, elapsed timers, status indicators (`AGENT_RUNNING` `0`, `AGENT_DONE` `1`, `AGENT_BLOCKED` `2`, `AGENT_IDLE` `3`), active count, and `total_cost`.
- **Records**: `AgentNode` (`name`, `model`, `depth`, `ctx_pct`, `activity`, `elapsed`, `status`), `AgentTree` (`title`, `nodes`, `total_cost`, `frame`, `width`).
- **API**: `node(name, model, depth, ctx_pct, activity, elapsed, status)`, `new(title, [mov]nodes, total_cost)`, `view([bor]agt, [bor]th)`.

### `libitea::whichkey` — `WhichKey` Cheatsheet & `kbd`

Floating multi-column key-chord overlay with `+group` drill-down indicators and a standalone tactile `kbd` keycap helper.
- **Records**: `KeyChord` (`key`, `label`, `is_group`), `WhichKey` (`prefix_path`, `chords`, `columns`, `width`).
- **API**: `chord(key, label)`, `group(key, label)`, `new(prefix_path, [mov]chords)`, `kbd(key, [bor]th)`, `view([bor]wk, [bor]th)`.

---

## Code, Diff, Diagnostics & Logs

### `libitea::diff` — Unified & Split `DiffView`

Code diff viewer with OKLab-tinted add/delete backgrounds, dual line-number gutters, `+N -M` header stats, and a toggleable `side_by_side` split mode.
- **Line kinds**: `KIND_CTX` (`0`), `KIND_ADD` (`1`), `KIND_DEL` (`2`), `KIND_HUNK` (`3`).
- **Records**: `DiffLine` (`kind`, `old_ln`, `new_ln`, `text`), `DiffView` (`title`, `lines`, `side_by_side`, `width`).
- **API**: `ctx(old_ln, new_ln, s)`, `add(new_ln, s)`, `del(old_ln, s)`, `hunk(header)`, `new(title, [mov]lines)`, `view([bor]dv, [bor]th)`.

### `libitea::codeview` — Syntax-Highlighted `CodeView`

Source viewer with line numbers, active line highlighting (`active_line`), language badge (`lang`), and inline curly-underlined diagnostics (`with_diagnostic`).
- **Record `CodeView`**: `title`, `lang`, `code`, `start_line`, `active_line`, `diag_line`, `diag_msg`, `width`.
- **API**: `new(title, lang, code)`, `with_diagnostic(cv, line_no, msg)`, `view([bor]cv, [bor]th)`.

### `libitea::logview` — Structured `LogView`

Log stream viewer with timestamps, semantic severity badges (`LVL_DEBUG` `0`, `LVL_INFO` `1`, `LVL_WARN` `2`, `LVL_ERR` `3`), hashed per-source colors, key=value `fields`, level filtering (`min_level`), and text filtering (`query`).
- **Records**: `LogEntry` (`time`, `level`, `source`, `message`, `fields`), `LogView` (`title`, `entries`, `min_level`, `query`, `max_lines`, `width`).
- **API**: `entry(time, level, source, message, fields)`, `new(title, [mov]entries)`, `view([bor]lv, [bor]th)`.

### `libitea::diagnostic` — Compiler `Diagnostic`

`miette` / `ariadne`-style error renderer with error code, file location header, multi-span source snippets with primary (`^^^^`) and secondary caret annotations, and a help hint footer.
- **Severity constants**: `SEV_ERR` (`0`), `SEV_WARN` (`1`), `SEV_NOTE` (`2`).
- **Records**: `SourceSpan` (`line_no`, `source`, `col_start`, `col_len`, `label`, `primary`), `Diagnostic` (`severity`, `code`, `message`, `file_loc`, `spans`, `help_msg`).
- **API**: `span(line_no, source, col_start, col_len, label, primary)`, `new(severity, code, message, file_loc, [mov]spans, help_msg)`, `view([bor]d, [bor]th)`.

---

## Binary, JSON, Git, Network & Diagrams

### `libitea::hexdump` — Semantic `HexDump`

`hexyl`-style binary inspector displaying hex offsets, 16-byte rows colored by byte class (NUL, ASCII printable, whitespace, high bytes), synced ASCII column, and highlighted `cursor` byte.
- **Record `HexDump`**: `title`, `bytes: vec[int]`, `base_offset`, `cursor`, `max_rows`.
- **API**: `from_str(title, data)`, `new(title, [mov]bytes)`, `view([bor]hd, [bor]th)`.

### `libitea::jsonview` — Collapsible `JsonView`

`jless` / `fx`-style interactive typed object/array tree inspector.
- **Type constants**: `TYPE_OBJ` (`0`), `TYPE_ARR` (`1`), `TYPE_STR` (`2`), `TYPE_NUM` (`3`), `TYPE_BOOL` (`4`), `TYPE_NULL` (`5`).
- **Records**: `JsonNode` (`key`, `kind`, `value`, `summary`, `depth`, `expanded`), `JsonView` (`title`, `nodes`, `cursor`, `width`, `focused`).
- **API**: `obj(key, summary, depth, expanded)`, `arr(key, summary, depth, expanded)`, `leaf(key, kind, value, depth)`, `new(title, [mov]nodes)`, `update(jv, ev)` (`up`/`down` navigates, `Enter`/`Space` toggles containers), `view([bor]jv, [bor]th)`.

### `libitea::gitgraph` — `GitGraph` & `DiffStat`

Two git visualization widgets in one module:
- **`GitGraph`**: Curved Unicode branch lanes (`graph`, `lane`), short hashes, ref pills (`ref_tag`), commit subjects, and relative timestamps (`meta`).
  - `commit(graph, lane, hash, ref_tag, subject, meta)`, `new_graph(title, [mov]commits)`, `view_graph([bor]gg, [bor]th)`.
- **`DiffStat`**: Per-file `+added -removed` proportional green/red summary bars.
  - `file_stat(path, added, removed)`, `new_diffstat(title, [mov]files)`, `view_diffstat([bor]ds, [bor]th)`.

### `libitea::flowchart` — `Flowchart` & UML `Sequence`

Two technical diagram widgets:
- **`Flowchart`**: Box-and-arrow DAG pipeline with optional `decision` diamonds and `edge_label` arrows (`▶`).
  - `node(label, edge_label, tone_ansi, decision)`, `new_flow(title, [mov]nodes)`, `view_flow([bor]fc, [bor]th)`.
- **`Sequence`**: Participant lifeline UML sequence diagram supporting solid/dashed arrows and error styling.
  - `msg(from_idx, to_idx, label, dashed, is_err)`, `new_seq(title, [mov]actors, [mov]messages)`, `view_seq([bor]sq, [bor]th)`.

### `libitea::reqbar` — `ReqBar`, `JwtView` & `FlowMirror`

Three network/API inspection widgets:
- **`ReqBar`** (`posting`/`ATAC`-style): Colored HTTP method pill, template-highlighted URL, status code/text badge, elapsed ms, and response size.
  - `new_req(method, url, status_code, status_text, elapsed_ms, size_str)`, `view_req([bor]rb, [bor]th)`.
- **`JwtView`** (`jwt-ui`-style): Algorithm + `VERIFIED` / unverified badge, expiration timer, three color-segmented raw token parts (`raw_hdr`, `raw_pay`, `raw_sig`), and decoded `claims`.
  - `new_jwt(alg, verified, expires_in, raw_hdr, raw_pay, raw_sig, [mov]claims)`, `view_jwt([bor]jv, [bor]th)`.
- **`FlowMirror`** (`bandwhich`-style): Bidirectional mirrored TX/RX throughput bars per socket/process.
  - `flow_row(label, tx_val, rx_val, tx_str, rx_str)`, `new_flow(title, left_title, right_title, [mov]rows)`, `view_flow_mirror([bor]fm, [bor]th)`.

---

## Optics, Identity & World Clocks

### `libitea::qrcode` — `QrCode`, `Barcode` & `SysFetch`

Three optical and identity widgets:
- **`QrCode`**: 2× vertical density half-block (`▀▄█ `) QR matrix with payload footer (`new_qr(title, payload)`, `view_qr([bor]qr, [bor]th)`).
- **`Barcode`**: 1D linear barcode with human-readable code digits (`new_barcode(label, code)`, `view_barcode([bor]bc, [bor]th)`).
- **`SysFetch`**: `fastfetch`-style system identity card placing a multi-line `emblem` next to key/value `SpecRow` entries (`spec(key, val)`, `new_fetch(header, [mov]emblem, [mov]specs)`, `view_fetch([bor]sf, [bor]th)`).

### `libitea::worldclock` — `WorldClock`, `AnalogClock` & `WeatherCard`

Three time and environment widgets:
- **`WorldClock`**: Multi-timezone 24-hour OKLCH solar day/night strip computing local time from `utc_hour`, `utc_min`, and per-city `offset_h` (`zone(city, offset_h, utc_label)`, `new_world(title, utc_hour, utc_min, [mov]zones)`, `view_world([bor]wc, [bor]th)`).
- **`AnalogClock`**: Aspect-corrected Braille radial analog clock with hour/minute/second hands and digital footer (`new_analog(title, hour, minute, second)`, `view_analog([bor]ac, [bor]th)`).
- **`WeatherCard`**: Current temperature, feels-like, wind, humidity, and multi-day `ForecastDay` strip (`forecast(day, icon, hi_c, lo_c)`, `new_weather(location, condition, temp_c, feels_c, wind_s, humidity_pct, [mov]days)`, `view_weather([bor]w, [bor]th)`).
