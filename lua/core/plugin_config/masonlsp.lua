local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)

vim.lsp.config('lua_ls', {
  cmd = {'lua-language-server'},
  filetypes = {'lua'},
  root_markers = {'.luarc.json', '.luarc.jsonc'},
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' }
      }
    }
  }
})

require('mason-lspconfig').setup {
  ensure_installed = { 'lua_ls', 'clojure_lsp', 'ts_ls', 'eslint' },
  setup_handlers = function(server_name)
    require('lspconfig')[server_name].setup {
      capabilities = capabilities,
    }
  end,
}
