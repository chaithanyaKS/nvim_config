local function list_lsp_active_clients()
  local clients = vim.lsp.get_clients { uninitialized = false }

  if #clients == 0 then
    print 'No active LSP clients'
    return
  end

  local active_clients = {}
  local largest_lsp_name_width = #clients[1].name

  print(largest_lsp_name_width)

  for _, client in ipairs(clients) do
    local name = client.name
    if not vim.tbl_contains(active_clients, name) then
      table.insert(active_clients, name)
    end
    if #name > largest_lsp_name_width then
      largest_lsp_name_width = #name
    end
  end

  local window_title = 'Active LSP Clients'

  local width = math.max(largest_lsp_name_width, #window_title) + 2
  local height = #clients - 1

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, active_clients)

  vim.api.nvim_set_option_value('modifiable', false, { buf = buf })
  vim.api.nvim_set_option_value('readonly', true, { buf = buf })

  local win = vim.api.nvim_open_win(buf, false, {
    anchor = 'SW',
    border = 'rounded',
    title = 'Active LSP Clients',
    title_pos = 'center',
    relative = 'editor',
    width = width,
    height = height,
    style = 'minimal',
    col = 0,
    row = math.floor(vim.o.lines - height),
  })

  vim.defer_fn(function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end, 5000)
end

vim.api.nvim_create_user_command('LspActiveClients', list_lsp_active_clients, {})
