# Neovim Configuration

Personal Neovim config using `lazy.nvim`, LSP (Mason + nvim-lspconfig), blink.cmp,
Telescope, nvim-treesitter (new rewrite), Trouble, neotest, conform.nvim, mini.nvim
modules, fyler, lazygit.nvim, diffbandit.nvim and which-key.

All keymaps live in a single file: [`lua/mohit/core/keymaps.lua`](lua/mohit/core/keymaps.lua).

Press `<leader>w` to open the which-key keymap menu.

## OS dependencies

These are system-level tools that Mason / lazy.nvim cannot install for you.
Make sure they are on your `PATH` before starting Neovim.

| Dependency | Needed for |
| --- | --- |
| **Neovim >= 0.11** (tested on 0.13 nightly) | Editor and APIs used by the config (`vim.lsp.enable`, `vim.diagnostic.jump`, etc.) |
| **git**, **curl**, **tar**, **unzip** | `lazy.nvim` plugin downloads and Mason package installs |
| **C/C++ compiler** (`gcc` or `clang`) and **make** | Building `telescope-fzf-native.nvim` (`make`) and compiling nvim-treesitter parsers |
| **tree-sitter CLI >= 0.26.1** | `nvim-treesitter` parser installation/updates (install the CLI binary, **not** the outdated npm package) |
| **ripgrep** (`rg`) | Telescope `live_grep` / `grep_string` (`<leader>fs`, `<leader>fc`) |
| **fd** | Faster Telescope `find_files` (`<leader>ff`); falls back to `find` if missing |
| **fzf** | Optional shell fuzzy finder; Telescope's fuzzy sorter itself is the compiled `telescope-fzf-native` (needs compiler + make) |
| **Node.js** (>= 18) + npm | Running the Mason-installed `prettier` formatter (used by `<leader>f`) |
| **Go** (`go`, includes `gofmt`) | Formatting Go files and Go LSP/test workflow |
| **lazygit** (>= 0.64) | Git TUI opened from Neovim via `lazygit.nvim` (`<leader>gg`); `.config/lazygit/config.yml` also wires DiffBandit as a diff renderer |
| **diffbandit launcher** | Symlink `diffbandit.nvim`'s `bin/diffbandit` to `~/.local/bin/diffbandit` and `~/.local/bin/git-diffbandit`; needed for the lazygit `diffbandit pager` / `diffbandit ext-diff` renderers and the standalone `diffbandit` launcher |
| **neovim-remote** (`nvr`, optional) | Lets lazygit open commit message editors inside the current Neovim instance when `lazygit.nvim` uses it |
| **Kitty graphics terminal** (optional) | Kitty, Ghostty or Rex for DiffBandit bezier connectors and visual image diffs (Neovim 0.12+; inside tmux 3.3+ needs `allow-passthrough on`) |
| **GitHub CLI** (`gh`, optional) | DiffBandit GitHub PR browser and review workflow (`:DiffBandit pr`) |
| **jj / hg** (optional) | DiffBandit Jujutsu and Mercurial backends |
| **ImageMagick / ffmpeg** (`magick`, `ffmpeg`, optional) | DiffBandit fallback image decoding for formats beyond built-in PNG/BMP |
| **Nerd Font** (e.g. Symbols Nerd Font) | Icons in devicons, lualine, blink.cmp, which-key, neotest, etc. |
| **Clipboard tool** (optional) | `xclip` / `xsel` (X11) or `wl-clipboard` (Wayland) if you use `"+y` clipboard mappings |

> If Node.js is installed through `nvm`, make sure Neovim is launched from a shell
> where `node` is on `PATH`; otherwise `prettier` will not be able to run.

### Install examples

**Debian / Ubuntu**

```bash
sudo apt install build-essential git curl tar unzip ripgrep fd-find fzf nodejs npm golang-go
# lazygit: install from GitHub releases or `go install github.com/jesseduffield/lazygit@latest`
# tree-sitter CLI: install a prebuilt binary or:
cargo install --locked tree-sitter-cli
```

**Arch Linux**

```bash
sudo pacman -S base-devel git curl tar unzip ripgrep fd fzf nodejs npm go tree-sitter lazygit
```

**Fedora**

```bash
sudo dnf install gcc gcc-c++ make git curl tar unzip ripgrep fd-find fzf nodejs npm golang tree-sitter-cli lazygit
```

**macOS (Homebrew)**

```bash
brew install neovim git ripgrep fd fzf node go tree-sitter lazygit
# make and C compiler come from Xcode Command Line Tools:
xcode-select --install
```

`tree-sitter` CLI can also be downloaded from the
[tree-sitter releases](https://github.com/tree-sitter/tree-sitter/releases) page
and placed in `~/.local/bin` (make sure `~/.local/bin` is on `PATH`).

### DiffBandit launcher

For the lazygit DiffBandit renderers and standalone CLI, link the launcher from
the plugin directory:

```bash
ln -sf ~/.local/share/nvim/lazy/diffbandit.nvim/bin/diffbandit ~/.local/bin/diffbandit
ln -sf ~/.local/share/nvim/lazy/diffbandit.nvim/bin/diffbandit ~/.local/bin/git-diffbandit
```

Make sure `~/.local/bin` is on your `PATH`. The optional native DiffBandit core
is installed automatically by the plugin's `build` step; it falls back to pure
Lua if unavailable.

The rest of the language tooling (LSP servers, `prettier`, `stylua`) is installed
automatically by Mason when Neovim starts.
