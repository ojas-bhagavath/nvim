vim.pack.add({ "https://github.com/mason-org/mason.nvim" })

local opts = {
    ui = {
        icons = {
            package_installed = "",
            package_pending = "",
            package_uninstalled = "",
        },
        border = "rounded",
        width = 0.8,
        height = 0.8,
    },
    ensure_installed = {
        "basedpyright",
        "bash-language-server",
        "black",
        "css-lsp",
        "html-lsp",
        "isort",
        "lua-language-server",
        "marksman",
        "prettier",
        "shfmt",
        "stylua",
        "taplo",
        "tex-fmt",
        "texlab",
        "tinymist",
        "tailwindcss-language-server",
        "typescript-language-server",
        "typstyle",
    },
}

require("mason").setup(opts)

local mr = require("mason-registry")

mr.refresh(function()
    for _, tool in ipairs(opts.ensure_installed) do
        local package = mr.get_package(tool)

        if not package:is_installed() then
            package:install()
        end
    end
end)

vim.keymap.set("n", "<leader>um", "<cmd>Mason<cr>", {
    desc = "Mason",
})
