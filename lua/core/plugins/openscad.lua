vim.pack.add({
    "https://github.com/salkin-mada/openscad.nvim",
})
vim.g.openscad_default_mappings = false
vim.g.openscad_pdf_cmd = "sioyek"
vim.g.openscad_load_snippets = true
vim.g.openscad_cheatsheet_toggle_key = "<localleader>c"
vim.g.openscad_help_trig_key = "<localleader>h"
vim.g.openscad_manual_trig_key = "<localleader>m"
vim.g.openscad_exec_openscad_trig_key = "<localleader>o"
require("openscad")
