-- Keymap umum (tidak terkait plugin tertentu)
local map = vim.keymap.set

map("i", "jk", "<Esc>", { desc = "Keluar dari insert mode" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Hapus highlight pencarian" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Simpan file" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Keluar" })

-- Pindah antar split
map("n", "<C-h>", "<C-w>h", { desc = "Pindah ke kiri" })
map("n", "<C-j>", "<C-w>j", { desc = "Pindah ke bawah" })
map("n", "<C-k>", "<C-w>k", { desc = "Pindah ke atas" })
map("n", "<C-l>", "<C-w>l", { desc = "Pindah ke kanan" })

-- Pindah baris visual dengan J/K
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Pindah blok ke bawah" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Pindah blok ke atas" })
