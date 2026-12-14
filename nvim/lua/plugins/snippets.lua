-- LuaSnip: engine snippet. friendly-snippets: kumpulan snippet siap pakai
local ls = require("luasnip")

-- Muat snippet format VSCode dari friendly-snippets (lazy, saat filetype dibuka)
require("luasnip.loaders.from_vscode").lazy_load()

ls.setup({
  history = true,
  updateevents = "TextChanged,TextChangedI",
})

-- Tab: loncat ke placeholder berikutnya, jika tidak ada pakai Tab biasa
vim.keymap.set({ "i", "s" }, "<Tab>", function()
  if ls.expand_or_locally_jumpable() then
    ls.expand_or_jump()
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", false)
  end
end, { silent = true, desc = "Snippet: placeholder berikutnya" })

-- Shift+Tab: kembali ke placeholder sebelumnya
vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
  if ls.jumpable(-1) then
    ls.jump(-1)
  else
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<S-Tab>", true, false, true), "n", false)
  end
end, { silent = true, desc = "Snippet: placeholder sebelumnya" })
