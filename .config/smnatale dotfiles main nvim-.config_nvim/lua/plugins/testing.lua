vim.pack.add({
	{ src = "https://github.com/nvim-neotest/neotest" },
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
	-- neotest-golang uses plenary to find files
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/fredrikaverpil/neotest-golang", version = vim.version.range("*") },
	{ src = "https://github.com/nvim-neotest/neotest-jest" },
})

-- setup costs ~70ms, so run it on first use instead of at startup
local neotest_ready = false
local function neotest()
	if not neotest_ready then
		require("neotest").setup({
			adapters = {
				-- gotestsum writes JSON to a file, which avoids broken `go test -json` stdout
				require("neotest-golang")({ runner = "gotestsum" }),
				require("neotest-jest")({}),
			},
		})
		neotest_ready = true
	end
	return require("neotest")
end

vim.keymap.set("n", "<leader>tr", function()
	neotest().run.run()
end, { desc = "Run nearest test" })
vim.keymap.set("n", "<leader>tf", function()
	neotest().run.run(vim.fn.expand("%"))
end, { desc = "Run tests in file" })
vim.keymap.set("n", "<leader>tl", function()
	neotest().run.run_last()
end, { desc = "Run last test" })
vim.keymap.set("n", "<leader>ts", function()
	neotest().summary.toggle()
end, { desc = "Toggle test summary" })
vim.keymap.set("n", "<leader>to", function()
	neotest().output.open({ enter = true })
end, { desc = "Open test output" })
