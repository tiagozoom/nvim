vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local bufmap = function(mode, rhs, lhs)
      vim.keymap.set(mode, rhs, lhs, { buffer = event.buf })
    end

    -- Go to definition
    bufmap("n", "gd", function()
      require("fzf-lua").lsp_definitions({ jump1 = true })
    end)

    -- Find references
    bufmap("n", "gr", function()
      require("fzf-lua").lsp_references({ ignore_current_line = true, includeDeclaration = false })
    end)

    -- Code actions
    bufmap("n", "<leader>co", function()
      require("fzf-lua").lsp_code_actions()
    end)

    -- Rename symbol
    bufmap("n", "<leader>nn", vim.lsp.buf.rename)

    -- Previous diagnostic
    bufmap("n", "[d", function()
      local diagnostic = vim.diagnostic.get_prev()
      if diagnostic then
        vim.diagnostic.jump({ diagnostic = diagnostic })
      end
    end)

    -- Next diagnostic
    bufmap("n", "]d", function()
      local diagnostic = vim.diagnostic.get_next()
      if diagnostic then
        vim.diagnostic.jump({ diagnostic = diagnostic })
      end
    end)

    -- Hover symbol documentation
    bufmap("n", "K", vim.lsp.buf.hover)

    -- Format buffer
    bufmap("n", "<leader>.", vim.lsp.buf.format)

    -- Buffer diagnostics
    bufmap("n", "<leader>d", function()
      require("fzf-lua").diagnostics_document()
    end)

    -- Workspace diagnostics
    bufmap("n", "<leader>D", function()
      require("fzf-lua").diagnostics_workspace()
    end)
  end,
})
