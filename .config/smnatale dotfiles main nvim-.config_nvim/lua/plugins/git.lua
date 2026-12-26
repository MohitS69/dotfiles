vim.pack.add({
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/CoreyKaylor/diffbandit.nvim" },
	{ src = "https://github.com/smnatale/remark.nvim" },
})

require("gitsigns").setup({
	current_line_blame = true,
})

require("remark").setup({
	open = "current",
	github = {
		mode = "run",
		open = true,
	},
})

-- setup costs ~50ms, so run it on first use instead of at startup
local diffbandit_ready = false
vim.keymap.set("n", "<leader>db", function()
	if not diffbandit_ready then
		require("diffbandit").setup({
			git = {
				panel = {
					width = 30,
					view = "tree",
				},
			},
		})
		diffbandit_ready = true
	end
	vim.cmd("DiffBanditCommitPanel")
end, { silent = true })

vim.keymap.set("n", "<leader>rc", ":RemarkComment<cr>", { silent = true })
vim.keymap.set("v", "rc", ":'<,'>RemarkComment<cr>", { silent = true })
vim.keymap.set("n", "<leader>rd", ":RemarkDone<cr>", { silent = true })
