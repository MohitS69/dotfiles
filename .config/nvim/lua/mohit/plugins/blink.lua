return {
	"saghen/blink.cmp",
	version = "1.*",
	lazy = false,
	dependencies = { "rafamadriz/friendly-snippets" },
	opts = {
		signature = {
			enabled = true,
		},
		keymap = {
			preset = "default",
			["<C-j>"] = { "select_next", "fallback" },
			["<C-k>"] = { "select_prev", "fallback" },
			["<CR>"] = { "select_and_accept", "fallback" },
			["<Tab>"] = {
				function(cmp)
					if cmp.snippet_active() then
						return cmp.accept()
					end
				end,
				"select_and_accept",
				"snippet_forward",
				"fallback",
			},
			["<S-Tab>"] = { "snippet_backward", "fallback" },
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
		appearance = {
			kind_icons = {
				Array = "",
				Boolean = "",
				Class = "",
				Color = "",
				Constant = "",
				Constructor = "",
				Enum = "",
				EnumMember = "",
				Event = "",
				Field = "",
				File = "",
				Folder = "󰉋",
				Function = "",
				Interface = "",
				Key = "",
				Keyword = "",
				Method = "",
				Module = "",
				Namespace = "",
				Null = "󰟢",
				Number = "",
				Object = "",
				Operator = "",
				Package = "",
				Property = "",
				Reference = "",
				Snippet = "",
				String = "",
				Struct = "",
				Text = "",
				TypeParameter = "",
				Unit = "",
				Value = "",
				Variable = "",
			},
		},
	},
	config = function(_, opts)
		require("blink.cmp").setup(opts)

		local function set_highlights()
			vim.api.nvim_set_hl(0, "BlinkCmpMenu", { fg = "#839395", bg = "#001419" })
			vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { fg = "#063540", bg = "#001419" })
		end

		set_highlights()
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("UserBlinkHighlights", { clear = true }),
			callback = set_highlights,
		})
	end,
}
