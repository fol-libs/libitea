# Installation & Setup

`libitea` is distributed as a pure-FOL library package built with the `fol` toolchain and reproducible Nix development shells.

## Adding `libitea` as a Dependency

Declare `libitea` (and `libcolr` when constructing custom colors, gradients, or policies directly) in your project's `build.fol`:

```fol
pro[] build(): non = {
    var build = .build();
    build.require_fol({ minimum = "0.11.1" });
    build.meta({
        name = "my-cli",
        version = "0.1.0",
        kind = "bin",
    });
    build.add_dep({ alias = "std", source = "internal", target = "standard" });
    build.add_dep({
        alias = "libcolr",
        source = "git",
        target = "git+https://github.com/fol-libs/libcolr.git",
        version = "tag:v0.1.1",
    });
    build.add_dep({
        alias = "libitea",
        source = "git",
        target = "git+https://github.com/fol-libs/libitea.git",
        version = "tag:v0.8.1",
    });

    var graph = build.graph();
    var target = graph.standard_target();
    var optimize = graph.standard_optimize();
    var app = graph.add_exe({
        name = "my-cli",
        root = "src/main.fol",
        fol_model = "memo",
        target = target,
        optimize = optimize,
    });
    graph.install(app);
    graph.add_run(app);
    return;
};
```

In your FOL source files, import the package facade:

```fol
use std: pkg = {"std"};
use libcolr: pkg = {"libcolr"};
use libitea: pkg = {"libitea"};
```

> **Note:** Inside the `libitea` repository itself (such as `test/main.fol` and `examples/*/main.fol`), the library is imported via a relative local path (`use libitea: loc = {"../src"};` or `{"../../src"}`). External consumers import it as a package with `use libitea: pkg = {"libitea"};`.

## Development Shell with Nix Flake

`libitea` ships with a `flake.nix` supporting `x86_64-linux` and `aarch64-linux`. The default dev shell provides:

- `fol` (`github:fol-lang/fol`)
- `clang`, `mold`, `pkg-config`
- `git-cliff`
- musl cross/static environment variables (`MUSL_CC`, `MUSL_CLANG`)

Enter the development shell:

```sh
nix develop
```

If you use `direnv`, allow the repository's `.envrc` / flake environment automatically.

## Package Dependencies in `libitea/build.fol`

| Alias | Source | Target | Purpose |
| --- | --- | --- | --- |
| `std` | `internal` | `standard` | Standard library (`io`, `strn`, `fmt`, `fs`, `os`) |
| `libcolr` | `git` | `git+https://github.com/fol-libs/libcolr.git` (`tag:v0.1.1`) | Runtime dependency for color math, styling, gradients, OSC 44xxx |
| `libftui` | `git` | `git+https://github.com/fol-libs/libftui.git` (`tag:v0.3.1`) | Used only by `examples/gallery/main.fol` for full-screen interactive hosting |

`libitea` exports:
- Module `root` (`src/lib.fol`)
- Static library artifact `libitea` (`fol_model = "memo"`)
- Six runnable example executables (`gallery`, `showcase`, `forms`, `dashboard`, `themes`, `audit`)
- Test target `libitea-test` (`test/main.fol`)

## `oslo make` Recipes

This repository uses `.make.lua` with `oslo make` for all build, check, format, test, and run workflows. List all recipes with `oslo make`.

| Recipe | Alias | Description |
| --- | --- | --- |
| `oslo make verify` | `v` | Full local quality gate: runs `fmt-check`, `check`, and `test`. |
| `oslo make build` | `b` | Builds the static library and all 6 example executables (uses `PROFILE`, default `release`). |
| `oslo make check` | `vet` | Typechecks and verifies proofs (`fol code check`) without building binaries. |
| `oslo make test` | `t` | Runs the full `test/main.fol` test suite (`fol code test`). |
| `oslo make fmt` | — | Formats `build.fol`, `src/**/*.fol`, and `test/**/*.fol` with `fol tool format`. |
| `oslo make fmt-check` | — | Fails if any FOL source file would change under `fol tool format`. |
| `oslo make run` | `r` | Runs an example executable (`--step <name>`, default `gallery`; pass extra flags via `--args "..."`). |
| `oslo make clean` | — | Cleans `.fol` and build outputs. |
| `oslo make compile` | `c` | Runs `clean` followed by `build`. |
| `oslo make version` | — | Prints the current `libitea` version from git tag or `build.fol`. |
| `oslo make changelog` | — | Regenerates `CHANGELOG.md` via `git-cliff`. |
| `oslo make release --type <bump>` | — | Cuts a release (`patch`, `minor`, `major`, or `M.m.p`) via `git-rel`. |

### Running the Examples

```sh
# Interactive 15-page gallery covering all 90 widgets (Tab / Shift+Tab to switch pages)
oslo make run

# Static ANSI showcases
oslo make run --step showcase
oslo make run --step forms
oslo make run --step dashboard
oslo make run --step themes

# Per-widget visual audit sheets (LIBITEA_SHEET=1..17, LIBITEA_THEME=dark|light|catppuccin|nord|tokyo|toned|plain)
LIBITEA_SHEET=7 LIBITEA_THEME=dark oslo make run --step audit
```
