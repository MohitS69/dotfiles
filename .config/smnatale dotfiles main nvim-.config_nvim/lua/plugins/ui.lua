vim.pack.add({
	{ src = "https://github.com/j-hui/fidget.nvim" },
	-- needs ui2, enabled in config/options.lua
	{ src = "https://github.com/rachartier/tiny-cmdline.nvim" },
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
})

require("fidget").setup({})

require("mini.pick").setup({
	options = {
		content_from_bottom = true,
	},
	window = {
		config = function()
			return { height = math.floor(0.4 * vim.o.lines) }
		end,
	},
})
vim.keymap.set("n", "<leader>sh", function()
	MiniPick.builtin.help()
end, { desc = "Search help" })

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require("mini.indentscope").setup({
	symbol = "│",
	draw = {
		animation = require("mini.indentscope").gen_animation.none(),
	},
})

local hipatterns = require("mini.hipatterns")
hipatterns.setup({
	highlighters = {
		hex_color = hipatterns.gen_highlighter.hex_color(),
		fixme = { pattern = "FIXME", group = "MiniHipatternsFixme" },
		hack = { pattern = "HACK", group = "MiniHipatternsHack" },
		todo = { pattern = "TODO", group = "MiniHipatternsTodo" },
		note = { pattern = "NOTE", group = "MiniHipatternsNote" },
	},
})
