-- buffer nav on Shift-h/l: the old ,z / ,c maps made every ,c* crates map wait on a timeout
vim.keymap.set('n', '<S-h>', '<Cmd>BufferPrevious<CR>', { silent = true, desc = 'Previous buffer' })
vim.keymap.set('n', '<S-l>', '<Cmd>BufferNext<CR>', { silent = true, desc = 'Next buffer' })

vim.keymap.set('n', '<leader>tc', '<Cmd>BufferClose<CR>', { silent = true, desc = 'Close buffer' })
