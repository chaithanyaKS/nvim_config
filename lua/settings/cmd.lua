local function list_lsp_active_clients()
  local clients = vim.lsp.get_clients { uninitialized = false }

  if #clients == 0 then
    print 'No active LSP clients'
    return
  end

  local active_clients = {}

  for _, client in ipairs(clients) do
    if not vim.tbl_contains(active_clients, client.name) then
      table.insert(active_clients, client.name)
    end
  end
  vim.print(active_clients)
  vim.api.nvim_echo({ active_clients }, false, {})
end

vim.api.nvim_create_user_command('LspActiveClients', list_lsp_active_clients, {})
