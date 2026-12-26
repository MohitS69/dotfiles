vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("*") },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
})

require("blink.cmp").setup({
	signature = {
		enabled = true,
	},
	keymap = {
		preset = "super-tab",
	},
	fuzzy = {
		implementation = "rust",
	},
	completion = {
		ghost_text = {
			enabled = false,
		},
		menu = {
			auto_show = true,
		},
		documentation = {
			auto_show = true,
		},
	},
	cmdline = {
		completion = { menu = { auto_show = true } },
	},
})
