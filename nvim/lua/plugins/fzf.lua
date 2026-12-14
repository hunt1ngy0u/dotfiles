-- fzf-lua: fuzzy finder
local fzf = require("fzf-lua")
fzf.setup({})

local map = vim.keymap.set
map("n", "<leader>ff", fzf.files,                 { desc = "Cari file" })
map("n", "<leader>fg", fzf.live_grep,             { desc = "Cari teks di project" })
map("n", "<leader>fw", fzf.grep_cword,            { desc = "Cari kata di kursor" })
map("n", "<leader>fb", fzf.buffers,               { desc = "Daftar buffer" })
map("n", "<leader>fo", fzf.oldfiles,              { desc = "File terakhir dibuka" })
map("n", "<leader>fh", fzf.help_tags,             { desc = "Bantuan" })
map("n", "<leader>fd", fzf.diagnostics_workspace, { desc = "Diagnostics project" })
