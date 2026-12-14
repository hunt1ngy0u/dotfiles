-- lualine.nvim: statusline dengan tema Dracula

require("lualine").setup({
	options = {
		theme = "dracula",
		globalstatus = true,
		icons_enabled = true,
		section_separators = { left = "", right = "" },
		component_separators = { left = "│", right = "│" },
	},
	sections = {
		lualine_a = { { "mode" } },
		lualine_b = {
			{ "branch", icon = "" }, -- ikon branch dari Nerd Font
			{ "diff", symbols = { added = "+", modified = "~", removed = "-" } },
			"diagnostics",
		},
		lualine_c = { { "filename", path = 1 } },
		lualine_x = { "filetype" },
		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})
