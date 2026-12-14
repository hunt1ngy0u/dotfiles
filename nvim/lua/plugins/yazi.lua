-- yazi.nvim: file manager Yazi di dalam Neovim
require("yazi").setup({})

vim.keymap.set({ "n", "v" }, "<leader>e", "<cmd>Yazi<CR>", { desc = "Yazi: file saat ini" })
vim.keymap.set("n", "<leader>E", "<cmd>Yazi cwd<CR>", { desc = "Yazi: folder project" })
