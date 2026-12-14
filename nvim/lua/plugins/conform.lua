-- conform.nvim: formatting
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_format" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		json = { "biome" },
		html = { "prettier" },
		css = { "prettier" },
		markdown = { "prettier" },
	},
	format_on_save = {
		timeout_ms = 2500,
		lsp_format = "fallback",
	},
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
