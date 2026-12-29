<p align="center">
  <a href="https://gerbzz.github.io/CodeStrike/"><strong>CodeStrike website</strong></a>
  &nbsp; · &nbsp; <a href="https://github.com/Gerbzz/CodeStrike/releases/latest">Windows download</a>
  &nbsp; · &nbsp; <a href="https://gerbzz.github.io/CodeStrike/#ch-timeline">Gallery</a>
</p>

<p align="center">
  <img src="assets/branding/CodeStrike.png" alt="Approved CodeStrike PWDS Strike v2 logo" width="160" height="160" />
</p>

<h1 align="center">CodeStrike</h1>

<p align="center">
  <strong>Stay close to your code.</strong><br/>
  A local Rust source editor built on Lapce and Floem 0.3 for real folders, careful saves, and bounded workspace replacement.
</p>

<p align="center">
  Native Rust &nbsp; · &nbsp; Lapce <code>17e106ff</code> &nbsp; · &nbsp; Windows x64 &nbsp; · &nbsp; <a href="ATTRIBUTION.md">Apache-2.0 foundation</a> &nbsp; · &nbsp; <a href="https://github.com/Gerbzz/CodeStrike/actions/workflows/release-windows.yml">Windows releases</a>
</p>

<p align="center">
  <a href="https://gerbzz.github.io/CodeStrike/#ch-timeline"><img src="docs/assets/codestrike-workspace.png" width="100%" alt="CodeStrike multi-tab Rust editor showing three open source files, File Explorer, and an integrated Windows PowerShell terminal" /></a>
</p>

<p align="center">
  <img src="docs/assets/codestrike-overview.svg" alt="Edit locally, preview diffs before writing, and roll back safely with Checked Undo." width="100%" />
</p>

> **Lapce-only Rust editor.** CodeStrike routes exclusively to the pinned, patched [`editor/lapce`](editor/UPSTREAM.md) foundation (`lapce/lapce@17e106ff`, +559 commits ahead of `v0.4.6`, Floem 0.3, Rust `1.98.0`). The pre-Lapce desktop UI is retired. See [cutover and preservation audit](docs/migration/LAPCE_ONLY.md) and [candidate acceptance matrix](docs/migration/ACCEPTANCE.md).

## Quick Start

