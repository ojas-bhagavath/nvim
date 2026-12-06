vim.pack.add({
	"https://github.com/romus204/tree-sitter-manager.nvim",
})

require("tree-sitter-manager").setup({
	ensure_installed = {
		"bash",
		"beancount",
		"css",
		"gitignore",
		"html",
		"javascript",
		"json5",
		"ledger",
		"lua",
		"luadoc",
		"markdown",
		"markdown_inline",
		"python",
		"regex",
		"scss",
		"toml",
		"typst",
		"vim",
		"vimdoc",
		"yaml",
	},

	auto_install = true,

	highlight = true,

	border = "rounded",
})

vim.keymap.set("n", "<leader>up", "<cmd>TSManager<cr>", {
	desc = "tree-sitter-manager",
})
