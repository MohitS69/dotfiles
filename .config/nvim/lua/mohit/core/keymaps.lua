-- Central keymaps file: all keymaps grouped by plugin/feature.

-- Core / Leader ---------------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.api.nvim_set_keymap("", "<Space>", "<Nop>", { noremap = true, silent = true })

-- Window resizing
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { silent = true, desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { silent = true, desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize +2<CR>", { silent = true, desc = "Increase window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize -2<CR>", { silent = true, desc = "Decrease window width" })

-- Navigate buffers
vim.keymap.set("n", "<S-l>", ":bnext<CR>", { silent = true, desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })

-- Move text up and down
vim.keymap.set("n", "<A-j>", "<Esc>:m .+1<CR>==", { silent = true, desc = "Move line down" })
vim.keymap.set("n", "<A-k>", "<Esc>:m .-2<CR>==", { silent = true, desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m .+1<CR>==", { silent = true, desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m .-2<CR>==", { silent = true, desc = "Move selection up" })
vim.keymap.set("x", "<A-j>", ":move '>+1<CR>gv-gv", { silent = true, desc = "Move block down" })
vim.keymap.set("x", "<A-k>", ":move '<-2<CR>gv-gv", { silent = true, desc = "Move block up" })

-- Indent / visual
vim.keymap.set("v", "<", "<gv", { silent = true, desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { silent = true, desc = "Indent right and reselect" })
vim.keymap.set("v", "p", '"_dP', { silent = true, desc = "Paste without overwriting register" })
vim.keymap.set("x", "J", ":move '>+1<CR>gv=gv", { silent = true, desc = "Move block down" })
vim.keymap.set("x", "K", ":move '<-2<CR>gv=gv", { silent = true, desc = "Move block up" })
vim.keymap.set("x", "<leader>nh", ":move '<-2<CR>gv-gv", { silent = true, desc = "Move selection up" })

-- Keep cursor centered while navigating
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center cursor" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center cursor" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result and center cursor" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result and center cursor" })

-- Clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copy line to system clipboard" })

-- Search clearing
vim.keymap.set("n", "<leader>h", ":noh<CR>", { silent = true, desc = "Clear search highlight" })

-- Bufferline ----------------------------------------------------------------
vim.keymap.set("n", "<leader>bl", ":BufferLineCloseRight<CR>", { silent = true, desc = "Close buffers to the right" })
vim.keymap.set("n", "<leader>bh", ":BufferLineCloseLeft<CR>", { silent = true, desc = "Close buffers to the left" })
vim.keymap.set("n", "<leader>c", "<cmd>Bdelete<CR>", { silent = true, nowait = true, desc = "Delete buffer" })
vim.keymap.set("n", "<leader>bj", ":BufferLinePick<CR>", { silent = true, desc = "Pick buffer" })
vim.keymap.set("n", "<leader>be", ":BufferLinePickClose<CR>", { silent = true, desc = "Pick buffer to close" })

-- Fyler ---------------------------------------------------------------------
vim.keymap.set("n", "<leader>e", function()
  local fyler = require("fyler")
  if fyler.getcwd() then
    fyler.close()
  else
    fyler.open({ kind = "split_right" })
  end
end, { desc = "Toggle fyler tree" })
vim.keymap.set("n", "<leader>E", function()
  require("fyler").open({ kind = "floating" })
end, { desc = "Open fyler tree in float" })

-- Telescope -----------------------------------------------------------------
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
vim.keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
vim.keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
vim.keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })

-- Trouble -------------------------------------------------------------------
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer diagnostics (Trouble)" })
vim.keymap.set("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location list (Trouble)" })
vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix list (Trouble)" })
vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
vim.keymap.set("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", { desc = "LSP definitions / references (Trouble)" })

-- Sessions ------------------------------------------------------------------
vim.keymap.set("n", "<leader>s", "<cmd>SessionCurrent<CR>", { desc = "Open session for current directory" })
vim.keymap.set("n", "<leader>sl", "<cmd>Sessions<CR>", { desc = "List sessions" })
vim.keymap.set("n", "<leader>sO", "<cmd>SessionsCwd<CR>", { desc = "List sessions and cd shell on exit" })

-- Neotest -------------------------------------------------------------------
local function neotest()
  require("lazy").load({ plugins = { "neotest" } })
  return require("neotest")
end

vim.keymap.set("n", "<leader>tt", function() neotest().run.run() end, { desc = "Run nearest test" })
vim.keymap.set("n", "<leader>tT", function() neotest().run.run(vim.fn.expand("%")) end, { desc = "Run test file" })
vim.keymap.set("n", "<leader>ta", function() neotest().run.run(vim.fn.getcwd()) end, { desc = "Run all tests" })
vim.keymap.set("n", "<leader>tl", function() neotest().run.run_last() end, { desc = "Run last test" })
vim.keymap.set("n", "<leader>ts", function() neotest().summary.toggle() end, { desc = "Toggle test summary" })
vim.keymap.set("n", "<leader>to", function()
  neotest().output.open({ enter = true, auto_close = true })
end, { desc = "Show test output" })
vim.keymap.set("n", "<leader>tO", function() neotest().output_panel.toggle() end, { desc = "Toggle test output panel" })
vim.keymap.set("n", "<leader>tw", function() neotest().watch.toggle(vim.fn.expand("%")) end, { desc = "Toggle test watch" })
vim.keymap.set("n", "<leader>tS", function() neotest().run.stop() end, { desc = "Stop test" })

