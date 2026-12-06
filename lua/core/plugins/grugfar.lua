vim.pack.add({
    "https://github.com/MagicDuck/grug-far.nvim",
})

require("grug-far").setup({
    headerMaxWidth = 80,
})

vim.keymap.set("n", "<leader>ug", function()
    require("grug-far").open({
        prefills = {
            search = vim.fn.expand("<cword>"),
        },
    })
end, {
    desc = "Search and Replace",
})
