return {
	settings = {
		yaml = {
			-- turn off the built-in store so SchemaStore.nvim is the only source
			schemaStore = { enable = false, url = "" },
			schemas = require("schemastore").yaml.schemas(),
		},
	},
}
