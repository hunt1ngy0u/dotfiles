-- gitsigns.nvim: tanda git dan aksi hunk
require("gitsigns").setup({
	on_attach = function(bufnr)
		local gs = require("gitsigns")
		local map = function(keys, fn, desc)
			vim.keymap.set("n", keys, fn, { buffer = bufnr, desc = desc })
		end

		map("]h", function()
			gs.nav_hunk("next")
		end, "Hunk berikutnya")
		map("[h", function()
			gs.nav_hunk("prev")
		end, "Hunk sebelumnya")
		map("<leader>hs", gs.stage_hunk, "Stage hunk")
		map("<leader>hr", gs.reset_hunk, "Reset hunk")
		map("<leader>hp", gs.preview_hunk, "Preview hunk")
		map("<leader>hb", gs.blame_line, "Blame baris")
		map("<leader>hd", gs.diffthis, "Diff file")
	end,
})
