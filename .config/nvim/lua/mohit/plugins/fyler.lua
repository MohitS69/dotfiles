return {
	"FylerOrg/fyler.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		auto_confirm_simple_mutation = false,
		kind = "replace",
		kind_presets = {
			floating = {
				border = "rounded",
			},
		},
		extensions = {
			git = { enabled = true },
		},
		integrations = {
			icon = "nvim_web_devicons",
		},
		ui = {
			indent_guides = true,
		},
		use_as_default_explorer = false,
		mappings = {
			n = {
				["<C-t>"] = {
					action = "select",
					args = { tabedit = true },
					desc = "Open in new tab",
				},
				["|"] = {
					action = "select",
					args = { vsplit = true },
					desc = "Open in vertical split",
				},
				["-"] = {
					action = "select",
					args = { split = true },
					desc = "Open in horizontal split",
				},
				["^"] = {
					action = "visit",
					args = { parent = true },
					desc = "Go to parent directory",
				},
				["<BS>"] = {
					action = "shrink",
					args = { parent = true },
					desc = "Collapse parent directory",
				},
			},
		},
	},
}
