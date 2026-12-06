vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
    formatters = {
        black = {
            inherit = true,
            prepend_args = { "--fast" },
        },

        ["tex-fmt"] = {
            inherit = true,
            prepend_args = {
                "--nowrap",
                "--tabsize=4",
            },
        },

        gotmplfmt = {
            command = "gotmplfmt",
            stdin = true,
        },

        prettier = {
            inherit = true,
            prepend_args = { "--tab-width=4" },
        },
    },

    formatters_by_ft = {
        bash = { "shfmt" },
        css = { "prettier" },
        html = { "prettier" },
        htmlhugo = { "prettier" },
        javascript = { "prettier" },
        json = { "prettier" },
        lua = { "stylua" },
        python = { "isort", "black" },
        scss = { "prettier" },
        shell = { "shfmt" },
        svg = { "prettier" },
        tex = { "tex-fmt" },
        toml = { "taplo" },
        typst = { "typstyle" },
        yaml = { "prettier" },
    },

    format_on_save = function(bufnr)
        local disable_filetypes = {
            c = true,
            cpp = true,
            markdown = true,
        }

        return {
            timeout_ms = 5000,
            lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
        }
    end,

    notify_on_error = true,
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    require("conform").format({
        async = true,
        lsp_fallback = true,
    })
end, {
    desc = "Code Format",
})

vim.keymap.set("n", "<leader>ci", "<cmd>ConformInfo<CR>", {
    desc = "Conform Info",
})
