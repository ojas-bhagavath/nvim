vim.pack.add({
	"https://github.com/nvim-mini/mini.ai",
	"https://github.com/nvim-mini/mini.bracketed",
	"https://github.com/nvim-mini/mini.diff",
	"https://github.com/nvim-mini/mini.hipatterns",
	"https://github.com/nvim-mini/mini.icons",
	"https://github.com/nvim-mini/mini.move",
	"https://github.com/nvim-mini/mini.operators",
	"https://github.com/nvim-mini/mini.pairs",
	"https://github.com/nvim-mini/mini.splitjoin",
})

require("mini.ai").setup({
	search_method = "cover_or_next",
})

require("mini.bracketed").setup({})

require("mini.diff").setup({
	view = {
		style = "sign",

		signs = {
			add = "┃",
			change = "┃",
			delete = "┃",
		},
	},
})

require("mini.hipatterns").setup({
	highlighters = {
		hex_color = require("mini.hipatterns").gen_highlighter.hex_color(),

		fixme = {
			pattern = "FIXME",
			group = "MiniHipatternsFixme",
		},

		hack = {
			pattern = "HACK",
			group = "MiniHipatternsHack",
		},

		todo = {
			pattern = "TODO",
			group = "MiniHipatternsTodo",
		},

		note = {
			pattern = "NOTE",
			group = "MiniHipatternsNote",
		},
	},
})

vim.keymap.set("n", "<leader>oC", "<cmd>lua MiniHipatterns.toggle()<CR>", {
	desc = "Toggle MiniHipatterns",
})

require("mini.icons").setup({
	style = "glyph",
})

package.preload["nvim-web-devicons"] = function()
	require("mini.icons").mock_nvim_web_devicons()
	return package.loaded["nvim-web-devicons"]
end

require("mini.move").setup({
	mappings = {
		left = "<S-h>",
		right = "<S-l>",
		down = "<S-j>",
		up = "<S-k>",

		line_left = "<C-S-h>",
		line_right = "<C-S-l>",
		line_down = "<C-S-j>",
		line_up = "<C-S-k>",
	},
})

require("mini.operators").setup({})

require("mini.pairs").setup({})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "tex", "markdown", "typst", "typ" },
	callback = function()
		MiniPairs.map_buf(0, "i", "$", {
			action = "closeopen",
			pair = "$$",
		})
	end,
})

require("mini.splitjoin").setup({})

vim.keymap.set("n", "gS", "<cmd>lua MiniSplitjoin.toggle()<CR>", {
	desc = "Toggle Splitjoin",
})
