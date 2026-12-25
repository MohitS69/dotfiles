# Taste
- Prefers a single consistent color theme (Solarized Osaka) across all terminal and editor tooling (kitty, herdr, Neovim, lazygit, lazydocker, etc.) rather than per-tool themes. Confidence: 0.75
- Keeps keybindings consistent across overlapping terminal tools (e.g. same prefix and split/focus/switch keys in tmux and herdr) so muscle memory transfers, while leaving existing custom bindings intact; expects them to behave the same way, not just match on paper (e.g. tmux's new-window key should create a tab immediately rather than open an interactive prompt). Confidence: 0.65
- Wants config for every new tool managed as a folder/file in the dotfiles repo's `.config/` directory (linked into `~/.config/`), rather than created ad hoc in the home directory. Confidence: 0.65
- Prefers `nvim-tree/nvim-web-devicons` over `mini.icons` as the icon provider in Neovim plugins. Confidence: 0.6
- Prefers tracking the latest upstream version of a plugin (e.g. nvim-treesitter's new `main` rewrite) and adapting his config to the new API, rather than pinning to a legacy branch or older commit for backward compatibility. Confidence: 0.8
- Wants a single-line shell prompt showing language icons/versions plus git branch and its status icons, with nothing right-aligned (no timestamp/clock segment). Confidence: 0.55
