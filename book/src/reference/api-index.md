# Complete API Index

Complete exported symbol reference across `libitea` (`v0.7.0`): the top-level facade (`src/lib.fol`), **4 foundation modules**, and **90 widget modules** (**94 namespaces total**). Every symbol below corresponds directly to a `con[exp]`, `typ[exp]`, `fun[exp]`, or `pro[exp]` declaration in `src/*/lib.fol`.

## Top-Level Facade (`libitea`)

- `con[exp] VERSION: str = "0.7.0"`
- Re-exports all 94 modules under `libitea::<module>` via `use[exp]`.

---

## Foundations (4 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `event` | `EV_NONE`, `EV_KEY`, `EV_CHAR`, `EV_TICK`, `EV_PASTE`, `KEY_NONE`, `KEY_UP`, `KEY_DOWN`, `KEY_LEFT`, `KEY_RIGHT`, `KEY_ENTER`, `KEY_ESC`, `KEY_TAB`, `KEY_BACKTAB`, `KEY_SPACE`, `KEY_BACKSPACE`, `KEY_DELETE`, `KEY_HOME`, `KEY_END`, `KEY_PGUP`, `KEY_PGDN`, `KEY_CTRL_A`, `KEY_CTRL_C`, `KEY_CTRL_D`, `KEY_CTRL_E`, `KEY_CTRL_K`, `KEY_CTRL_U`, `KEY_CTRL_W` | `Event` | `none`, `key`, `char_ev`, `tick`, `paste`, `is_key`, `is_char`, `is_char_eq`, `is_tick`, `is_paste`, `is_up`, `is_down`, `is_left`, `is_right`, `is_enter`, `is_esc`, `is_space`, `is_tab`, `is_backtab`, `is_backspace`, `is_delete`, `is_home`, `is_end`, `is_pgup`, `is_pgdn` |
| `theme` | — | `Theme` | `build_theme`, `theme_dark`, `theme_light`, `theme_tokyo_night`, `theme_catppuccin`, `theme_nord`, `theme_from_seed`, `theme_ansi`, `theme_ansi_toned`, `theme_named`, `theme_with_policy`, `theme_glass`, `theme_with_ns`, `track_bg`, `selection_bg`, `distinct_palette`, `tone_color`; `pro`: `policy_smart`, `paint`, `paint_text`, `paint_muted`, `paint_bold`, `paint_title`, `paint_accent`, `paint_accent_solid`, `paint_secondary`, `paint_border`, `paint_selection`, `paint_panel`, `paint_ok`, `paint_warn`, `paint_err`, `paint_info`, `paint_fg`, `paint_fg_bold`, `paint_bg`, `paint_pill`, `paint_soft_pill`, `paint_inline_code`, `paint_on_bg`, `paint_on_selection`, `paint_link`, `paint_curly_err`, `paint_toned`, `paint_toned_pill`, `paint_glass_pill`, `paint_ghost` |
| `text` | `ALIGN_LEFT`, `ALIGN_CENTER`, `ALIGN_RIGHT` | — | `width`, `strip`, `repeat`, `pad_right`, `pad_left`, `center`, `align`, `split_lines`, `join_lines`, `max_line_width`, `truncate`, `fit`, `wrap`, `fuzzy_score`; `pro`: `gradient_text_styled`, `gradient_text`, `gradient_text_bold`, `tone_gradient_text`, `dual_tone_gradient`, `highlight_query` |
| `box` | `BORDER_NONE`, `BORDER_NORMAL`, `BORDER_ROUNDED`, `BORDER_THICK`, `BORDER_DOUBLE`, `BORDER_ASCII`, `BORDER_BLOCK`, `BORDER_DASHED` | `BorderChars`, `FrameOpts` | `border_chars`, `frame_opts`, `join_horizontal`, `join_vertical`; `pro`: `frame`, `divider` |

---

