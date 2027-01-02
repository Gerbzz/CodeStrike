# CodeStrike Attribution & Third-Party Notices

## Editor Foundation (`editor/lapce`)

- **Project:** [Lapce](https://github.com/lapce/lapce)
- **Pinned Commit:** `17e106ff3681ba31a894ab22e6156f6003c494a5` (25 December 2026, +559 commits ahead of `v0.4.6`)
- **License:** Apache License 2.0 (`editor/lapce/LICENSE`)
- **UI Framework:** [Floem](https://github.com/lapce/floem) (`80b5d76166c93e3a486020848437409f23d5d038`, MIT)
- **Iconography:** [VS Code Codicons](https://github.com/microsoft/vscode-codicons) (`editor/lapce/icons/codicons/LICENSE`, CC-BY-4.0)
- **Bundled Fonts:** DejaVu Sans & DejaVu Sans Mono (`editor/lapce/extra/fonts/DejaVu/LICENSE`)

### Summary of First-Party CodeStrike Modifications (Apache-2.0 §4(b))

Applied via `editor/patches/*.patch` during `scripts/build-codestrike.ps1`:

1. Rebranded application identity, window chrome, menus, CLI metadata, and About dialog to **CodeStrike** (`com.pwds.codestrike`), embedding multi-size Windows `.ico` resources and runtime `RgbaIcon` window icon while retaining Lapce (Apache-2.0) and Codicons (CC-BY-4.0) credits.
2. Configured application directories under `%APPDATA%\CodeStrike` / `%LOCALAPPDATA%\CodeStrike` (`codestrike-data` in portable builds) and `.codestrike/{settings,run}.toml` workspace overrides.
3. Disabled upstream auto-update checks (`updater` removed from default features) and gated automatic online grammar/Volt catalog fetches behind explicit opt-in Cargo features (`codestrike-online-grammars`, `codestrike-online-catalog`).
4. Added the built-in **CodeStrike Dark** PWDS Strike theme (`defaults/codestrike-dark-theme.toml`, `#121212`/`#181818`/`#242424`/`#282828` matte neutral charcoal surfaces with `#F97316` Strike orange accent and `#000000` CTA ink) and keyboard-navigable startup view, while keeping `Lapce Dark` and `Lapce Light` available.
5. Stripped raw Win32 `\\?\` verbatim prefixes in the File Explorer workspace header, enforced read-only safety on UTF-16 and NUL-byte files, surfaced missing local LSP server errors, prioritized dynamic `textDocument/didSave` registrations, added completion layout readiness logging, and added bounded local workspace replacement (`lapce-proxy/src/codestrike_replace.rs`) with off-tree undo staging.

## Root Launcher & Support Crates

See [`THIRD_PARTY.md`](THIRD_PARTY.md) for the root launcher/core crate dependencies (`ropey`, `regex`, `serde`, `serde_json`, `sha2`, `windows-sys`) and the optional `third_party/rust-analyzer` patch fixture notices.
