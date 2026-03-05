-- Set updatetime globally (outside the config table)
vim.o.updatetime = 250

-- Create the autocmd (outside the config table)
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    local opts = {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = 'rounded',
      source = 'always',
      prefix = ' ',
      scope = 'cursor',
    }
    vim.diagnostic.open_float(nil, opts)
  end
})

-- LSP configuration (only table entries here)
vim.lsp.config['basedpyright'] = {
  -- Command and arguments to start the server.
  cmd = { 'basedpyright-langserver', '--stdio' },
  -- Filetypes to automatically attach to.
  filetypes = { 'python' },
}