## Text, Inputs & Documents (7 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `input` | `VAL_NONE`, `VAL_OK`, `VAL_WARN`, `VAL_ERR` | `TextInput` | `new`, `set_value`, `set_validation`, `with_suggestion`, `with_password`, `update`; `pro`: `view` |
| `textarea` | — | `TextArea` | `new`, `set_value`, `value`, `update`; `pro`: `view` |
| `markdown` | — | — | `pro`: `render` |
| `viewport` | — | `Viewport` | `new`, `set_content`, `max_offset`, `scroll_percent`, `scroll_to`, `update`; `pro`: `view` |
| `help` | — | `KeyBinding`, `KeyMap` | `binding`, `binding_cat`, `new`, `toggle_full`; `pro`: `view_short`, `view_full`, `view` |
| `paginator` | `STYLE_DOTS`, `STYLE_ARABIC`, `STYLE_PILLS` | `Paginator` | `new`, `total_pages`, `set_page`, `next`, `prev`, `slice_start`, `slice_end`, `update`; `pro`: `view` |
| `filepicker` | — | `FilePicker` | `from_entries`, `visible_entries`, `selected`, `update_pure`; `pro`: `new`, `update`, `view` |

---

## Lists, Tables & Trees (4 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `list` | — | `ListItem`, `List` | `item`, `item_badged`, `new`, `set_filter`, `filtered_indices`, `selected`, `update`; `pro`: `view` |
| `table` | — | `Column`, `Table` | `col`, `new`, `selected_row`, `sort_by`, `update`; `pro`: `view` |
| `tree` | — | `TreeNode`, `Tree` | `branch`, `leaf`, `new`, `visible_indices`, `selected`, `update`; `pro`: `view` |
| `palette` | — | `CommandItem`, `Palette` | `command`, `new`, `matched_indices`, `selected`, `update`; `pro`: `view` |

---

## Form Controls & Pickers (16 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `button` | `VARIANT_PRIMARY`, `VARIANT_SECONDARY`, `VARIANT_OUTLINE`, `VARIANT_GHOST`, `VARIANT_DANGER`, `VARIANT_SUCCESS` | `Button` | `new`, `with_variant`, `with_icon`, `set_focused`, `update`; `pro`: `view` |
| `checkbox` | — | `Checkbox`, `CheckboxGroup` | `new`, `toggle`, `update`, `group_new`, `group_selected`, `group_update`; `pro`: `view`, `group_view` |
| `radio` | — | `RadioOption`, `RadioGroup` | `option`, `new`, `value`, `update`; `pro`: `view` |
| `toggle` | — | `Toggle` | `new`, `flip`, `update`; `pro`: `view` |
| `dropdown` | — | `Select` | `new`, `value`, `update`; `pro`: `view` |
| `slider` | — | `Slider` | `new`, `set_value`, `ratio`, `update`; `pro`: `view` |
| `rangeslider` | — | `RangeSlider` | `new`, `update`; `pro`: `view` |
| `tabs` | `STYLE_UNDERLINE`, `STYLE_PILLS`, `STYLE_BOXED` | `TabItem`, `Tabs` | `tab`, `tab_badged`, `new`, `set_active`, `update`; `pro`: `view` |
| `otpinput` | — | `OtpInput` | `new`, `set_value`, `update`; `pro`: `view` |
| `rating` | `STYLE_STARS`, `STYLE_DOTS`, `STYLE_DIAMONDS` | `Rating` | `new`, `update`; `pro`: `view` |
| `taginput` | — | `TagInput` | `new`, `update`; `pro`: `view` |
| `spinbox` | — | `SpinBox` | `new`, `with_unit`, `update`; `pro`: `view` |
| `menu` | `ITEM_ACTION`, `ITEM_DIVIDER`, `ITEM_SUBMENU`, `ITEM_DANGER` | `MenuItem`, `ContextMenu` | `action`, `toggle_item`, `submenu`, `danger`, `divider`, `new`, `update`; `pro`: `view` |
| `wizard` | — | `WizardField`, `Wizard` | `field`, `new`; `pro`: `view` |
| `colorwheel` | — | `ColorWheel` | `new`, `update`, `selected_color`; `pro`: `view` |
| `cronview` | — | `CronField`, `CronView` | `field`, `new`; `pro`: `view` |

---

