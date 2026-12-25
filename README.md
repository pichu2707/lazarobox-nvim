![LazaroBox.nvim](./lazarobox-nvim.png)

# 🟥 LazaroBox.nvim

```text
[ LZBOX ] :: signal > noise*Signal over noise.*
```

A standalone, cyberpunk-inspired Neovim colorscheme with zero theme dependencies, designed for clarity, contrast, and long coding sessions.

> ⚡ For the full experience, pair it with the official WezTerm config.

---

<p align="center">
    <img src="./lazarobox-home.png" alt="LazaroBox preview"/>
</p>

---

## 🆕 What's new in v3.10.0

> ⚠️ **Since v3.10.0 the config needs Neovim 0.12 or newer** and the
> [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md)
> (0.26.1+, from your package manager, e.g. `brew install tree-sitter-cli`) plus a C compiler:
> nvim-treesitter moved to its new `main` branch, which compiles parsers locally.

<p align="center">
    <img src="./lazarobox-demo.gif" alt="LazaroBox.nvim v3.7.0 demo: dashboard, ruff, neotest for Python, Rust and TypeScript, LazaroBox tools"/>
</p>

| Version | Feature | How to use it |
| ------- | ------- | ------------- |
| v3.4.0 | **neotest** with Python, Rust, Vitest, Jest and Java adapters | `<leader>T` group: `Tt` nearest, `Tf` file, `Ta` all, `Ts` summary, `Td` debug |
| v3.4.0 | **ruff** replaces black, isort and pylint (LSP, lint and format on save) | Save a Python file; `<leader>cO` organize imports, `<leader>cx` fix all |
| v3.5.0 | Higher-resolution **neon wolf** mascot on the dashboard | Open Neovim with no file |
| v3.6.0 | **Adaptive dashboard**: the layout follows the dashboard window size, not the terminal | Split or resize the dashboard window |
| v3.7.0 | **LazaroBox context keymaps** for `lazarobox-img` and `lazarobox-ascii` | `<leader>zi` optimize image, `<leader>zI` with options, `<leader>za` insert ASCII art |
| v3.7.1 | **Mason PATH fix**: Neovim no longer puts `/usr/bin` first, so your own toolchains (rustup `cargo`, nvm `node`…) win again; only `python`/`python3` stay pinned to the system interpreter for Mason | Nothing to do: run Rust tests or tools from Neovim and they use your versions |
| v3.8.0 | **todo-comments.nvim**: annotated comments highlighted by urgency with the LazaroBox palette (`URGENT`/`FIX`/`BUG` rose, `WARN`/`HACK` yellow, `TODO` blue, `NOTE`/`INFO` mint, `PERF` violet, `TEST` orchid) | Write `-- URGENT: …` in a comment; `]t`/`[t` jump, `<leader>ft` find all, `<leader>fT` urgent only |
| v3.9.0 | **multicursor.nvim**: multiple cursors on matches, lines or mouse clicks, without touching existing keymaps | `<C-n>` add next match; `<leader>M` group: `Mn`/`MN` add next/previous, `Ms`/`MS` skip, `Ma` all matches, `Mj`/`Mk` cursor below/above; `<C-click>` toggle a cursor; `<Esc>` clears them |
| v3.10.0 | **Database client** (vim-dadbod + dadbod-ui) for SQLite, PostgreSQL, MariaDB and MySQL, with table/column completion in blink. Needs the matching CLI client (`sqlite3`, `psql`, `mariadb`/`mysql`) | `<leader>D` group: `Du` toggle UI, `Da` add connection (`postgresql://user:pw@host/db`, `mariadb://…`, `mysql://…`, `sqlite:/path.db`), `Df` find buffer; run queries with `<leader>S`. Saving never runs a query |
| v3.10.0 | **nvim-treesitter `main`**: migrated off the archived `master` API; highlighting starts per buffer on Neovim 0.12+ | Nothing to do once the requirements above are met; parsers outside the default list are not auto-installed, add them in `lua/plugins/nvim-treesitter.lua` |

### todo-comments in action

<p align="center">
    <img src="./todo-comments-demo.gif" alt="todo-comments.nvim in LazaroBox: comments colored by urgency, ]t jumps, live highlight while typing, <leader>ft and <leader>fT Telescope pickers"/>
</p>

---

## 🚀 Quick Start

One command installs the Nerd Font, the external tools the config needs, and links
everything into place. No manual font copying, no `fc-cache`, no extra steps.

**Linux · macOS · WSL**

