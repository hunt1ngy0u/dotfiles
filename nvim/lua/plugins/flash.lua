-- flash.nvim: lompat cepat ke posisi di layar
local flash = require("flash")
flash.setup({})

local map = vim.keymap.set
map({ "n", "x", "o" }, "s", function() flash.jump() end,
  { desc = "Flash: lompat ke teks" })
map({ "n", "x", "o" }, "S", function() flash.treesitter() end,
  { desc = "Flash: pilih node treesitter" })
map("o", "r", function() flash.remote() end,
  { desc = "Flash: aksi di lokasi lain" })
map({ "o", "x" }, "R", function() flash.treesitter_search() end,
  { desc = "Flash: cari treesitter" })
map("c", "<C-s>", function() flash.toggle() end,
  { desc = "Flash: toggle saat search" })