## Progress, Spinners & Timers (9 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `spinner` | `PRESET_COUNT`, `DOTS`, `LINE`, `ARC`, `PULSE`, `BOUNCE`, `MOON`, `BARS`, `POINTS`, `METER`, `HAMBURGER`, `ELLIPSIS`, `MINI_DOT`, `PIPE`, `SIMPLE_DOTS`, `DOTS_SCROLLING`, `FLIP`, `TOGGLE`, `LAYER`, `DQPB`, `BOUNCING_BAR`, `BOUNCING_BALL`, `AESTHETIC`, `BINARY`, `GROW_VERTICAL`, `GROW_HORIZONTAL`, `POINT_ECHO`, `DOTS2`, `DOTS3`, `DOTS8`, `DOTS_CIRCLE`, `SAND`, `BOX_BOUNCE`, `BOX_BOUNCE2`, `TRIANGLE`, `SQUARE_CORNERS`, `CIRCLE_QUARTERS`, `CIRCLE_HALVES`, `ARROW`, `STAR`, `STAR2`, `NOISE`, `BALLOON`, `PONG`, `SHARK`, `DNA`, `WAVE`, `ORBIT`, `HEX_SCAN`, `STATE_RUNNING`, `STATE_OK`, `STATE_ERR`, `STATE_WARN` | `Spinner` | `new`, `with_label`, `with_prefix`, `with_suffix`, `with_rainbow`, `with_tone_ansi`, `succeed`, `fail`, `warn_stop`, `tick`, `update`, `preset_name`, `interval_ms`, `frames_for`, `glyph`; `pro`: `view` |
| `progress` | `STYLE_SMOOTH`, `STYLE_BLOCKS`, `STYLE_CLASSIC`, `STYLE_ARROWS`, `STYLE_DOTS`, `STYLE_ASCII`, `BAR_THEME_NONE`, `BAR_THEME_FIRE`, `BAR_THEME_OCEAN`, `BAR_THEME_FOREST`, `BAR_THEME_SUNSET`, `BAR_THEME_NEON` | `Progress` | `new`, `with_tone_ansi`, `with_style`, `with_bar_theme`, `with_postfix`, `with_transfer`, `set_percent`, `with_label`, `with_heat`, `with_indeterminate`, `with_bounce`, `tick`, `update`, `format_bytes`, `format_speed`, `format_duration`; `pro`: `view` |
| `loader` | `PULSE_WAVE`, `KNIGHT_RIDER`, `BRAILLE_WAVE`, `DNA_HELIX`, `ORBIT_RINGS`, `MATRIX_RAIN` | `Loader` | `new`, `with_label`, `with_tone_ansi`, `tick`, `update`; `pro`: `view` |
| `tasklist` | `TASK_PENDING`, `TASK_RUNNING`, `TASK_DONE`, `TASK_FAILED`, `TASK_SKIPPED` | `TaskItem`, `TaskList` | `task`, `subtask`, `running_bar`, `new`, `tick`, `update`; `pro`: `view` |
| `multiprogress` | — | `JobBar`, `MultiProgress` | `job`, `job_themed`, `new`, `tick`, `update`; `pro`: `view` |
| `stepflow` | `STEP_PENDING`, `STEP_ACTIVE`, `STEP_DONE`, `STEP_FAILED` | `FlowStep`, `StepFlow` | `step`, `new`, `tick`, `update`; `pro`: `view` |
| `banner` | `STYLE_SINGLE`, `STYLE_DOUBLE`, `STYLE_ROUNDED`, `STYLE_HEAVY`, `STYLE_DASHED`, `STYLE_ASCII` | — | `pro`: `separator`, `title`, `header`, `banner` |
| `timer` | — | `Timer` | `new`, `with_label`, `start`, `stop`, `toggle`, `reset`, `done`, `tick`, `update`, `format_ms`; `pro`: `view` |
| `stopwatch` | — | `Stopwatch` | `new`, `with_label`, `start`, `stop`, `toggle`, `reset`, `lap`, `tick`, `update`; `pro`: `view` |

---

