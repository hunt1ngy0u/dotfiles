-- Autocmd umum

-- Sorot teks sebentar saat di-yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.hl.hl_op({ timeout = 150 })
	end,
})
