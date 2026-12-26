vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/refractalize/oil-git-status.nvim" },
})

-- oil.nvim and oil-git-status.nvim still call the old name, which nightly warns about.
-- Remove once both use vim.uri.to_fname.
vim.uri_to_fname = vim.uri.to_fname

require("oil").setup({
	win_options = {
		signcolumn = "yes:2",
	},
	view_options = {
		show_hidden = true,
	},
	watch_for_changes = true,
	use_default_keymaps = false,
	keymaps = {
		["<CR>"] = "actions.select",
	},
})
require("oil-git-status").setup({
	show_ignored = false,
})

vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { silent = true })
