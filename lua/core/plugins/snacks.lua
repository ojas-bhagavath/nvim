vim.pack.add({
    "https://github.com/folke/snacks.nvim",
})

local Snacks = require("snacks")

Snacks.setup({
    dashboard = {
        enabled = true,

        preset = {
            header = [[
┏┳┓┏━┓  ┏━┓┏┓┏┏━┓  ┏┳┓┳ ┳┳┏┓┏┏━┓
 ┃┃┃ ┃  ┃ ┃┃┃┃┣┫    ┃ ┣━┫┃┃┃┃┃ ┳
━┻┛┗━┛  ┗━┛┛┗┛┗━┛   ┻ ┻ ┻┻┛┗┛┗━┛
┏━┓┏┓┏┏┳┓  ┏┳┓┏━┓  ┳┏┳┓  ┳ ┳┏━┓┳  ┳
┣━┫┃┃┃ ┃┃   ┃┃┃ ┃  ┃ ┃   ┃┃┃┣┫ ┃  ┃
 ┻ ┻┛┗┛━┻┛  ━┻┛┗━┛  ┻ ┻   ┗┻┛┗━┛┻━┛┻━┛
]],

            keys = {
                {
                    icon = " ",
                    desc = "New File",
                    key = "n",
                    action = function()
                        vim.ui.input({
                            prompt = "Enter Filename",
                            icon = " ",
                            icon_hl = "SnacksInputIcon",
                            expand = true,
                        }, function(str)
                            if str ~= nil then
                                if str ~= "" then
                                    vim.cmd("ene | w " .. str .. " | startinsert")
                                else
                                    vim.cmd("ene | startinsert")
                                end
                            end
                        end)
                    end,
                },

                {
                    icon = " ",
                    desc = "Find Files",
                    key = "f",
                    action = function()
                        Snacks.picker.files()
                    end,
                },

                {
                    icon = "󱋢 ",
                    desc = "Recent Files",
                    key = "r",
                    action = function()
                        Snacks.picker.recent()
                    end,
                },

                {
                    icon = " ",
                    desc = "Restore Last Session",
                    key = "s",
                    action = function()
                        require("persistence").load({ last = true })
                    end,
                },

                {
                    icon = " ",
                    desc = "Installed Packages",
                    key = "l",
                    action = function()
                        vim.cmd("packupdate ++offline")
                    end,
                },
                {
                    icon = " ",
                    desc = "Open Dotfiles",
                    key = "d",
                    action = function()
                        require("yazi").yazi(nil, vim.fn.expand("$HOME/.dotfiles/"))
                    end,
                },

                {
                    key = "D",
                    hidden = true,
                    action = function()
                        Snacks.picker.files({
                            cwd = vim.fn.expand("$HOME/.dotfiles/"),
                        })
                    end,
                },

                {
                    key = "o",
                    hidden = true,
                    action = function()
                        require("yazi").yazi(nil, vim.fn.expand("$HOME/Stuff/Projects/webdev/ojasb.xyz/"))
                    end,
                },

                {
                    icon = "󰩪 ",
                    desc = "Open Notes",
                    key = "v",
                    action = function()
                        require("yazi").yazi(nil, vim.fn.expand("$HOME/Stuff/Notes/"))
                    end,
                },

                {
                    key = "V",
                    hidden = true,
                    action = function()
                        Snacks.picker.files({
                            cwd = vim.fn.expand("$HOME/Stuff/Notes/"),
                        })
                    end,
                },

                {
                    icon = " ",
                    desc = "Configure Neovim",
                    key = "c",
                    action = function()
                        require("yazi").yazi(nil, vim.fn.expand("$HOME/.config/nvim/"))
                    end,
                },

                {
                    key = "C",
                    hidden = true,
                    action = function()
                        Snacks.picker.files({
                            cwd = vim.fn.expand("$HOME/.config/nvim/"),
                        })
                    end,
                },

                {
                    icon = " ",
                    desc = "Quit Neovim",
                    key = "q",
                    action = ":qa",
                },

                {
                    key = "P",
                    hidden = true,
                    action = function()
                        Snacks.picker.projects()
                    end,
                },
            },
        },

        sections = {
            {
                section = "terminal",
                cmd = "$SHELL -c 'cmatrix -B -C magenta -u 10'",
                height = 9,
                padding = 2,
            },

            {
                section = "keys",
                gap = 1,
                padding = 2,
            },
        },
    },
    bufdelete = {},
    dim = {},
    gitbrowse = {
        notify = true,
    },
    image = {
        enabled = true,

        doc = {
            inline = false,
            float = true,
            max_width = 10,
            max_height = 10,
        },
    },
    indent = {
        enabled = true,
    },
    input = {
        enabled = true,
    },
    layout = {
        width = 0.8,
        height = 0.8,
    },
    lazygit = {
        enabled = true,

        win = {
            relative = "editor",
            position = "float",
            width = 0.8,
            height = 0.8,
            border = "rounded",
        },
    },
    notifier = {
        enabled = true,
        timeout = 3000,
    },
    picker = {
        sources = {
            buffers = {
                focus = "list",
                current = false,
            },
            command_history = {
                focus = "list",
            },
            explorer = {
                hidden = true,
                ignored = true,
            },
            files = {
                hidden = true,
                ignored = true,
            },
        },
        layouts = {
            default = {
                default = {
                    width = 0.8,
                    min_width = 0,
                    height = 0.8,
                    min_height = 0,
                },
                vertical = {
                    width = 0.8,
                    min_width = 0,
                    height = 0.8,
                    min_height = 0,
                },
            },
        },
    },
    quickfile = {
        enabled = true,
    },
    scope = {
        enabled = true,

        animate = {
            easing = "inExpo",
        },
        treesitter = {
            blocks = {
                "class_declaration",
                "class_definition",
                "do_statement",
                "for_statement",
                "function_declaration",
                "function_definition",
                "if_statement",
                "method_declaration",
                "method_definition",
                "repeat_statement",
                "table_constructor",
                "while_statement",
            },
        },
    },
    scratch = {
        win = {
            width = 0.8,
            height = 0.8,
            border = "rounded",
        },
    },
    statuscolumn = {
        enabled = true,
        right = {},
        left = { "mark", "sign", "fold", "git" },
    },
    terminal = {},
    toggle = {
        enabled = true,
        notify = true,

        color = {
            enabled = "green",
            disabled = "red",
        },
    },
    zen = {
        show = {
            statusline = true,
        },
    },
})
vim.keymap.set("n", "<leader>bd", function()
    Snacks.bufdelete.delete()
end, {
    desc = "Delete Buffer",
})

