function _G.mode()
  return "<"
      .. ({
        n = "N",
        i = "I",
        v = "V",
        V = "VL",
        ["\22"] = "VB",
        c = "C",
        R = "R",
      })[vim.fn.mode()]
      .. ">"
end

local o = vim.opt

o.clipboard = "unnamedplus"

o.signcolumn = "yes"
o.number = true
o.numberwidth = 2

o.tabstop = 4
o.shiftwidth = 4
o.expandtab = true

o.statusline = "%{v:lua.mode()} %f%< %r%m %= %y %l:%c"
o.cursorline = false
o.showmode = false
o.wrap = false
o.fillchars:append({ eob = " " })
o.shortmess:append("sI")

-- o.foldmethod = "marker"
-- o.foldmarker = "#region,#endregion"

vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