## Chrome, Feedback & Displays (11 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `badge` | `TONE_NEUTRAL`, `TONE_ACCENT`, `TONE_SECONDARY`, `TONE_OK`, `TONE_WARN`, `TONE_ERR`, `TONE_INFO`, `STYLE_SOLID`, `STYLE_SOFT`, `STYLE_OUTLINE` | — | `pro`: `custom`, `view`, `solid`, `soft`, `outline`, `status_dot`, `keycap` |
| `card` | — | `Card` | `new`, `with_subtitle`, `with_footer`, `with_width`, `with_badge`; `pro`: `view` |
| `alert` | `LEVEL_INFO`, `LEVEL_OK`, `LEVEL_WARN`, `LEVEL_ERR` | `Alert` | `new`; `pro`: `view` |
| `toast` | — *(uses `alert::LEVEL_*`)* | `Toast` | `new`, `is_visible`, `tick`, `dismiss`, `update`; `pro`: `view` |
| `modal` | `STATE_PENDING`, `STATE_CONFIRMED`, `STATE_CANCELLED` | `Modal` | `confirm`, `with_danger`, `with_labels`, `update`; `pro`: `view` |
| `bigtext` | — | `BigText` | `new`; `pro`: `view` |
| `digits` | — | `Digits` | `new`, `with_tone_ansi`, `with_subtitle`; `pro`: `view` |
| `statusbar` | — | `BarItem`, `StatusBar` | `item`, `new`; `pro`: `view` |
| `skeleton` | — | `Skeleton` | `new`, `with_avatar`, `tick`, `update`; `pro`: `view` |
| `kv` | — | `KvRow`, `KvCard` | `row`, `row_toned`, `row_link`, `new`; `pro`: `view` |
| `toneramp` | — | `ToneRamp` | `new`, `default_studio`; `pro`: `view` |

---

## Charts, Telemetry & Audio (21 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `gauge` | — | `Gauge` | `new`, `with_unit`, `with_segmented`, `ratio`; `pro`: `view` |
| `sparkline` | — | `Sparkline` | `new`, `push`; `pro`: `view` |
| `barchart` | — | `Bar`, `BarChart` | `bar`, `bar_colored`, `new`; `pro`: `view` |
| `lineplot` | — | `Series`, `LinePlot` | `series`, `series_colored`, `new`; `pro`: `view` |
| `heatmap` | — | `Heatmap` | `new`, `with_row_labels`, `with_col_header`; `pro`: `view` |
| `meter` | — | `Slice`, `Meter` | `slice`, `slice_colored`, `new`; `pro`: `view` |
| `donut` | — | `Wedge`, `Donut` | `wedge`, `wedge_colored`, `new`; `pro`: `view` |
| `kpi` | `TREND_FLAT`, `TREND_UP`, `TREND_DOWN` | `Kpi` | `new`, `with_spark`, `with_caption`, `with_good_up`; `pro`: `view` |
| `flamegraph` | — | `Span`, `FlameGraph` | `span`, `span_focused`, `new`; `pro`: `view` |
| `gantt` | `STATE_QUEUED`, `STATE_ACTIVE`, `STATE_DONE`, `STATE_RISK` | `GanttTask`, `Gantt` | `task`, `milestone`, `new`; `pro`: `view` |
| `funnel` | — | `Stage`, `Funnel` | `stage`, `new`; `pro`: `view` |
| `radar` | — | `RadarSeries`, `Radar` | `series`, `new`; `pro`: `view` |
| `scatter` | — | `Point`, `ScatterSeries`, `Scatter` | `pt`, `series`, `new`; `pro`: `view` |
| `candlestick` | — | `Candle`, `Candlestick` | `candle`, `new`; `pro`: `view` |
| `histogram` | — | `HistBucket`, `Histogram` | `bucket`, `new`; `pro`: `view` |
| `boxplot` | — | `BoxSeries`, `BoxPlot` | `series`, `with_outliers`, `new`; `pro`: `view` |
| `treemap` | — | `TreeTile`, `Treemap` | `tile`, `new`; `pro`: `view` |
| `bullet` | — | `BulletItem`, `BulletGraph`, `WaffleSlice`, `Waffle` | `item`, `new`, `waffle_slice`, `new_waffle`; `pro`: `view`, `view_waffle` |
| `waterfall` | — | `TraceSpan`, `Waterfall` | `span`, `new`; `pro`: `view` |
| `spectrum` | — | `Spectrum`, `VuMeter`, `Oscilloscope` | `new_spectrum`, `new_vu`, `new_scope`; `pro`: `view_spectrum`, `view_vu`, `view_scope` |
| `monitor` | — | `ProcRow`, `Monitor` | `proc_row`, `new`; `pro`: `view` |

---