vim.keymap.set("n", "<leader>bo", function()
    Snacks.bufdelete.other()
end, {
    desc = "Delete Other Buffers",
})

vim.keymap.set("n", "<leader>ud", function()
    Snacks.dashboard.open()
end, {
    desc = "Open Dashboard",
})

vim.keymap.set("n", "<leader>go", function()
    Snacks.gitbrowse.open()
end, {
    desc = "Open Remote File",
})

vim.keymap.set("n", "<leader>gg", function()
    Snacks.lazygit.open()
end, {
    desc = "Lazygit",
})

vim.keymap.set("n", "<leader>gf", function()
    Snacks.lazygit.log_file()
end, {
    desc = "Lazygit Current File History",
})

vim.keymap.set("n", "<leader>gl", function()
    Snacks.lazygit.log()
end, {
    desc = "Lazygit CWD Log",
})

vim.keymap.set("n", "<leader>un", function()
    Snacks.notifier.hide()
end, {
    desc = "Dismiss All Notifications",
})

vim.keymap.set("n", "<leader>uh", function()
    Snacks.notifier.show_history()
end, {
    desc = "Show Notification History",
})

vim.keymap.set("n", "<leader><space>", function()
    Snacks.picker.buffers()
end, {
    desc = "Fuzzy Find Buffers",
})

vim.keymap.set("n", "<leader>E", function()
    Snacks.picker.explorer()
end, {
    desc = "Snacks Explorer",
})

vim.keymap.set("n", "<leader>fc", function()
    Snacks.picker.command_history()
end, {
    desc = "Fuzzy Find Command History",
})

vim.keymap.set("n", "<leader>ff", function()
    Snacks.picker.files()
end, {
    desc = "Fuzzy Find Cwd Files",
})

vim.keymap.set("n", "<leader>fg", function()
    Snacks.picker.grep_word()
end, {
    desc = "Fuzzy Find String Under Cursor",
})

vim.keymap.set("n", "<leader>fh", function()
    Snacks.picker.help()
end, {
    desc = "Fuzzy Find Help",
})

