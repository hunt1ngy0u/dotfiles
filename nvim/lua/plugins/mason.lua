-- Mason: installer untuk language server, formatter, dan linter
require("mason").setup({
	ui = { border = "rounded" },
})

-- Pasang otomatis tool yang dibutuhkan (yang sudah terpasang akan dilewati)
local registry = require("mason-registry")
local tools = {
	"lua-language-server",
	"stylua",
	"pyright",
	"ruff",
	"typescript-language-server",
	"prettier",
	"biome",
	"html-lsp",
}

registry.refresh(function()
	for _, name in ipairs(tools) do
		local ok, pkg = pcall(registry.get_package, name)
		if ok and not pkg:is_installed() then
			pkg:install()
		end
	end
end)
