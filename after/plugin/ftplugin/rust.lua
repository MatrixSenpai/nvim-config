local dap = require('dapui')
local bufnr = vim.api.nvim_get_current_buf()

vim.keymap.set('n', '<leader>a', function() vim.cmd.RustLsp('codeAction') end, { silent = true, buffer = bufnr })
vim.keymap.set('n', 'K', function() vim.cmd.RustLsp({'hover', 'actions'}) end, { silent = true, buffer = bufnr })

vim.keymap.set('n', '<F1>', function() vim.cmd.RustLsp('run') end)
vim.keymap.set('n', '<S-F1>', function() vim.cmd.RustLsp('runnables') end)
vim.keymap.set('n', '<F2>', function() 
    dap.open()
    vim.cmd.RustLsp('debug')
end)
vim.keymap.set('n', '<S-F2>', function() vim.cmd.RustLsp('debuggables') end)

-- DAP keybinds
vim.keymap.set('n', '<leader>b', ':DapToggleBreakpoint<CR>')
vim.keymap.set('n', '<leader>db', function() dap.toggle() end)
