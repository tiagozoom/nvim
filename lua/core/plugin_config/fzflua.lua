local fzf_lua = require('fzf-lua')

fzf_lua.setup({
  'telescope',
  winopts = {
    preview = {
      layout = "horizontal",
    },
  },
  files = {
    fd_opts = "--color=never --type f --hidden --follow --exclude .git --ignore-file " ..
    vim.fn.expand("$HOME/.config/ignore/vim-ignore"),
  },
})

fzf_lua.register_ui_select()

vim.keymap.set("n", "<leader>jj", function()
  fzf_lua.files()
end, { desc = "Search files" })

vim.keymap.set("n", "<leader><leader>", function()
  fzf_lua.buffers()
end, { desc = "Search buffers" })

vim.keymap.set("n", "<leader>ii", function()
  fzf_lua.live_grep_native()
end, { desc = "Search text" })

vim.keymap.set("n", "<leader>kk", function()
  fzf_lua.live_grep()
end, { desc = "Search text (glob)" })

vim.keymap.set("n", "<leader>sh", function()
  fzf_lua.helptags()
end, { desc = "Search help tags" })

vim.keymap.set("n", "<leader>q", function()
  fzf_lua.quickfix()
end, { desc = "Search quickfix" })

vim.keymap.set("n", "<leader>sr", function()
  fzf_lua.resume()
end, { desc = "Fzf-lua resume" })
