-- Colorscheme bawaan dan transparansi background

local transparent_groups = {
	"Normal",
	"NormalNC",
	"NormalFloat",
	"FloatBorder",
	"SignColumn",
	"EndOfBuffer",
	"LineNr",
	"CursorLineNr",
	"StatusLine",
	"StatusLineNC",
	"TabLine",
	"TabLineFill",
	"Pmenu",
	"NonText",
}

local function make_transparent()
	for _, group in ipairs(transparent_groups) do
		vim.cmd("highlight " .. group .. " guibg=NONE ctermbg=NONE")
	end
end

-- Dijalankan ulang setiap kali colorscheme berganti
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = make_transparent,
})
