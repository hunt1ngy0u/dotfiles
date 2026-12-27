-- mini.nvim: kumpulan modul kecil (statusline sudah diganti lualine)
require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons() -- agar plugin lain ikut memakai ikon ini

require("mini.pairs").setup()
require("mini.ai").setup()

-- Keymap surround dipindah ke gs*, supaya tidak bentrok dengan "s" milik flash
require("mini.surround").setup({
    mappings = {
        add = "gsa",
        delete = "gsd",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        replace = "gsr",
        update_n_lines = "gsn",
    },
})

-- Indent guide
local indentscope = require("mini.indentscope")

indentscope.setup({
    symbol = "│",
    options = {
        try_as_border = true,
        indent_at_cursor = true,
    },
    draw = {
        delay = 50,
        animation = indentscope.gen_animation.quadratic({
            easing = "out",
            duration = 120,
            unit = "total",
        }),
        priority = 2,
    },
    mappings = {
        object_scope = "ii",
        object_scope_with_border = "ai",
        goto_top = "[i",
        goto_bottom = "]i",
    },
})

-- Bikin warna garis sedikit lebih redup supaya tidak bersaing dengan kursor
vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { link = "Whitespace" })
