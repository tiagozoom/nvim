require('lspconfig').eslint.setup {
  on_attach = function(client, bufnr)
  end,
}

vim.lsp.enable('eslint')
