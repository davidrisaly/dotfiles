vim.diagnostic.config({
  virtual_text = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "!",
      [vim.diagnostic.severity.WARN] = "!",
      [vim.diagnostic.severity.INFO] = "i",
      [vim.diagnostic.severity.HINT] = "i",
    },
  },
})

if vim.lsp then
  vim.lsp.enable("lua_ls")
  vim.lsp.enable("rust_analyzer")

  vim.api.nvim_create_autocmd("LspAttach", {
    callback = function()
      vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function()
          vim.lsp.buf.format()
        end,
      })
    end,
  })
end
