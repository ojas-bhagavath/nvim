vim.pack.add({
	"https://github.com/folke/tokyonight.nvim",
})

require("tokyonight").setup({
	style = "moon",
})

vim.cmd.colorscheme("tokyonight-moon")
