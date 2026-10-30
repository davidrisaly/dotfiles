-- vim.cmd.packadd("catppuccin")

local gh = function(repo) return "https://github.com/" .. repo end
vim.pack.add({
  {
    name = "catppuccin",
    src = gh "catppuccin/nvim",
  }
})

require("catppuccin").setup({
  flavour = "mocha",
  background = {
    light = "latte",
    dark = "mocha",
  },
  transparent_background = true,
  float = {
    transparent = true,
    solid = false,
  },
  term_colors = true,
  integrations = {
    mini = {
      enabled = true,
      indentscope_color = "",
    },
  },
  custom_highlights = function(colors)
    return {
      ["@punctuation.bracket"] = {
        fg = colors.overlay1,
      },
    }
  end,
})

vim.cmd.colorscheme("catppuccin-nvim")
