local function current_session_name()
	local session = vim.v.this_session
	if session == nil or session == "" then
		return ""
	end
	local name = vim.fn.fnamemodify(session, ":t:r")
	name = name:gsub("%%(%x%x)", function(hex)
		return string.char(tonumber(hex, 16))
	end)
	return vim.fn.fnamemodify(name, ":t")
end

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count
		lualine.setup({
			options = {
				globalstatus = true,
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_x = {
					{ lazy_status.updates, cond = lazy_status.has_updates },
					{ "fileformat" },
				},
				lualine_c = { current_session_name },
			},
		})
	end,
}
