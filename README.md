# QuickGit-NEXT

A hybrid repository management and Git client workspace containing two desktop implementations—**Kotlin (Compose Multiplatform / JVM Desktop)** and **Rust (`egui`)**—alongside shared packaging, CI/CD, and documentation assets.

- **Archive / Tag:** `QuickGit-NEXT_Desktop-v3.2.0-0-g4dc4ea7`
- **Repository Layout:** Dual-stack monorepo (`chrome-shell`, `desktop`, `git-core`, `shared-data`, `shared-markdown-ui` + `src`, `tests`, `packaging`, `wix`)

---

## Architecture Overview

| Layer | Kotlin Desktop Edition | Rust (`egui`) Edition |
| :--- | :--- | :--- |
| **Entry Points** | `desktop/src/jvmMain/kotlin/QuickGitNEXT.kt`, `Main.kt` | `src/main.rs`, `src/lib.rs` |
| **UI & Styling** | `chrome-shell`, `desktop/.../ui/`, `shared-markdown-ui` | `src/ui/app.rs`, `chrome_icons.rs`, `chromebook_shell.rs`, `theme.rs` |
| **Core Git & LFS** | `git-core`, `desktop/.../data/DesktopRepoManager.kt`, `LfsSupport.kt` | `src/git/repo.rs`, `src/git/lfs.rs`, `src/features/*` |
| **Provider Integrations** | `shared-data` (GitHub, GitLab, Gerrit) + `desktop/.../data/*Api.kt` | `src/github.rs` |
| **Build & Packaging** | Gradle (`build.gradle.kts`, `settings.gradle.kts`, `release-desktop.yml`) | Cargo (`Cargo.toml`, `rust.yml`, `package.yml`, AppImage, WiX) |

---

## 1. Kotlin Edition (Compose / JVM Desktop)

### Modules
- **`chrome-shell`**: Reusable cross-module UI chrome, buttons (`ChromeButtons.kt`, `MaterialButtons.kt`, `ClassicA11Components.kt`), Chromebook shell (`ChromebookShell.kt`), floating nav (`NextFloatingNavBar.kt`), syntax highlighting (`SyntaxHighlight.kt`), and palettes (`ExtraPalettes.kt`, `NamedPalettes.kt`, `SharedThemePicker.kt`).
- **`desktop`**: JVM desktop application (`QuickGitDesktopApp.kt`, `Main.kt`), repository/credential/update managers, Markdown preview, desktop themes, and Debian packaging helpers (`fix-deb-scripts.sh`).
- **`git-core`**: Cancellable I/O (`CancellableIo.kt`), Git core models (`GitCoreModels.kt`), repository fingerprinting (`RepoFingerprintUtil.kt`), and status snapshot caching (`StatusSnapshotCache.kt`).
- **`shared-data`**: Multi-provider API clients and models for GitHub, GitLab, and Gerrit, LFS support, shared logging, and Markdown utilities.
- **`shared-markdown-ui`**: Shared Markdown rendering component (`MarkdownView.kt`).

### Feature Set
- **Repository & Git Operations:** Local repository management (`DesktopRepoManager.kt`), cancellable I/O, repo fingerprinting, and cached status snapshots.
- **Git LFS Support:** Dedicated LFS integration (`LfsSupport.kt` in both `shared-data` and `desktop`).
- **Multi-Provider Integrations:**
  - **GitHub:** Issues, pull requests, releases, and workflows (`GitHubApi.kt` + models).
  - **GitLab:** API client and models (`GitLabApi.kt` + `GitLabModels.kt`).
  - **Gerrit:** Account management (`GerritAccountManager.kt`), API client, and models.
- **Accounts, Security & Updates:** Credential storage (`DesktopCredentialStore.kt`), UI/appearance preferences, application logging (`AppLog.kt`), and desktop update management (`DesktopAppUpdateManager.kt`).
- **UI, Themes & Docs:** Chromebook-inspired shell, named/extra color palettes, syntax highlighting, and live Markdown preview.

---

## 2. Rust Edition (`egui`)

### Modules
- **`src/features/`**: Modular feature stubs/helpers for `branches`, `clone`, `commit`, `diff`, `history`, `remote`, `stash`, `status`, and `tags`.
- **`src/git/`**: Repository operations (`repo.rs`) and LFS handling (`lfs.rs`).
- **`src/ui/`**: Main application state/rendering (`app.rs`), chrome icons (`chrome_icons.rs`), Chromebook shell (`chromebook_shell.rs`), and theming (`theme.rs`).
- **`src/` root**: Provider integration (`github.rs`), preferences (`prefs.rs`), library/binary entry points.
- **`tests/`**: Smoke test suite (`smoke.rs`).

### Feature Set
- **Repository & Git Workflows:** Branch, clone, commit, diff, history, remote, stash, status, and tag feature modules backed by `git/repo.rs`.
- **Git LFS Support:** Native/integrated LFS handling in `src/git/lfs.rs` (plus bundled vendor/script support under `packaging/` and `scripts/`).
- **GitHub Integration:** Dedicated GitHub client/logic in `src/github.rs`.
- **UI & Shell:** Immediate-mode `egui` interface with custom chrome icons, Chromebook shell layout, theme support, and persisted preferences (`prefs.rs`).
- **Cross-Platform Packaging:** Scripts and manifests for AppImage (`scripts/build-appimage.sh`), Git/LFS bundling (`bundle-git.py`, `fetch-git-lfs.sh`), Linux desktop entries, and Windows MSI installers (`wix/main.wxs`).

---

## Shared Automation & Packaging

- **GitHub Actions Workflows:** `rust.yml`, `package.yml`, and `release-desktop.yml`.
- **Scripts:** `ci-run.sh`, `build-appimage.sh`, `bundle-git.py`, `fetch-git-lfs.sh`.
- **Installers & Icons:** Multi-resolution icons (`16x16` to `512x512`), `.desktop` launcher, and WiX installer sources (`wix/`).

---

## Getting Started (High-Level)

- **Kotlin Desktop:** Build via Gradle from the repository root (`./gradlew` / Gradle tasks configured in `settings.gradle.kts` and `desktop/build.gradle.kts`).
- **Rust (`egui`) Desktop:** Build and test with Cargo (`cargo build`, `cargo test` using `Cargo.toml` and `tests/smoke.rs`).