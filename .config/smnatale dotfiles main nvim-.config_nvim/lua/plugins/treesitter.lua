local languages = {
	"bash",
	"css",
	"dockerfile",
	"gitcommit",
	"go",
	"gomod",
	"gowork",
	"gosum",
	"godoc",
	"graphql",
	"html",
	"javascript",
	"jsdoc",
	"json",
	"json5",
	"lua",
	"luadoc",
	"luap",
	"markdown",
	"markdown_inline",
	"query",
	"ruby",
	"sql",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
})

-- `go doc` output, for custom/godoc.lua; not in nvim-treesitter's list.
-- TSUpdate reloads that list, so add it again each time.
local function add_godoc_parser()
	require("nvim-treesitter.parsers").godoc = {
		install_info = {
			url = "https://github.com/fredrikaverpil/tree-sitter-godoc",
			revision = "d12a20fe9f9b4e9c604937d3e66193c33587b4fd",
			queries = "queries",
		},
	}
end
add_godoc_parser()
vim.api.nvim_create_autocmd("User", { pattern = "TSUpdate", callback = add_godoc_parser })

local installed = require("nvim-treesitter.config").get_installed()
local treesitter = require("nvim-treesitter")

treesitter.setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

treesitter.install(vim.iter(languages)
	:filter(function(language)
		return not vim.tbl_contains(installed, language)
	end)
	:totable())

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
	callback = function(args)
		-- no parser: keep vim's own indent for this filetype
		if pcall(vim.treesitter.start, args.buf) then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
