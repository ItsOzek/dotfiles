vim.cmd.colorscheme 'kanagawa-dragon'

vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true

vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.undofile = true

vim.o.scrolloff = 10

if vim.fn.has 'wsl' == 1 then
  vim.o.clipboard = 'unnamedplus'

  local copy = { 'wl-copy', '--type', 'text/plain' }
  local paste = { 'sh', '-c', [[wl-paste --no-newline | tr -d '\r']] }
  vim.g.clipboard = {
    name = 'wsl',
    copy = { ['+'] = copy, ['*'] = copy },
    paste = { ['+'] = paste, ['*'] = paste },
  }
end

vim.o.signcolumn = 'yes'
vim.o.completeopt = 'menuone,noselect,popup'
vim.diagnostic.config { virtual_text = true }

vim.lsp.config('ty', {
  cmd = { 'ty', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', '.git' },
})
vim.lsp.config('ruff', {
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', '.git' },
})
vim.lsp.enable { 'ty', 'ruff' }

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local client = assert(vim.lsp.get_client_by_id(event.data.client_id))

    if client.name == 'ty' then
      vim.bo[event.buf].complete = 'o'
      vim.bo[event.buf].autocomplete = true
      vim.lsp.completion.enable(true, client.id, event.buf)
    end

    if client.name == 'ruff' then
      vim.api.nvim_create_autocmd('BufWritePre', {
        buffer = event.buf,
        callback = function() vim.lsp.buf.format { name = 'ruff' } end,
      })
    end
  end,
})

vim.lsp.inlay_hint.enable()
vim.keymap.set('n', '<leader>h', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end)
