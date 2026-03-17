-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Set indentation for specific file types
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('set_indentation', { clear = true }),
  pattern = { 'c', 'cpp', 'h', 'hpp' },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
    vim.opt_local.cindent = true
    vim.opt_local.cinoptions = 'g0,N-s,E-s,t0,(0,Ws,m1'
  end,
})

-- Set indentation for other file types
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('set_general_indentation', { clear = true }),
  pattern = { 'python', 'javascript', 'typescript', 'json', 'yaml', 'lua' },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})
