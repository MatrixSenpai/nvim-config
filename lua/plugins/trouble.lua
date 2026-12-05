-- the Problems panel
return {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
        { '<leader>xx', '<Cmd>Trouble diagnostics toggle<CR>', desc = 'Problems (project)' },
        { '<leader>xb', '<Cmd>Trouble diagnostics toggle filter.buf=0<CR>', desc = 'Problems (buffer)' },
        { '<leader>xs', '<Cmd>Trouble symbols toggle focus=false<CR>', desc = 'Symbols outline' },
        { '<leader>xr', '<Cmd>Trouble lsp toggle focus=false win.position=right<CR>', desc = 'LSP refs/defs' },
        { '<leader>xq', '<Cmd>Trouble qflist toggle<CR>', desc = 'Quickfix' },
    },
}
