vim.pack.add({
	"https://github.com/folke/persistence.nvim",
})

require("persistence").setup({
	dir = vim.fn.stdpath("state") .. "/sessions/",

	options = {
		"buffers",
		"curdir",
		"folds",
		"globals",
		"help",
		"skiprtp",
		"tabpages",
		"winsize",
	},

	pre_save = nil,

	save_empty = false,
})
