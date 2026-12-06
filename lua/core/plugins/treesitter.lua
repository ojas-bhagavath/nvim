vim.pack.add({
    "https://github.com/romus204/tree-sitter-manager.nvim",
})

require("tree-sitter-manager").setup({
    ensure_installed = {
        "bash",
        "beancount",
        "css",
        "gitignore",
        "gotmpl",
        "html",
        "javascript",
        "json5",
        "latex",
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

vim.treesitter.language.register("gotmpl", "htmlhugo")

vim.keymap.set("n", "<leader>up", "<cmd>TSManager<cr>", {
    desc = "tree-sitter-manager",
})
