vim.pack.add({
	"https://github.com/L3MON4D3/LuaSnip",
})

local luasnip = require("luasnip")
local types = require("luasnip.util.types")
local extras = require("luasnip.extras")

luasnip.setup({
	link_children = true,

	update_events = {
		"TextChanged",
		"TextChangedI",
		"InsertLeave",
	},

	enable_autosnippets = true,

	ext_opts = {
		[types.choiceNode] = {
			active = {
				virt_text = {
					{ "●", "Boolean" },
				},
			},
		},
	},

	snip_env = {
		s = luasnip.snippet,
		sn = luasnip.snippet_node,
		isn = luasnip.indent_snippet_node,

		t = luasnip.text_node,
		i = luasnip.insert_node,
		f = luasnip.function_node,
		c = luasnip.choice_node,
		d = luasnip.dynamic_node,
		r = luasnip.restore_node,

		events = require("luasnip.util.events"),
		ai = require("luasnip.nodes.absolute_indexer"),

		l = extras.lambda,
		rep = extras.rep,
		p = extras.partial,
		m = extras.match,
		n = extras.nonempty,
		dl = extras.dynamic_lambda,

		fmt = require("luasnip.extras.fmt").fmt,
		fmta = require("luasnip.extras.fmt").fmta,

		conds = require("luasnip.extras.expand_conditions"),

		postfix = require("luasnip.extras.postfix").postfix,

		types = types,

		parse = require("luasnip.util.parser").parse_snippet,

		ms = luasnip.multi_snippet,

		k = require("luasnip.nodes.key_indexer").new_key,

		in_mathzone = function()
			local ft = vim.bo.filetype

			if ft == "typst" then
				local node = vim.treesitter.get_node()

				while node do
					if node:type() == "math" then
						return true
					end

					node = node:parent()
				end

				return false
			else
				return vim.fn["vimtex#syntax#in_mathzone"]() == 1
			end
		end,

		in_textzone = function()
			local ft = vim.bo.filetype

			if ft == "typst" then
				local node = vim.treesitter.get_node()

				while node do
					if node:type() == "math" then
						return false
					end

					node = node:parent()
				end

				return true
			else
				return vim.fn["vimtex#syntax#in_mathzone"]() == 0
			end
		end,
	},
})

-- Lua snippets path
require("luasnip.loaders.from_lua").load({
	paths = vim.fn.stdpath("config") .. "/lua/core/snippets/",
})

-- Keybinds
vim.keymap.set({ "i", "s" }, "<C-l>", function()
	if luasnip.expand_or_locally_jumpable() then
		luasnip.expand_or_jump()
	end
end, { silent = true })

vim.keymap.set({ "i", "s" }, "<C-h>", function()
	if luasnip.locally_jumpable(-1) then
		luasnip.jump(-1)
	end
end, { silent = true })

vim.keymap.set({ "i", "s" }, "<C-o>", function()
	if luasnip.choice_active() then
		luasnip.change_choice(1)
	end
end, { silent = true })

vim.keymap.set("n", "<leader>rs", function()
	luasnip.loaders.from_lua.load({
		paths = vim.fn.stdpath("config") .. "/lua/core/snippets/",
	})

	Snacks.notify.info({ "Reloaded Snippets" }, {
		title = "LuaSnip",
	})
end, {
	desc = "Reload Snippets",
})
