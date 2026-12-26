vim.o.mouse = ""
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.updatetime = 200
vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true
vim.o.number = true
vim.o.relativenumber = true

vim.o.pumheight = 10
vim.o.winborder = "rounded"
vim.o.pumborder = vim.o.winborder
vim.o.showmode = false

vim.o.cursorline = true
vim.o.signcolumn = "yes"
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.scrolloff = 8
vim.o.scrolloffpad = 1

vim.o.splitbelow = true
vim.o.splitright = true

vim.o.foldmethod = "expr"
vim.o.foldexpr = vim.treesitter.foldexpr
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99

vim.o.wrap = false
vim.o.breakindent = true
vim.o.fillchars = { eob = " " }

require("vim._core.ui2").enable({})
vim.o.cmdheight = 0