```bash
git clone https://github.com/pichu2707/lazarobox-nvim.git
cd lazarobox-nvim
./install.sh
```

**Windows (PowerShell)**

```powershell
git clone https://github.com/pichu2707/lazarobox-nvim.git
cd lazarobox-nvim
.\install.ps1
```

Then restart your terminal, select **JetBrainsMono Nerd Font** as its font, and open
`nvim`. Plugins install themselves on first launch.

Verify the result at any time with `:checkhealth lazarobox`.

See [`ATAJOS_EJECUTAR_CODIGO.md`](./ATAJOS_EJECUTAR_CODIGO.md) for the current keymap guide and conflict policy.

### What the installer does

| Step | Detail |
| --- | --- |
| Nerd Font | Downloads JetBrainsMono Nerd Font and **registers** it, so the system actually sees it |
| Dependencies | `ripgrep`, `fd`, `imagemagick`, `chafa`, `node`, a C compiler — detected via apt, pacman, dnf, zypper, brew or winget |
| Clipboard | `xclip` on X11, `wl-clipboard` on Wayland, `win32yank.exe` on WSL, native on macOS |
| Config | Links the repository into `~/.config/nvim` (`%LOCALAPPDATA%\nvim` on Windows), backing up anything already there |
| Legacy hook | Removes the old local versioning hook if a previous install left it in `.git/hooks` |

The installer is **idempotent** — re-running it skips whatever is already in place, so
it is safe to use to repair a broken setup.

### Automatic versioning

