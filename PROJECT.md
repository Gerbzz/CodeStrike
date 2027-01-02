# CodeStrike

CodeStrike is the local source-code editor in the PWDS Strike suite, built on a pinned [Lapce](https://github.com/lapce/lapce) / Floem 0.3 Rust foundation with Strike branding, isolated app data, guarded saves, bounded workspace replacement, and explicit local Rust language tooling support.

## Architecture

- **Primary editor (`editor/lapce` + `editor/patches/`):** Git submodule pinned to `lapce/lapce` with reviewed patch overlays applied cleanly at build time via `scripts/prepare-lapce*.ps1`.
  - `editor/patches/codestrike-lapce.patch` — identity, `CodeStrike Dark` theme, app data isolation, disabled updater/online fetches, Win32 `\\?\` path cleanup, UTF-8/UTF-16/NUL buffer safety, and bounded workspace replacement (`codestrike_replace.rs`).
  - `editor/patches/codestrike-format.patch` — optional formatting overlay (no-op when base patch is already rustfmt-clean).
  - `editor/patches/codestrike-save-capability.patch` — dynamic LSP `textDocument/didSave` capability precedence and tests.
  - `editor/patches/codestrike-completion-observation.patch` — Floem 0.3 `LayoutChanged` completion-row readiness logging and tests.
  - `editor/patches/codestrike-geometric-overlay.patch` — embedded multi-size Windows `.ico` PE resources (`build_support/windows_icon.rs`), runtime 32×32 `RgbaIcon` window icon, and reviewed geometric mark in Startup and About views.
- **Root launcher (`src/main.rs`):** Thin `codestrike` wrapper delegating directly (no shell parsing) to `editor/lapce/target/debug/lapce.exe` or an explicit `CODESTRIKE_EDITOR` path.
- **Core support utility (`tools/core-cli.rs`, `src/lib.rs`, `src/process_scope.rs`):** Preserved `codestrike-core-tool` binary and reusable Rust library components (not a second editor).
- **Metadata (`strike-app.json`):** Canonical PWDS Strike Launcher manifest (`id: "codestrike"`, `lane: "bucket_b"`, `binary_name: "CodeStrike.exe"`, `portable_zip_pattern: "CodeStrike-windows-x64.zip"`).

## Upstream Baseline

- **Repository:** `lapce/lapce` (Apache-2.0)
- **Pinned commit:** `17e106ff3681ba31a894ab22e6156f6003c494a5` (+559 commits ahead of `v0.4.6`)
- **UI framework:** Floem `0.3.0` (`80b5d76166c93e3a486020848437409f23d5d038`, MIT)
- **Declared MSRV:** Rust `1.98.0` (`edition = "2024"`)
- **Channel version:** `0.4.6+lapce.17e106ff`

See [`editor/UPSTREAM.md`](editor/UPSTREAM.md), [`ATTRIBUTION.md`](ATTRIBUTION.md), and [`THIRD_PARTY.md`](THIRD_PARTY.md) for full provenance and notices.

## Strike Branding & Customizations

- **Application ID:** `com.pwds.codestrike`
- **Data directories:** `%APPDATA%\CodeStrike` / `%LOCALAPPDATA%\CodeStrike` (via `ProjectDirs::from("", "", "CodeStrike")`; isolated with no third-party vendor folder). Portable builds use `codestrike-data` adjacent to the executable. Override via `CODESTRIKE_PROFILE_DIR` (or `LAPCE_PROFILE_DIR`).
- **Workspace overrides:** `.codestrike/settings.toml` and `.codestrike/run.toml` (still reads `.lapce/settings.toml` as lower-precedence legacy input).
- **Default theme:** `CodeStrike Dark` (`defaults/codestrike-dark-theme.toml`, `#000000` / `#121212` / `#181818` / `#242424` / `#282828` matte neutral charcoal surfaces, `#FFFFFF` / `#B3B3B3` ink, `#F97316` Strike orange accent with `#FB923C` hover, `#EA580C` active, and `#000000` CTA ink; full key parity with `dark-theme.toml`). `Lapce Dark` and `Lapce Light` remain selectable.
- **Offline-first defaults:** Upstream `updater` feature removed from defaults; remote grammar and Volt catalog fetches gated behind opt-in features (`codestrike-online-grammars`, `codestrike-online-catalog`).
- **File safety:** Conflict-checked saves, off-tree backup staging for bounded workspace replacement, and read-only enforcement for UTF-16, invalid UTF-8, and NUL-byte files.
- **Optional reviewed analyzer:** Explicit local selection via `[lapce-rust] serverPath` in `.codestrike/settings.toml` and `--plugin-path` with a pinned `lapce-rust` Volt (see [`README.md`](README.md) and [`scripts/analyzer/README.md`](scripts/analyzer/README.md)).

## Build & Release Workflow

### Local Windows Source Build

Requires Rust `1.98.0+`, Windows SDK (`rc.exe` for icon embedding), and an LF checkout (`core.autocrlf=false`):

```powershell
git -c core.autocrlf=false clone --recurse-submodules https://github.com/Gerbzz/CodeStrike.git CodeStrike
cd CodeStrike
pwsh -File .\scripts\build-codestrike.ps1 -Release
Copy-Item .\editor\lapce\target\release\lapce.exe .\editor\lapce\target\release\CodeStrike.exe
```

For a debug developer build, omit `-Release` and run `.\editor\lapce\target\debug\CodeStrike.exe --wait`.

### Automated Windows x64 Release

[`.github/workflows/release-windows.yml`](.github/workflows/release-windows.yml) runs on `windows-latest` on `workflow_dispatch` and `v*` tag pushes:

1. Verifies geometric branding assets against pinned SHA-256 hashes.
2. Applies all `editor/patches/*.patch` overlays onto the pinned `lapce/lapce` submodule.
3. Builds release `CodeStrike.exe` (with `STRIKE_REQUIRE_ICON=1`) and `codestrike-core-tool.exe` using Rust `1.98.0` (`--locked`).
4. Verifies all seven embedded Windows `.ico` payloads and smoke-tests `--version` / `--help`.
5. Stages `CodeStrike-windows-x64.zip`, `build-manifest.json` (version, commit, binary SHA-256 checksums, sizes, timestamp), and `CodeStrike-windows-x64.zip.sha256`.
6. Uploads the workflow artifact and, on `v*` tags, publishes a GitHub Release.

## Verification

- Root & Lapce workspace manifests: `cargo metadata --no-deps --format-version 1` (root and `editor/lapce/Cargo.toml`)
- Patch integrity: `git -C editor/lapce apply --check -- ..\patches\codestrike-lapce.patch`
- Contract suites (run in `.github/workflows/lapce-cutover-contracts.yml` and `.github/workflows/geometric-branding.yml`): `scripts/tests/test_lapce_cutover.py`, `scripts/tests/test_launcher.py`, `scripts/tests/test_geometric_integration.py`, `scripts/test_icon_resource_verifier.py`, and `scripts/verify_geometric_identity.py`.
