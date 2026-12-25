return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		dependencies = {
			"windwp/nvim-ts-autotag",
		},
		config = function()
			local install_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "site")
			local treesitter = require("nvim-treesitter")
			local parsers = {
				"json",
				"javascript",
				"typescript",
				"tsx",
				"yaml",
				"html",
				"css",
				"bash",
				"lua",
				"vim",
				"dockerfile",
				"gitignore",
				"go",
			}

			treesitter.setup({
				install_dir = install_dir,
			})
			treesitter.install(parsers)

			require("nvim-ts-autotag").setup({})
			require("ts_context_commentstring").setup({})

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
				callback = function(args)
					local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
					if not (ok and parser) then
						return
					end
					vim.treesitter.start(args.buf)
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
}
