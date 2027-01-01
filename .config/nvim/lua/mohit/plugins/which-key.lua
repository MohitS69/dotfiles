return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    triggers = {},
    win = {
      border = "rounded",
    },
    spec = {
      { "<leader>l", group = "LSP" },
      { "<leader>g", group = "Git / LazyGit" },
      { "<leader>d", group = "DiffBandit" },
    },
  },
}
