return {
    "nvim-lua/plenary.nvim", -- lua functions that many plugins use
    {
        "christoomey/vim-tmux-navigator",
        lazy = false,
        init = function()
            vim.g.tmux_navigator_no_mappings = 1
        end,
        config = function()
            dofile(vim.fn.expand("~/src/vim-herdr-navigation/editor/nvim.lua"))
        end,
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        enabled = true,
        opts = {scope = {enabled = false}, indent = {char = '▏'}}
    },
    'famiu/bufdelete.nvim'
}
