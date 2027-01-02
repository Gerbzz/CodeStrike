# Pinned editor foundation

`editor/lapce` is a Git submodule pinned to `lapce/lapce` `master` commit `17e106ff3681ba31a894ab22e6156f6003c494a5` (25 December 2026, +559 commits ahead of `v0.4.6` `b012cef466741528f338879fa708355217fc40bd`, `rust-version = "1.98.0"`, Floem `0.3.0` @ `80b5d76166c93e3a486020848437409f23d5d038`). The full upstream source, history, `LICENSE` (Apache-2.0), and dependency lockfile remain in the submodule. See https://github.com/lapce/lapce/commit/17e106ff3681ba31a894ab22e6156f6003c494a5.

Lapce is CodeStrike's only supported editor foundation. The root Rust executable launches the prepared Lapce-based native editor; it is not the retired desktop application. Build patches in `editor/patches` apply cleanly onto `17e106ff3681ba31a894ab22e6156f6003c494a5`:

- `codestrike-lapce.patch`: CodeStrike identity (`com.pwds.codestrike`), isolated `%APPDATA%\CodeStrike` / `%LOCALAPPDATA%\CodeStrike` directories (`CODESTRIKE_PROFILE_DIR` / `LAPCE_PROFILE_DIR`), disabled upstream auto-updater and unsolicited grammar/plugin network fetches, built-in **CodeStrike Dark** matte neutral charcoal default theme (`#000000` / `#121212` / `#181818` / `#242424` / `#282828` + `#F97316` Strike orange accent and `#000000` CTA ink), keyboard-navigable startup view, Win32 `\\?\` path prefix stripping in File Explorer, UTF-8/UTF-16/NUL buffer safety, and bounded multi-file workspace replacement with off-tree undo staging.
- `codestrike-save-capability.patch`: Dynamic LSP `textDocument/didSave` capability registration precedence and unit tests.
- `codestrike-completion-observation.patch`: Floem 0.3 `LayoutChanged` completion-row readiness observation and unit tests.
- `codestrike-geometric-overlay.patch`: Multi-resolution Windows `.ico` PE embedding (`build_support/windows_icon.rs`), cross-platform 32×32 `RgbaIcon` window icon, and reviewed geometric mark in Startup and About views.
