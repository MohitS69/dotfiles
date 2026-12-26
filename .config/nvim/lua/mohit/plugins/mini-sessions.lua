local function percent_encode(str)
	return (str:gsub("([/\\:*?\"'<>+ |%.%%])", function(c)
		return string.format("%%%02X", string.byte(c))
	end))
end

local function percent_decode(str)
	return (str:gsub("%%(%x%x)", function(hex)
		return string.char(tonumber(hex, 16))
	end))
end

local function session_name()
	return percent_encode(vim.fn.getcwd()) .. ".vim"
end

local function decode_session(name)
	local decoded = percent_decode(name:gsub("%.vim$", ""))
	local home = vim.env.HOME
	if home and decoded:sub(1, #home) == home then
		decoded = "~" .. decoded:sub(#home + 1)
	end
	return decoded
end

local sync_shell_cwd = false

local function open_sessions_picker(sync_cwd)
	if not pcall(function()
		require("lazy").load({ plugins = { "telescope.nvim" } })
	end) then
		return
	end

	local mini_sessions = require("mini.sessions")
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")

	local sessions = {}
	for name, info in pairs(mini_sessions.detected) do
		table.insert(sessions, {
			name = name,
			display = decode_session(name),
			modify_time = info.modify_time or 0,
		})
	end
	table.sort(sessions, function(a, b)
		return a.modify_time > b.modify_time
	end)

	if #sessions == 0 then
		vim.notify("No sessions found", vim.log.levels.INFO)
		return
	end

	pickers
		.new({}, {
			prompt_title = sync_cwd and "Sessions  (<CR> open + cd on exit, <C-d> delete)" or "Sessions  (<CR> open, <C-d> delete)",
			finder = finders.new_table({
				results = sessions,
				entry_maker = function(entry)
					return {
						value = entry.name,
						display = entry.display,
						ordinal = entry.display,
					}
				end,
			}),
			sorter = conf.generic_sorter({}),
			layout_strategy = "horizontal",
			layout_config = {
				width = 0.5,
				height = 12,
				prompt_position = "top",
			},
			border = true,
			borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
			scroll_strategy = "limit",
			previewer = false,
			attach_mappings = function(prompt_bufnr, map)
				local function selected_name()
					local selection = action_state.get_selected_entry()
					return selection and selection.value
				end

				local function open()
					local name = selected_name()
					if not name then
						return
					end
					actions.close(prompt_bufnr)
					vim.schedule(function()
						mini_sessions.read(name, { force = true, verbose = false })
						if sync_cwd then
							sync_shell_cwd = true
						end
					end)
				end

				local function delete()
					local name = selected_name()
					if not name then
						return
					end
					if vim.fn.confirm("Delete session " .. decode_session(name) .. "?", "&Yes\n&No", 2) ~= 1 then
						return
					end
					mini_sessions.delete(name, { force = true, verbose = false })
					actions.close(prompt_bufnr)
					vim.schedule(function()
						open_sessions_picker(sync_cwd)
					end)
				end

				map("i", "<CR>", open)
				map("n", "<CR>", open)
				map("i", "<C-d>", delete)
				map("n", "<C-d>", delete)
				return true
			end,
		})
		:find()
end

local function open_current_session()
	local mini_sessions = require("mini.sessions")
	local name = session_name()
	local file = vim.fs.joinpath(mini_sessions.config.directory, name)
	if vim.fn.filereadable(file) ~= 1 then
		vim.notify("No session found for current directory", vim.log.levels.WARN)
		return
	end
	mini_sessions.read(name, { force = true, verbose = false })
end

return {
	"nvim-mini/mini.sessions",
	version = false,
	config = function()
		local session_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "sessions")
		local mini_sessions = require("mini.sessions")

		mini_sessions.setup({
			directory = session_dir,
			file = "",
			autoread = false,
			autowrite = false,
			verbose = { read = false, write = false, delete = true },
		})

		vim.api.nvim_create_user_command("SessionCurrent", open_current_session, {
			desc = "Open session for current directory",
		})
		vim.api.nvim_create_user_command("Sessions", function()
			open_sessions_picker(false)
		end, { desc = "Open sessions picker" })
		vim.api.nvim_create_user_command("SessionsCwd", function()
			open_sessions_picker(true)
		end, { desc = "Open sessions picker and cd shell on exit" })
		vim.keymap.set("n", "<leader>s", open_current_session, { desc = "Open session for current directory" })
		vim.keymap.set("n", "<leader>sl", function()
			open_sessions_picker(false)
		end, { desc = "List sessions" })
		vim.keymap.set("n", "<leader>sO", function()
			open_sessions_picker(true)
		end, { desc = "List sessions and cd shell on exit" })

		local group = vim.api.nvim_create_augroup("UserMiniSessions", { clear = true })
		local path = vim.fs.joinpath(session_dir, session_name())

		vim.api.nvim_create_autocmd("VimEnter", {
			group = group,
			nested = true,
			callback = function()
				if vim.fn.argc(-1) > 0 then
					return
				end
				if vim.fn.filereadable(path) == 1 then
					mini_sessions.read(session_name(), { force = true, verbose = false })
				end
			end,
		})

		vim.api.nvim_create_autocmd("VimLeavePre", {
			group = group,
			nested = true,
			callback = function()
				local ft = vim.bo.filetype
				if ft == "gitcommit" or ft == "gitrebase" then
					return
				end
				if sync_shell_cwd then
					local cwd_file = vim.fs.joinpath(vim.fn.stdpath("state"), "shell-cwd")
					vim.fn.writefile({ vim.fn.getcwd() }, cwd_file)
				end
				local has_file = false
				for _, buf in ipairs(vim.api.nvim_list_bufs()) do
					if
						vim.api.nvim_buf_is_valid(buf)
						and vim.bo[buf].buflisted
						and vim.api.nvim_buf_get_name(buf) ~= ""
						and vim.bo[buf].filetype ~= "alpha"
					then
						has_file = true
						break
					end
				end
				if not has_file then
					return
				end
				mini_sessions.write(session_name(), { force = true, verbose = false })
			end,
		})
	end,
}
