vim.pack.add({
    "https://github.com/chomosuke/typst-preview.nvim",
})

vim.keymap.set("n", "<localleader>tt", "<cmd>TypstPreviewToggle<cr>", {
    desc = "Typst Preview Toggle",
})
