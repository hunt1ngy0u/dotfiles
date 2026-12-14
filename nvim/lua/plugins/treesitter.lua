-- Treesitter: highlight dan parsing yang lebih akurat
require("nvim-treesitter").install({
	"lua",
	"vim",
	"vimdoc",
	"bash",
	"markdown",
	"markdown_inline",
	"json",
	"python",
	"javascript",
	"typescript",
	"html",
	"css",
	"svelte",
})

-- Aktifkan highlight treesitter untuk setiap buffer
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		-- pcall: aman jika parser untuk filetype ini belum tersedia
		pcall(vim.treesitter.start, ev.buf)
	end,
})
