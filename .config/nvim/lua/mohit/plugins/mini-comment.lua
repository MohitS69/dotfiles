return {
	"nvim-mini/mini.comment",
	version = false,
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
	config = function()
		require("mini.comment").setup({
			options = {
				custom_commentstring = function()
					return require("ts_context_commentstring.internal").calculate_commentstring() or vim.bo.commentstring
				end,
			},
			mappings = {
				comment = "gc",
				comment_line = "<leader>/",
				comment_visual = "<leader>/",
				textobject = "gc",
			},
		})
	end,
}
