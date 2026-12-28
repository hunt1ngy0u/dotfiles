-- ==========================================
-- Lualine: Dracula Segmented
-- UI inspired by xero's dotfiles
-- ==========================================

local dracula = {
    bg = "#282A36",
    surface = "#44475A",
    visual = "#3E4452",
    menu = "#21222C",
    fg = "#F8F8F2",
    purple = "#BD93F9",
    func_purple = "#815CD6",
    cyan = "#8BE9FD",
    orange = "#FFB86C",
    green = "#50FA7B",
    yellow = "#F1FA8C",
    red = "#FF5555",
    bright_red = "#FF6E6E",
    bright_green = "#69FF94",
    bright_yellow = "#FFFFA5",
    bright_cyan = "#A4FFFF",
    pink = "#FF79C6",
    comment = "#6272A4",
    gutter_fg = "#4B5263",
}

require("lualine").setup({
    options = {
        theme = "dracula",
        globalstatus = true,
        icons_enabled = true,

        -- Custom separators, inspired by Xero
        component_separators = "",
        section_separators = "",

        always_divide_middle = true,
    },

    sections = {
        -- LEFT: Mode
        lualine_a = {
            {
                "mode",
                padding = { left = 2, right = 2 },
                separator = {
                    right = "▓▒░",
                },
            },
        },

        -- LEFT: Git & Diagnostics
        lualine_b = {
            {
                "branch",
                icon = "",
                color = {
                    fg = dracula.fg,
                    bg = dracula.func_purple,
                    gui = "bold",
                },
                padding = { left = 1, right = 1 },
                separator = {
                    left = "░▒▓",
                    right = "▓▒░",
                },
            },

            -- Git Diff
            {
                "diff",
                symbols = {
                    added = "+",
                    modified = "~",
                    removed = "-",
                },
                colored = true,
                diff_color = {
                    added = { fg = dracula.fg, gui = "bold" },
                    modified = { fg = dracula.fg, gui = "bold" },
                    removed = { fg = dracula.fg, gui = "bold" },
                },
                color = {
                    fg = "#F8F8F2",
                    bg = dracula.func_purple,
                },
                padding = { left = 1, right = 1 },
                separator = {
                    right = "▓▒░",
                },
            },
        },

        -- CENTER: Filename
        lualine_c = {
            {
                "filename",
                path = 1,
                color = {
                    fg = dracula.fg,
                    bg = dracula.visual,
                    gui = "bold",
                },
                padding = { left = 1, right = 1 },
                separator = { right = "▓▒░" },
            },
        },

        -- RIGHT: Filetype
        lualine_x = {
            -- Diagnostics (kiri)
            {
                "diagnostics",
                sources = { "nvim_diagnostic" },
                symbols = {
                    error = " ",
                    warn = " ",
                    info = " ",
                    hint = "󰌵 ",
                },
                diagnostics_color = {
                    error = { fg = "#FF5555" },
                    warn = { fg = "#F1FA8C" },
                    info = { fg = "#8BE9FD" },
                    hint = { fg = dracula.fg },
                },
                color = {
                    bg = "#44475A",
                },
                padding = { left = 1, right = 1 },
                separator = {
                    right = "▓▒░",
                },
            },

            -- Filetype (kanan)
            {
                "filetype",
                color = {
                    fg = "#8BE9FD",
                    bg = dracula.visual,
                },
                padding = { left = 1, right = 1 },
                separator = {
                    left = "░▒▓",
                    right = "▓▒░",
                },
            },
        },
        -- RIGHT: Progress
        lualine_y = {
            {
                "progress",
                color = {
                    fg = dracula.pink,
                    bg = dracula.visual,
                },
                padding = { left = 1, right = 1 },
                separator = {
                    left = "░▒▓",
                    right = "▓▒░",
                },
            },
        },

        -- RIGHT: Cursor position
        lualine_z = {
            {
                "location",
                color = {
                    fg = dracula.bg,
                    bg = dracula.purple,
                    gui = "bold",
                },
                padding = { left = 1, right = 2 },
                separator = {
                    left = "░▒▓",
                },
            },
        },
    },
})
