-- blink.cmp: autocomplete
require("blink.cmp").setup({
	keymap = { preset = "default" }, -- <C-space> buka, <C-y> terima, <C-n>/<C-p> pilih
	completion = {
		documentation = { auto_show = true },
	},
	snippets = { preset = "luasnip" },
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
})
