-- ~/.config/nvim/init.lua

-- Leader harus di-set sebelum keymap dan plugin dimuat
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.ui")
require("config.keymaps")
require("config.autocmds")
require("plugins")
