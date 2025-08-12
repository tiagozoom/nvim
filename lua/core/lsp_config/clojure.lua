local config = {
  on_attach = function(client, bufnr)
    vim.keymap.set("n", "<leader>.", vim.lsp.buf.format, { buffer = bufnr, desc = "Format buffer" })
  end,
}