vim.keymap.set("n", "<leader>fk", function()
    Snacks.picker.keymaps()
end, {
    desc = "Fuzzy Find Keymaps",
})

vim.keymap.set("n", "<leader>fn", function()
    Snacks.picker.icons()
end, {
    desc = "Fuzzy Find NerdFont Icons",
})

vim.keymap.set("n", "<leader>fp", function()
    Snacks.picker.projects()
end, {
    desc = "Fuzzy Find Projects",
})

vim.keymap.set("n", "<leader>fr", function()
    Snacks.picker.recent()
end, {
    desc = "Fuzzy Find Recent Files",
})

vim.keymap.set("n", "<leader>fs", function()
    Snacks.picker.grep()
end, {
    desc = "Fuzzy Find String In Cwd",
})

vim.keymap.set("n", "<leader>.", function()
    Snacks.scratch()
end, {
    desc = "Open Scratch Buffer",
})

vim.keymap.set("n", "<leader>,", function()
    Snacks.scratch({ ft = "markdown" })
end, {
    desc = "Open Scratch Markdown Buffer",
})

vim.keymap.set("n", "<leader>S", function()
    Snacks.scratch.select()
end, {
    desc = "Select Scratch Buffer",
})

vim.keymap.set("n", "<leader>dps", function()
    Snacks.profiler.scratch()
end, {
    desc = "Profiler Scratch Buffer",
})

vim.keymap.set({ "n", "t" }, "<leader>\\", function()
    Snacks.terminal.focus(nil, {
        cwd = vim.fn.getcwd(),
        auto_close = true,

        win = {
            relative = "editor",
            position = "float",
            width = 0.8,
            height = 0.8,
            border = "rounded",
        },
    })
end, {
    desc = "Terminal Float",
})

vim.keymap.set({ "n", "t" }, "<leader>th", function()
    Snacks.terminal.toggle(nil, {
        cwd = vim.fn.getcwd(),
        auto_close = true,

        win = {
            position = "left",
            height = 1,
            width = 0.4,
        },
    })
end, {
    desc = "Terminal Left",
})

vim.keymap.set({ "n", "t" }, "<leader>tj", function()
    Snacks.terminal.toggle(nil, {
        cwd = vim.fn.getcwd(),
        auto_close = true,

        win = {
            position = "bottom",
            height = 0.4,
            width = 1,
        },
    })
end, {
    desc = "Terminal Bottom",
})

vim.keymap.set({ "n", "t" }, "<leader>tk", function()
    Snacks.terminal.toggle(nil, {
        cwd = vim.fn.getcwd(),
        auto_close = true,

        win = {
            position = "top",
            height = 0.4,
            width = 1,
        },
    })
end, {
    desc = "Terminal Top",
})

vim.keymap.set({ "n", "t" }, "<leader>tl", function()
    Snacks.terminal.toggle(nil, {
        cwd = vim.fn.getcwd(),
        auto_close = true,

        win = {
            position = "right",
            height = 1,
            width = 0.4,
        },
    })
end, {
    desc = "Terminal Right",
})

Snacks.toggle
    .diagnostics({
        name = "Diagnostics",
    })
    :map("<leader>od")

Snacks.toggle.dim():map("<leader>oD")

Snacks.toggle.indent():map("<leader>oi")

Snacks.toggle
    .inlay_hints({
        name = "Inlay Hints",
    })
    :map("<leader>oh")
Snacks.toggle
    .line_number({
        name = "Number",
    })
    :map("<leader>on")

Snacks.toggle
    .option("background", {
        on = "dark",
        off = "light",
        name = "Dark Mode",
    })
    :map("<leader>oc")

Snacks.toggle
    .option("relativenumber", {
        name = "Relative Number",
    })
    :map("<leader>oN")

Snacks.toggle
    .option("spell", {
        name = "Spelling",
    })
    :map("<leader>os")

Snacks.toggle
    .option("wrap", {
        name = "Wrap",
    })
    :map("<leader>ow")

Snacks.toggle.scroll():map("<leader>oS")

Snacks.toggle
    .treesitter({
        name = "Treesitter",
    })
    :map("<leader>ot")

Snacks.toggle.words():map("<leader>oW")

Snacks.toggle.zen():map("<leader>oz")

Snacks.toggle.zoom():map("<leader>oZ")
