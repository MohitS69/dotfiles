return {
	filetypes = { "go", "gomod", "gowork", "gotmpl" },
	settings = {
		gopls = {
			staticcheck = true,
			usePlaceholders = true,
			analyses = { shadow = true },
		},
	},
}
