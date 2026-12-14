-- mini.nvim: kumpulan modul kecil (statusline sudah diganti lualine)
require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons() -- agar plugin lain ikut memakai ikon ini

require("mini.pairs").setup()
require("mini.ai").setup()

-- Keymap surround dipindah ke gs*, supaya tidak bentrok dengan "s" milik flash
require("mini.surround").setup({
	mappings = {
		add = "gsa",
		delete = "gsd",
		find = "gsf",
		find_left = "gsF",
		highlight = "gsh",
		replace = "gsr",
		update_n_lines = "gsn",
	},
})
