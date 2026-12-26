return {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "vim" },
			},
			hint = { enable = true },
			workspace = {
				library = { vim.env.VIMRUNTIME },
			},
		},
	},
}