1. Download **`CodeStrike-windows-x64.zip`** from the [latest Windows release](https://github.com/Gerbzz/CodeStrike/releases/latest) (or build from source below).
2. Verify the archive hash in PowerShell against `CodeStrike-windows-x64.zip.sha256` or `build-manifest.json`:
   ```powershell
   Get-FileHash .\CodeStrike-windows-x64.zip -Algorithm SHA256
   ```
3. Extract the archive and launch `CodeStrike.exe`. Profile data stays isolated under `%APPDATA%\CodeStrike` / `%LOCALAPPDATA%\CodeStrike` (or an adjacent `codestrike-data` directory for portable use).
4. Open a local folder and keep workspace overrides in `.codestrike/settings.toml` and `.codestrike/run.toml`. Auto-updates and unsolicited grammar/Volt catalog fetches remain off by default.

## Workspace & Feature Gallery

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/assets/codestrike-replace-preview.png"><img src="docs/assets/codestrike-replace-preview.png" width="100%" alt="CodeStrike bounded workspace replacement preview showing matched Rust files, UTF-8 context, and skipped files" /></a>
      <br/><strong>Preview workspace changes before writing</strong><br/>
      Inspect every matched path, UTF-8 context line, and skipped ignored, read-only, or unsupported file before confirming <strong>Apply preview</strong>. Preserves UTF-8 BOM, CRLF, and LF bytes while enforcing read-only guards on UTF-16 and NUL-byte files.
    </td>
    <td width="50%" valign="top">
      <a href="docs/assets/codestrike-checked-undo.png"><img src="docs/assets/codestrike-checked-undo.png" width="100%" alt="CodeStrike Checked Undo panel restoring two files after verifying their current bytes" /></a>
      <br/><strong>Byte-checked Undo restoration</strong><br/>
      Off-tree backup staging checks each file's current bytes before restoring originals, refusing to clobber newer external edits during an active session.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="docs/assets/codestrike-about.png"><img src="docs/assets/codestrike-about.png" width="100%" alt="CodeStrike native Windows About dialog showing retained Lapce Apache-2.0 and Codicons CC-BY-4.0 attributions" /></a>
      <br/><strong>Verified native identity &amp; credits</strong><br/>
      Embeds all seven multi-resolution Windows <code>.ico</code> payloads (16–256 px) and runtime 32×32 window icon while keeping Lapce (Apache-2.0) and Codicons (CC-BY-4.0) attributions intact.
    </td>
    <td width="50%" valign="top">
      <a href="docs/assets/codestrike-startup.png"><img src="docs/assets/codestrike-startup.png" width="100%" alt="CodeStrike native startup screen with Open folder, Open file, and integrated PowerShell terminal" /></a>
      <br/><strong>Direct startup &amp; integrated terminal</strong><br/>
      Keyboard-navigable startup view with <strong>CodeStrike Dark</strong> default styling, cleaned Win32 workspace paths, and an integrated Windows PowerShell terminal.
    </td>
  </tr>
</table>

*Multi-tab, replacement preview, and Checked Undo captures are unedited app-window crops from [Windows acceptance runs](docs/CANDIDATE_SCREENSHOTS.md); native About and startup captures are unedited Windows client-area captures documented in [native branding capture provenance](docs/NATIVE_BRANDING_20261024.md).*

## Development

<details>
<summary><strong>Workspace guide</strong> · Crates, patch overlays, and support tools</summary>

| Component | What it does |
| --- | --- |
| [`editor/lapce`](editor/UPSTREAM.md) | Pinned `lapce/lapce` (`17e106ff`, Apache-2.0) workspace containing `lapce-app`, `lapce-proxy`, `lapce-core`, and `lapce-rpc` on Floem 0.3. |
| `editor/patches/codestrike-lapce.patch` | CodeStrike identity (`com.pwds.codestrike`), `CodeStrike Dark` theme, `%APPDATA%\CodeStrike` isolation, offline defaults, Win32 `\\?\` path cleanup, encoding guards, and `codestrike_replace.rs`. |
| `editor/patches/codestrike-save-capability.patch` | Dynamic LSP `textDocument/didSave` capability registration precedence and unit tests. |
| `editor/patches/codestrike-completion-observation.patch` | Floem 0.3 `LayoutChanged` completion-row readiness observation and unit tests. |
| `editor/patches/codestrike-geometric-overlay.patch` | Multi-size Windows `.ico` PE embedding (`build_support/windows_icon.rs`), runtime 32×32 `RgbaIcon`, and Startup/About identity. |
| [`src/main.rs`](src/main.rs) | Thin `codestrike` launcher delegating directly (without a shell) to the prepared Lapce executable or `CODESTRIKE_EDITOR`. |
| [`tools/core-cli.rs`](tools/core-cli.rs) &amp; [`src/lib.rs`](src/lib.rs) | Preserved `codestrike-core-tool` developer utility and reusable save/recovery/process-scope library (`src/process_scope.rs`). |
| [`strike-app.json`](strike-app.json) &amp; [`PROJECT.md`](PROJECT.md) | Canonical PWDS Strike Suite manifest, architecture reference, and build/release contract. |

</details>

<details>
<summary><strong>Build from source &amp; verify on Windows</strong></summary>

### Windows source build

Requires Rust `1.98.0+` (`rustup toolchain install 1.98.0`), Windows SDK (`rc.exe` for icon embedding), and an LF checkout (`core.autocrlf=false`). If a checkout converts the pinned upstream source to CRLF, patch preparation refuses it—use a fresh LF checkout rather than re-patching modified files.

```powershell
git -c core.autocrlf=false clone --recurse-submodules https://github.com/Gerbzz/CodeStrike.git CodeStrike
cd CodeStrike
pwsh -File .\scripts\build-codestrike.ps1 -Release
Copy-Item .\editor\lapce\target\release\lapce.exe .\editor\lapce\target\release\CodeStrike.exe
.\editor\lapce\target\release\CodeStrike.exe --wait
```

For a debug developer build, omit `-Release` and run `.\editor\lapce\target\debug\CodeStrike.exe --wait` (or `cargo run --locked --bin codestrike -- <args>`). The root core CLI runs via `cargo run --locked --bin codestrike-core-tool -- ...`.

### Explicit reviewed Rust language-server selection

CodeStrike does **not** bundle or implicitly download a stock `rust-analyzer` binary. To attach the reviewed local analyzer and pinned `lapce-rust` Volt used by native language probes:

```powershell
rustup toolchain install 1.97.1 --profile minimal --component rust-src --no-self-update
git -c core.autocrlf=false clone https://github.com/rust-lang/rust-analyzer.git reviewed-analyzer-source
git -C reviewed-analyzer-source checkout --detach a0b58c0fe3e924302c1155e88c4a9454f86280c2
pwsh -File .\scripts\analyzer\build-reviewed-analyzer.ps1 -SourcePath reviewed-analyzer-source -TargetDirectory reviewed-analyzer-target
```

Build the matching pinned Rust Volt:

```powershell
rustup target add wasm32-wasip1
git clone https://github.com/lapce/lapce-rust.git rust-volt-source
git -C rust-volt-source checkout --detach ea1c8da7df318a253edf07bd2862d236951b6d80
cargo build --manifest-path rust-volt-source/Cargo.toml --locked --release --target wasm32-wasip1 --target-dir rust-volt-source/target
New-Item -ItemType Directory -Path reviewed-rust-volt -Force
Copy-Item rust-volt-source/target/wasm32-wasip1/release/lapce-rust.wasm reviewed-rust-volt
Copy-Item rust-volt-source/volt.toml,rust-volt-source/LICENSE,rust-volt-source/rust-logo.png reviewed-rust-volt
```

Merge the absolute `serverPath` into your workspace's `.codestrike/settings.toml` and launch with `--plugin-path`:

```toml
[lapce-rust]
serverPath = 'C:\path\to\CodeStrike\reviewed-analyzer-target\debug\rust-analyzer.exe'
```

### Verification &amp; contract tests

```powershell
python scripts/verify_geometric_identity.py --svg assets/branding/CodeStrike-geometric.svg --png assets/branding/CodeStrike-geometric.png --ico assets/branding/CodeStrike-geometric.ico --original assets/branding/CodeStrike.png --original-sha256 b4276b392cddc1c1724e6e018e233931be914fbf0becf82d9ed4a535325db860
python -m unittest scripts/tests/test_lapce_cutover.py scripts/tests/test_geometric_integration.py scripts/tests/test_launcher.py
```

</details>

## Status, Releases &amp; Attribution

| Area | Current State |
| --- | --- |
| Files, tabs, search &amp; bounded replacement | Preserved on pinned Lapce `17e106ff` + Floem 0.3; acceptance evidence recorded in [`docs/migration/ACCEPTANCE.md`](docs/migration/ACCEPTANCE.md) |
| Language tooling | Explicit reviewed `rust-analyzer` + pinned `lapce-rust` Volt route preserved; default bundling remains an open gate |
| Independent Rust collaboration | Planned for the maintained direct-source Rust fork; local component work is not yet an integrated capability |
| Windows x64 releases | Automated portable ZIP (`CodeStrike-windows-x64.zip`), `build-manifest.json`, and `.sha256` built by [`.github/workflows/release-windows.yml`](.github/workflows/release-windows.yml) with Azure Artifact Signing support when configured |

### Source, Branding &amp; Legal Notices

The masthead uses the approved v2 PWDS Strike icon (`assets/branding/CodeStrike.png`); the [historical geometric runtime identity](assets/branding/CodeStrike-geometric.svg) and evidence remain preserved alongside [brand provenance](assets/branding/provenance.json) and [default-editor screenshot provenance](docs/SCREENSHOT_PROVENANCE.md).

The editor foundation is pinned to [Lapce `17e106ff`](https://github.com/lapce/lapce/commit/17e106ff3681ba31a894ab22e6156f6003c494a5) (+559 commits ahead of [Lapce v0.4.6](https://github.com/lapce/lapce/releases/tag/v0.4.6)) under **Apache-2.0**, with [Floem](https://github.com/lapce/floem) (**MIT**), [VS Code Codicons](https://github.com/microsoft/vscode-codicons) (**CC-BY-4.0**), and DejaVu fonts. [`ATTRIBUTION.md`](ATTRIBUTION.md), [`THIRD_PARTY.md`](THIRD_PARTY.md), and [`editor/UPSTREAM.md`](editor/UPSTREAM.md) record all dependencies, donor audits, and first-party modifications.

No first-party license grant is stated for this checkout. Binary distribution requires notices verified against its exact contents.

<p align="center">
  <a href="https://prowebdevsolutions.com"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/branding/PWDS-logo-orange.svg">
    <img src="assets/branding/PWDS-logo.png" alt="ProWebDevSolutions company mark" width="116">
  </picture></a>
</p>