This repository versions itself from [Conventional Commits](https://www.conventionalcommits.org/).
On every push or merge to `main`, the [`Version`](.github/workflows/version.yml) workflow
reads the commits since the latest `v*` tag, bumps `VERSION`, commits
`bump(version): vX.Y.Z` as `github-actions[bot]`, tags `vX.Y.Z` and publishes the
GitHub release — no manual `npm version` or changelog editing.

| Commit type | Bump |
| --- | --- |
| `fix`, `perf`, `revert` — scope optional | Patch |
| `feat` — scope optional | Minor |
| Any type marked breaking (`feat!:`, `fix!:`) or a `BREAKING CHANGE:` footer | Major |
| Anything else (`docs`, `chore`, `ci`, `test`, `style`, `refactor`, …) | No bump |

When a push carries several commits, the highest bump wins. Only the subject decides
the type, and `BREAKING CHANGE:` counts only as a real footer at the start of a line —
mentioning the phrase in prose does not trigger a major bump. The decision lives in
[`scripts/next-version.sh`](scripts/next-version.sh), covered by `tests/next_version_spec.lua`.

- **Contributors:** give your pull request a Conventional Commit title (`feat(ui): …`,
  `fix: …`). Commits on feature branches and forks never bump anything.
- **Maintainers:** squash-merge, so the PR title becomes the commit subject on `main`.
  After a release, run `git pull` to fetch the bump commit and tag before your next change.
- **Branch protection:** the workflow pushes to `main` with `GITHUB_TOKEN`. If `main`
  requires pull requests or status checks, allow GitHub Actions to bypass those rules,
  or the bump push will be rejected and no release will be published.

### Options

| Flag | Effect |
| --- | --- |
| `--fonts-only` | Install just the Nerd Font |
| `--no-deps` | Skip system packages |
| `--no-link` | Do not touch `~/.config/nvim` |
| `-y`, `--yes` | Answer yes to everything |

On Windows the equivalents are `-FontsOnly`, `-NoDeps`, `-NoLink` and `-Yes`.

### Why downloading a font is not installing it

A font only exists for your applications once it lives in a directory the system scans
**and** the font index has been refreshed. Downloading a `.ttf` to your Downloads folder
does neither. Each platform differs:

| Platform | Where it goes | What registers it |
| --- | --- | --- |
| Linux | `~/.local/share/fonts` | `fc-cache -f` |
| macOS | `~/Library/Fonts` | Core Text scans it automatically |
| Windows | `%LOCALAPPDATA%\Microsoft\Windows\Fonts` | A registry entry under `HKCU` |
| WSL | **the Windows host** | See below |

> [!IMPORTANT]
> **WSL users:** your terminal is a *Windows* application, so Windows renders the glyphs.
> Installing the font inside your distro will not fix the boxes you see — it has to be
> installed on the Windows host. `install.sh` detects WSL and does both automatically.

---

## 🧠 Philosophy

> Prioritize signal. Suppress noise.

LazaroBox is not just a palette — it's a visual filtering layer for code.

- Reduced cognitive load via controlled contrast
- Semantic color grouping aligned with LSP scopes
- Minimal distractions, maximum readability
- Designed for long sessions in low-light environments

---

## 🎨 Palette

| Element    | Color     |
| ---------- | --------- |
| Background | `#191E28` |
| Surface    | `#1C212C` |
| Borders    | `#232A40` |
| Text       | `#F3F6F9` |
| Muted text | `#5C6170` |
| Cyan       | `#00FFFF` |
| Blue       | `#7FB4CA` |
| Purple     | `#B99BF2` |
| Mauve      | `#C99AD6` |
| Green      | `#B7CC85` |
| Yellow     | `#FFE066` |
| Gold       | `#E0C15A` |
| Red        | `#CB7C94` |
| Orange     | `#DEBA87` |

---

## 🧠 Concept

LazaroBox is built around a simple idea:

> Reduce noise. Highlight signal.

- Deep dark backgrounds
- Soft neon accents
- High contrast where it matters
- Minimal visual fatigue

Inspired by cyberpunk terminals and modern developer workflows.

---

## ⚙️ Using the colorscheme on its own

Prefer to keep your own config and only take the colours? Install LazaroBox as a plugin
instead of running the installer. It ships its own colorscheme, so no other theme plugin is needed.

### Using lazy.nvim

```lua
{
  "pichu2707/lazarobox-nvim",
  name = "lazarobox",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("lazarobox")
  end,
}
```

## Configuration

LazaroBox is a plain Lua colorscheme: `:colorscheme lazarobox` loads it.

- **Palette** — every colour lives in `lua/lazarobox/palette.lua`. Change a value there and the
  whole theme follows.
- **Highlight groups** — editor UI, syntax, Treesitter, LSP and diff groups are defined in
  `lua/lazarobox/theme.lua`.
- **Plugin integrations** — one module per plugin in `lua/lazarobox/integrations/`, enabled from
  `lua/lazarobox/integrations/init.lua`.

The background is solid by default, so the terminal decides how much of its own background shows
through Neovim (in WezTerm, `text_background_opacity`). For a fully transparent background, set
this before the colorscheme loads:

```lua
vim.g.lazarobox_transparent = true
```

## ⚡ Features

- Solid or fully transparent background (`vim.g.lazarobox_transparent`)
- Tuned for Treesitter + LSP highlights
- Balanced saturation (no retina burn)
- Functional color semantics (not decorative)
- Compatible with modern plugin ecosystems

---

## 📐 LaTeX and Mermaid

- **LaTeX**: full `.tex` documents with VimTeX, compiled by `tectonic`, with `texlab` for completion.
  Buffer-local maps live under `\l` (`\ll` compile, `\lv` view, `\le` errors, `\lw` compile on save).
- **Markdown**: formulas and `mermaid` blocks render inline in Kitty or Ghostty. Where the terminal
  cannot draw inline images, formulas are shown as text if `latex2text` is installed.
- **Mermaid files**: `K` previews a `.mmd` / `.mermaid` buffer.

All of it is optional: run `:checkhealth lazarobox` to see what is missing.
Full key list and Okular inverse search setup: [ATAJOS_EJECUTAR_CODIGO.md](ATAJOS_EJECUTAR_CODIGO.md).

---

## 🧩 Ecosystem

LazaroBox is designed as part of a cohesive terminal experience.

### 🖥️ Neovim

- LazaroBox.nvim (this repository)
- Optimized for Treesitter, LSP and modern workflows

### 🟧 WezTerm

To fully experience the intended visual environment, use the matching WezTerm configuration:

👉 [https://github.com/pichu2707/lazarobox-wezterm](https://github.com/pichu2707/lazarobox-wezterm)

Includes:

- Matching color palette
- Transparency tuning
- Font and rendering optimizations
- Terminal-level contrast control

---

## 🔗 Recommended Setup

For best results:

- Neovim → LazaroBox.nvim
- Terminal → WezTerm config
- Background → Transparent compositor

## This combination ensures consistent color rendering across the entire stack.

## 🧬 Design Notes

- Background layers (`base`, `mantle`, `crust`) are flattened to reduce visual fragmentation
- Accent colors are scoped by syntax role (functions, types, constants, etc.)
- High-frequency elements (diagnostics, hints) use controlled emphasis
- No random color noise — every token has intent

---

## 🙏 Acknowledgements

Inspired by the work of **Gentleman-Programming**,  
especially the Kanagawa Blur aesthetic and terminal-driven workflows.

## 👤 Author

Built by Javi Lázaro
🌐 https://www.javilazaro.es

## 📜 License

MIT
