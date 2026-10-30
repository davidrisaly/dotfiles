if vim.loader then
  vim.loader.enable(true)
end

vim.api.nvim_set_hl(0, "StatusLine", { fg = "#ffffff", bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#ffffff", bg = "none" })

require("lsp")
require("opts")
require("plugins.ibl")
require("plugins.treesitter")
require("plugins.catppuccin")

vim.cmd.colorscheme("catppuccin-mocha")