-- Formatting ----------------------------------------------------------------
vim.keymap.set({ "n", "v" }, "<leader>f", function()
  if not package.loaded["conform"] then
    require("lazy").load({ plugins = { "conform.nvim" } })
  end
  require("conform").format({
    lsp_format = "fallback",
    timeout_ms = 1000,
    async = false,
  })
end, { desc = "Format file or range (in visual mode)" })

-- LazyGit -------------------------------------------------------------------
vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })
vim.keymap.set("n", "<leader>gG", "<cmd>LazyGitCurrentFile<cr>", { desc = "LazyGit at current file's project root" })
vim.keymap.set("n", "<leader>gc", "<cmd>LazyGitConfig<cr>", { desc = "Open LazyGit config" })
vim.keymap.set("n", "<leader>gL", "<cmd>LazyGitFilter<cr>", { desc = "LazyGit project commits" })
vim.keymap.set("n", "<leader>gF", "<cmd>LazyGitFilterCurrentFile<cr>", { desc = "LazyGit buffer commits" })

-- DiffBandit ----------------------------------------------------------------
vim.keymap.set("n", "<leader>dg", "<cmd>DiffBandit git<cr>", { desc = "DiffBandit: Git changes" })
vim.keymap.set("n", "<leader>dc", "<cmd>DiffBandit current<cr>", { desc = "DiffBandit: Current file diff" })
vim.keymap.set("n", "<leader>do", "<cmd>DiffBandit orig<cr>", { desc = "DiffBandit: Buffer vs disk" })
vim.keymap.set("n", "<leader>dm", "<cmd>DiffBandit menu<cr>", { desc = "DiffBandit: Git menu" })
vim.keymap.set("n", "<leader>dC", "<cmd>DiffBandit commit<cr>", { desc = "DiffBandit: Commit panel" })
vim.keymap.set("n", "<leader>dL", "<cmd>DiffBandit log<cr>", { desc = "DiffBandit: Commit log" })
vim.keymap.set("n", "<leader>dB", "<cmd>DiffBandit branches<cr>", { desc = "DiffBandit: Branches" })
vim.keymap.set("n", "<leader>dS", "<cmd>DiffBandit stashes<cr>", { desc = "DiffBandit: Stashes" })
vim.keymap.set("n", "<leader>dR", "<cmd>DiffBandit reflog<cr>", { desc = "DiffBandit: Reflog" })

-- Which-key -----------------------------------------------------------------
vim.keymap.set("n", "<leader>w", function()
  require("lazy").load({ plugins = { "which-key.nvim" } })
  require("which-key").show({ keys = "<leader>", global = true })
end, { desc = "Show keymaps (which-key)" })

-- LSP -----------------------------------------------------------------------
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(ev)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
    end

    local function trouble(kind)
      return "<cmd>Trouble lsp_" .. kind .. " toggle focus=true<CR>"
    end

    -- Direct shortcuts
    map("n", "gd", trouble("definitions"), "Go to definition")
    map("n", "gD", trouble("declarations"), "Go to declaration")
    map("n", "gR", trouble("references"), "Show references")
    map("n", "gi", trouble("implementations"), "Go to implementation")
    map("n", "gt", trouble("type_definitions"), "Go to type definition")
    map("n", "K", vim.lsp.buf.hover, "Show hover documentation")
    map("n", "[d", function()
      vim.diagnostic.jump({ count = -1 })
    end, "Previous diagnostic")
    map("n", "]d", function()
      vim.diagnostic.jump({ count = 1 })
    end, "Next diagnostic")

    -- <leader>l LSP section
    map("n", "<leader>ld", trouble("definitions"), "Go to definition (gd)")
    map("n", "<leader>lD", trouble("declarations"), "Go to declaration (gD)")
    map("n", "<leader>lr", trouble("references"), "Show references (gR)")
    map("n", "<leader>li", trouble("implementations"), "Go to implementation (gi)")
    map("n", "<leader>lt", trouble("type_definitions"), "Go to type definition (gt)")
    map("n", "<leader>lh", vim.lsp.buf.hover, "Show hover documentation (K)")
    map({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, "Code actions")
    map("n", "<leader>ln", vim.lsp.buf.rename, "Rename symbol")
    map("n", "<leader>le", vim.diagnostic.open_float, "Show line diagnostics")
    map("n", "<leader>lE", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", "Show buffer diagnostics")
    map("n", "<leader>l[", function()
      vim.diagnostic.jump({ count = -1 })
    end, "Previous diagnostic ([d)")
    map("n", "<leader>l]", function()
      vim.diagnostic.jump({ count = 1 })
    end, "Next diagnostic (]d)")
    map("n", "<leader>lR", ":LspRestart<CR>", "Restart LSP")
  end,
})
