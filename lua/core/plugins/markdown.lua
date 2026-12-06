vim.pack.add({
    "https://github.com/iamcco/markdown-preview.nvim",
})

vim.keymap.set("n", "<leader>om", "<cmd>MarkdownPreviewToggle<CR>", {
    buffer = true,
    desc = "Markdown Preview",
})
