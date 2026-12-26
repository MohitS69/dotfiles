-- Listing packages and symbols is slow, so the stdlib list is saved to a file per Go version,
-- and the module's packages are fetched in the background when a Go file opens.
-- stdsym adds stdlib symbols: go install github.com/lotusirous/gostdsym/stdsym@latest
local jobs, module_items = {}, {}
local std, std_items

local function fetch(key, cmd, cwd, on_lines)
	jobs[key] = jobs[key]
		or vim.system(cmd, { text = true, cwd = cwd }, function(res)
			jobs[key] = nil
			if res.code == 0 then
				on_lines(vim.split(res.stdout, "\n", { trimempty = true }))
			end
		end)
	return jobs[key]
end

-- the stdlib list depends on the Go version and on whether stdsym is installed
local function std_source()
	if not std then
		local version = vim.trim(vim.system({ "go", "env", "GOVERSION" }, { text = true }):wait().stdout)
		local cmd = vim.fn.executable("stdsym") == 1 and { "stdsym" } or { "go", "list", "std" }
		std = { cmd = cmd, file = string.format("%s/godoc-std-%s-%s.txt", vim.fn.stdpath("cache"), version, cmd[1]) }
	end
	return std
end

-- `go list -e all` includes the module's dependencies
local function fetch_module(dir)
	return fetch(dir, { "go", "list", "-e", "all" }, dir, function(lines)
		module_items[dir] = lines
	end)
end

local function ensure(dir)
	local pending = {}
	if not std_items then
		local src = std_source()
		if vim.fn.filereadable(src.file) == 1 then
			std_items = vim.fn.readfile(src.file)
		else
			table.insert(
				pending,
				fetch(src.file, src.cmd, nil, function(lines)
					std_items = lines
					vim.schedule(function()
						vim.fn.writefile(lines, src.file)
					end)
				end)
			)
		end
	end
	if dir and not module_items[dir] then
		table.insert(pending, fetch_module(dir))
	end
	return pending
end

local group = vim.api.nvim_create_augroup("godoc_prefetch", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	desc = "Prefetch Go doc picker items",
	group = group,
	pattern = "go",
	callback = function(args)
		ensure(vim.fs.root(args.buf, "go.mod"))
	end,
})
vim.api.nvim_create_autocmd("BufWritePost", {
	desc = "Refresh Go doc module packages",
	group = group,
	pattern = "go.mod",
	callback = function(args)
		fetch_module(vim.fs.dirname(vim.api.nvim_buf_get_name(args.buf)))
	end,
})

local function get_items()
	local dir = vim.fs.root(0, "go.mod") or vim.fs.root(vim.fn.getcwd(), "go.mod")
	for _, job in ipairs(ensure(dir)) do
		job:wait()
	end
	return vim.list_extend(vim.list_extend({}, std_items or {}), dir and module_items[dir] or {})
end

local function render(buf, item)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.systemlist({ "go", "doc", item }))
	vim.bo[buf].filetype = "godoc"
end

local function show(item)
	local buf = vim.api.nvim_create_buf(false, true)
	render(buf, item)
	vim.bo[buf].modifiable = false
	vim.cmd.split()
	vim.api.nvim_win_set_buf(0, buf)
	vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf })
end

local function pick()
	MiniPick.start({
		source = {
			name = "Go docs",
			items = get_items,
			preview = render,
			choose = function(item)
				vim.schedule(function()
					show(item)
				end)
			end,
		},
	})
end

vim.api.nvim_create_user_command("GoDoc", function(args)
	if args.args == "" then
		pick()
	else
		show(args.args)
	end
end, {
	nargs = "?",
	desc = "Show Go docs, or pick a package or symbol",
	complete = function(lead)
		return vim.tbl_filter(function(item)
			return vim.startswith(item, lead)
		end, get_items())
	end,
})

vim.keymap.set("n", "<leader>sd", pick, { desc = "Search Go docs" })
