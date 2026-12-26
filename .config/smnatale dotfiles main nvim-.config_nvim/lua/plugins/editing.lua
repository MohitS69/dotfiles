-- mini.nvim is added in plugins/ui.lua, which loads first

local ai = require("mini.ai")
ai.setup({
	custom_textobjects = {
		f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
		c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
	},
})

require("mini.align").setup()

require("mini.pairs").setup()

require("mini.surround").setup()

require("mini.jump").setup()

require("mini.splitjoin").setup({
	mappings = {
		toggle = "<leader>m",
	},
})
