# Quickstart

Every `libitea` program follows the same three-step loop:

1. **Create a `Theme`** (built-in preset, seed-derived OKLCH theme, OSC 44105 toned theme, or `NO_COLOR` plain policy).
2. **Construct and update widget state** using pure functions and `event::Event` values.
3. **Render to ANSI strings** with `view([bor]widget, [bor]th)` and compose layouts with `box`.

## Minimal Render Example

```fol
use std: pkg = {"std"};
use libcolr: pkg = {"libcolr"};
use libitea: pkg = {"libitea"};

pro[] main(): int = {
    // 1. Pick a theme (or use policy_smart() for runtime terminal detection)
    var[mut] th: libitea::theme::Theme = libitea::theme::theme_dark();
    th.policy = libitea::theme::policy_smart();

    // 2. Render a gradient headline and status badges
    var header: str = libitea::text::gradient_text_bold(
        "libitea v" + libitea::VERSION,
        [bor]th.grad_accent,
        [bor]th.policy
    );
    var status: str = libitea::badge::solid("OKLCH", libitea::badge::TONE_ACCENT, [bor]th)
        + " " + libitea::badge::status_dot("Ready", libitea::badge::TONE_OK, [bor]th);

    // 3. Configure stateful widgets
    var[mut] sp: libitea::spinner::Spinner = libitea::spinner::with_label(
        libitea::spinner::new(libitea::spinner::DOTS),
        "Building workspace..."
    );
    sp = libitea::spinner::update(sp, libitea::event::tick(80));

    var prog: libitea::progress::Progress = libitea::progress::with_label(
        libitea::progress::set_percent(libitea::progress::new(28), 0.72),
        "Compile"
    );

    // 4. Frame and compose horizontally
    var left_card: libitea::card::Card = libitea::card::with_badge(
        libitea::card::with_width(
            libitea::card::new("Build Status", libitea::spinner::view([bor]sp, [bor]th) + "\n" + libitea::progress::view([bor]prog, [bor]th)),
            44
        ),
        "Active",
        libitea::badge::TONE_OK
    );
    var tip: libitea::alert::Alert = libitea::alert::new(
        libitea::alert::LEVEL_INFO,
        "Pure ANSI",
        "Compose any widget strings with box::join_horizontal or box::frame."
    );
    var row: vec[str] = {
        libitea::card::view([bor]left_card, [bor]th),
        libitea::alert::view([bor]tip, [bor]th),
    };

    std::io::echo_str(header);
    std::io::echo_str(status);
    std::io::echo_str("");
    std::io::echo_str(libitea::box::join_horizontal(2, [bor]row));
    return 0;
};
```

## Pure Event-Driven State Updates

Widgets do not own an event loop. Instead, you feed `libitea::event::Event` values into a widget's `update` function and get back the updated widget record:

```fol
// Single-line input with ghost suggestion and validation
var[mut] inp: libitea::input::TextInput = libitea::input::with_suggestion(
    libitea::input::new("package name"),
    "libitea"
);
inp = libitea::input::update(inp, libitea::event::char_ev("l"));
inp = libitea::input::update(inp, libitea::event::char_ev("i"));
// Right arrow at end of value accepts the matching ghost suggestion:
inp = libitea::input::update(inp, libitea::event::key(libitea::event::KEY_RIGHT));
// inp.value is now "libitea"

// Fuzzy command palette
var cmds: vec[libitea::palette::CommandItem] = {
    libitea::palette::command("save", "Save File", "File", "Ctrl+S"),
    libitea::palette::command("quit", "Quit App", "App", "Ctrl+Q"),
};
var[mut] pal: libitea::palette::Palette = libitea::palette::new("Commands", [mov]cmds);
pal = libitea::palette::update(pal, libitea::event::char_ev("qu"));
pal = libitea::palette::update(pal, libitea::event::key(libitea::event::KEY_ENTER));
// pal.chosen_id is now "quit"
```

## Borrowing and Ownership Conventions

`libitea` targets FOL's `memo` ownership model. Across all 94 modules, signatures follow three predictable conventions:

- **Constructors take ownership (`[mov]`) of collections**: When passing a `vec[...]` into `list::new`, `table::new`, `palette::new`, `tabs::new`, etc., move the vector explicitly (`[mov]items`).
- **Update functions take state by value and return the next state**: `fun update(w: Widget, ev: event::Event): Widget`. Reassign into a `var[mut]` binding (`w = widget::update(w, ev);`).
- **Read/render functions borrow (`[bor]`) state and theme**: `pro view(w[bor]: Widget, th[bor]: theme::Theme): str`. Because rendering may consult `libcolr` terminal formatting procedures, `view` is declared as a procedure (`pro[exp]`).

## Hosting Inside `libftui`

When building a full-screen interactive TUI application, `libftui` owns the terminal session, pane layout, and raw keyboard decoding, while `libitea` owns widget state and rendering:

1. Convert incoming `libftui::protocol::input::Key` values into `libitea::event::Event` (as shown in `key_to_itea_event` in `examples/gallery/main.fol`).
2. Dispatch `libitea::event::tick(dt_ms)` on frame intervals to animate spinners, loaders, progress bars, timers, stopwatches, toasts, and skeletons.
3. Call `widget::view([bor]w, [bor]tea_th)` to produce an ANSI string, then blit the ANSI string into the target `libftui::engine::surface::screen::Window` cell buffer (decoding SGR colors/attributes and OSC 8 links per line).

See [Runnable Examples](../examples.md) for a complete walkthrough of `examples/gallery/main.fol`.
