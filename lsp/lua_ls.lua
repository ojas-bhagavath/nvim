return {
	settings = {
		Lua = {
			codeLens = {
				enable = true,
			},

			completion = {
				callSnippet = "Replace",
			},

			diagnostics = {
				globals = { "vim", "Snacks" },
			},

			hint = {
				enable = true,
				semicolon = "Disable",
			},
		},
	},
}
