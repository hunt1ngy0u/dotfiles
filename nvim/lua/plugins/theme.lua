-- Tema Dracula. Palet resmi: https://draculatheme.com/contribute
-- Warna statusline diambil dari tema lualine "dracula", jadi tidak perlu diatur manual

if not pcall(vim.cmd.colorscheme, "dracula") then
	vim.cmd.colorscheme("habamax")
end
