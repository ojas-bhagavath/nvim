vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
})

vim.api.nvim_create_autocmd("LspProgress", {
    ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
    callback = function(ev)
        local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }

        vim.notify(vim.lsp.status(), vim.log.levels.INFO, {
            id = "lsp_progress",
            title = "LSP Progress",
            opts = function(notif)
                notif.icon = ev.data.params.value.kind == "end" and " " or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
            end,
        })
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local bufnr = args.buf

        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, {
                buffer = bufnr,
                silent = true,
                desc = desc,
            })
        end

        map("n", "<leader>ld", function()
            Snacks.picker.lsp_definitions()
        end, "Show LSP Definitions")

        map("n", "<leader>lR", function()
            Snacks.picker.lsp_references()
        end, "Show LSP References")

        map("n", "<leader>li", function()
            Snacks.picker.lsp_implementations()
        end, "Show LSP Implementations")

        map("n", "<leader>lt", function()
            Snacks.picker.lsp_type_definitions()
        end, "Show LSP Type Definition")

        map("n", "<leader>ls", function()
            Snacks.picker.lsp_symbols()
        end, "Show LSP Document Symbols")

        map("n", "<leader>lD", vim.lsp.buf.declaration, "Show LSP Declarations")

        map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Show LSP Code Actions")

        map("n", "<leader>lr", vim.lsp.buf.rename, "LSP Rename")

        map("n", "<leader>dd", vim.diagnostic.open_float, "Show Line Diagnostics")

        map("n", "<leader>db", function()
            Snacks.picker.diagnostics()
        end, "Show Buffer Diagnostics")

        map("n", "<leader>lh", vim.lsp.buf.hover, "Hovered Object Documentation")

        map("n", "<leader>rl", function()
            vim.cmd("LspRestart")
            vim.notify("LSP Restarted!", vim.log.levels.INFO, {
                title = "LSP",
            })
        end, "Restart LSP")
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