## Workflow & Navigation (6 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `breadcrumb` | — | `Crumb`, `Breadcrumb` | `crumb`, `crumb_link`, `new`, `from_crumbs`; `pro`: `view` |
| `stepper` | `STEP_PENDING`, `STEP_ACTIVE`, `STEP_DONE`, `STEP_ERR` | `StepItem`, `Stepper` | `step`, `new`, `from_steps`, `set_current`, `update`; `pro`: `view` |
| `accordion` | — | `Section`, `Accordion` | `section`, `new`, `toggle_at`, `update`; `pro`: `view` |
| `timeline` | `STATUS_DONE`, `STATUS_ACTIVE`, `STATUS_PENDING`, `STATUS_ERR` | `TimelineEvent`, `Timeline` | `item`, `new`; `pro`: `view` |
| `kanban` | `PRIO_LOW`, `PRIO_MED`, `PRIO_HIGH` | `KanbanCard`, `KanbanColumn`, `Kanban` | `card`, `column`, `new`, `update`; `pro`: `view` |
| `calendar` | — | `Calendar` | `days_in_month`, `new`, `with_events`, `update`; `pro`: `view` |

---

## AI Agents, DevTools & Utilities (16 Modules)

| Module | Constants | Types | Functions (`fun`) & Procedures (`pro`) |
| --- | --- | --- | --- |
| `chat` | `ROLE_USER`, `ROLE_ASSISTANT`, `ROLE_TOOL`, `ROLE_THINK` | `Message`, `ChatThread` | `user`, `assistant`, `tool_call`, `thinking`, `new`; `pro`: `view` |
| `tokenbar` | — | `TokenBucket`, `TokenBar` | `bucket`, `new`; `pro`: `view` |
| `approval` | `RISK_LOW`, `RISK_MED`, `RISK_HIGH` | `ApprovalCard` | `new`, `update`; `pro`: `view` |
| `agenttree` | `AGENT_RUNNING`, `AGENT_DONE`, `AGENT_BLOCKED`, `AGENT_IDLE` | `AgentNode`, `AgentTree` | `node`, `new`; `pro`: `view` |
| `whichkey` | — | `KeyChord`, `WhichKey` | `chord`, `group`, `new`; `pro`: `kbd`, `view` |
| `diff` | `KIND_CTX`, `KIND_ADD`, `KIND_DEL`, `KIND_HUNK` | `DiffLine`, `DiffView` | `ctx`, `add`, `del`, `hunk`, `new`; `pro`: `view` |
| `codeview` | — | `CodeView` | `new`, `with_diagnostic`; `pro`: `view` |
| `logview` | `LVL_DEBUG`, `LVL_INFO`, `LVL_WARN`, `LVL_ERR` | `LogEntry`, `LogView` | `entry`, `new`; `pro`: `view` |
| `diagnostic` | `SEV_ERR`, `SEV_WARN`, `SEV_NOTE` | `SourceSpan`, `Diagnostic` | `span`, `new`; `pro`: `view` |
| `flowchart` | — | `FlowNode`, `Flowchart`, `SeqMsg`, `Sequence` | `node`, `new_flow`, `msg`, `new_seq`; `pro`: `view_flow`, `view_seq` |
| `reqbar` | — | `ReqBar`, `JwtView`, `FlowRow`, `FlowMirror` | `new_req`, `new_jwt`, `flow_row`, `new_flow`; `pro`: `view_req`, `view_jwt`, `view_flow_mirror` |
| `hexdump` | — | `HexDump` | `from_str`, `new`; `pro`: `view` |
| `jsonview` | `TYPE_OBJ`, `TYPE_ARR`, `TYPE_STR`, `TYPE_NUM`, `TYPE_BOOL`, `TYPE_NULL` | `JsonNode`, `JsonView` | `obj`, `arr`, `leaf`, `new`, `update`; `pro`: `view` |
| `gitgraph` | — | `CommitRow`, `GitGraph`, `FileStat`, `DiffStat` | `commit`, `new_graph`, `file_stat`, `new_diffstat`; `pro`: `view_graph`, `view_diffstat` |
| `qrcode` | — | `QrCode`, `Barcode`, `SpecRow`, `SysFetch` | `new_qr`, `new_barcode`, `spec`, `new_fetch`; `pro`: `view_qr`, `view_barcode`, `view_fetch` |
| `worldclock` | — | `TimeZoneRow`, `WorldClock`, `AnalogClock`, `ForecastDay`, `WeatherCard` | `zone`, `new_world`, `new_analog`, `forecast`, `new_weather`; `pro`: `view_world`, `view_analog`, `view_weather` |
