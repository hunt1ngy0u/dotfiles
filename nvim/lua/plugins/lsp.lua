-- Capabilities dari blink.cmp, dipakai oleh semua server
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Pengaturan khusus server (opsional)
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = { checkThirdParty = false },
		},
	},
})

-- Aktifkan server. Binary-nya dipasang lewat mason.lua
vim.lsp.enable({ "lua_ls", "pyright", "ts_ls", "html" })

vim.diagnostic.config({
	virtual_text = true,
	severity_sort = true,
	float = { border = "rounded" },
})

-- Keymap LSP hanya aktif di buffer yang sudah terhubung ke LSP
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local map = function(keys, fn, desc)
			vim.keymap.set("n", keys, fn, { buffer = ev.buf, desc = desc })
		end

		map("gd", vim.lsp.buf.definition, "Ke definisi")
		map("K", vim.lsp.buf.hover, "Hover dokumentasi")
		map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
		map("<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("gr", "<cmd>FzfLua lsp_references<CR>", "Referensi")
		map("<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", "Symbol di file")
	end,
})
