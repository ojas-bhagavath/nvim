vim.pack.add({
    "https://github.com/chomosuke/typst-preview.nvim",
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "typst",
    callback = function(event)
        vim.keymap.set("n", "<localleader>tt", "<cmd>TypstPreviewToggle<cr>", {
            buffer = event.buf,
            desc = "Typst Preview",
        })
    end,
})
