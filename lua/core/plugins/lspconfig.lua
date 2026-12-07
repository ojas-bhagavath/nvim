vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        vim.keymap.set("n", "<leader>ld", function()
            Snacks.picker.lsp_definitions()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Definitions",
        })

        vim.keymap.set("n", "<leader>lR", function()
            Snacks.picker.lsp_references()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "LSP References",
        })

        vim.keymap.set("n", "<leader>li", function()
            Snacks.picker.lsp_implementations()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Implementations",
        })

        vim.keymap.set("n", "<leader>lt", function()
            Snacks.picker.lsp_type_definitions()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Type Definitions",
        })

        vim.keymap.set("n", "<leader>ls", function()
            Snacks.picker.lsp_symbols()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Symbols",
        })

        vim.keymap.set("n", "<leader>lD", vim.lsp.buf.declaration, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Declaration",
        })

        vim.keymap.set({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, {
            buffer = event.buf,
            silent = true,
            desc = "Code Action",
        })

        vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, {
            buffer = event.buf,
            silent = true,
            desc = "LSP Rename",
        })

        vim.keymap.set("n", "<leader>lh", vim.lsp.buf.hover, {
            buffer = event.buf,
            silent = true,
            desc = "Hover Documentation",
        })

        vim.keymap.set("n", "<leader>dd", vim.diagnostic.open_float, {
            buffer = event.buf,
            silent = true,
            desc = "Line Diagnostics",
        })

        vim.keymap.set("n", "<leader>db", function()
            Snacks.picker.diagnostics()
        end, {
            buffer = event.buf,
            silent = true,
            desc = "Buffer Diagnostics",
        })
    end,
})

vim.diagnostic.config({
    virtual_text = false,
    update_in_insert = false,

    float = {
        source = true,
    },

    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
        },
    },
})
