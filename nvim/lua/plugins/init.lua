-- Daftar semua plugin. Dipasang dan dimuat oleh vim.pack.
vim.pack.add({
	"https://github.com/Mofiqul/dracula.nvim", -- tema
	"https://github.com/nvim-lualine/lualine.nvim", -- statusline
	"https://github.com/nvim-lua/plenary.nvim", -- dependensi yazi.nvim
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	{ src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") },
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/folke/flash.nvim",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/lewis6991/gitsigns.nvim",
	"https://github.com/echasnovski/mini.nvim",
	"https://github.com/mikavilpas/yazi.nvim",
	"https://github.com/L3MON4D3/LuaSnip", -- engine snippet
	"https://github.com/rafamadriz/friendly-snippets", -- kumpulan snippet siap pakai
})

-- Tema dimuat paling awal supaya warna sudah siap sebelum plugin lain
require("plugins.theme")

-- Urutan penting: mason sebelum lsp (agar binary ada di PATH),
-- dan completion sebelum lsp (karena lsp memakai capabilities dari blink)
require("plugins.mason")
require("plugins.treesitter")
require("plugins.snippets")
require("plugins.completion")
require("plugins.lsp")
require("plugins.fzf")
require("plugins.flash")
require("plugins.conform")
require("plugins.gitsigns")
require("plugins.mini")
require("plugins.yazi")
require("plugins.lualine")
