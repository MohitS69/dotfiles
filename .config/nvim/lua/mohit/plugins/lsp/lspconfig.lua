return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ "antosha417/nvim-lsp-file-operations", config = true },
		"artemave/workspace-diagnostics.nvim",
	},
	config = function()
		vim.lsp.config("*", {
			on_attach = function(client, bufnr)
				if client:supports_method("workspace/diagnostic", bufnr) then
					vim.lsp.buf.workspace_diagnostics({ client_id = client.id })
				else
					require("workspace-diagnostics").populate_workspace_diagnostics(client, bufnr)
				end
			end,
		})

		vim.lsp.enable({
			"lua_ls",
			"gopls",
			"ts_ls",
			"html",
			"cssls",
			"tailwindcss",
			"emmet_ls",
			"yamlls",
		})

		vim.diagnostic.config({
			virtual_text = true,
			underline = true,
			update_in_insert = false,
			severity_sort = true,
			jump = {
				on_jump = function()
					vim.diagnostic.open_float()
				end,
			},
			float = {
				border = "rounded",
				source = true,
			},
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = "󰅚 ",
					[vim.diagnostic.severity.WARN] = "󰀪 ",
					[vim.diagnostic.severity.INFO] = "󰋽 ",
					[vim.diagnostic.severity.HINT] = "󰌶 ",
				},
				numhl = {
					[vim.diagnostic.severity.ERROR] = "ErrorMsg",
					[vim.diagnostic.severity.WARN] = "WarningMsg",
				},
			},
		})
	end,
}
