return {
    {
        'lewis6991/gitsigns.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        opts = {
            on_attach = function(bufnr)
                local gs = require('gitsigns')
                local function map(lhs, rhs, desc)
                    vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
                end
                map(']h', function() gs.nav_hunk('next') end, 'Next hunk')
                map('[h', function() gs.nav_hunk('prev') end, 'Prev hunk')
                map('<leader>hs', gs.stage_hunk, 'Stage hunk')
                map('<leader>hr', gs.reset_hunk, 'Reset hunk')
                map('<leader>hp', gs.preview_hunk, 'Preview hunk')
                map('<leader>hb', function() gs.blame_line({ full = true }) end, 'Blame line')
                map('<leader>gb', gs.toggle_current_line_blame, 'Toggle inline blame')
            end,
        },
    },
    {
        'NeogitOrg/neogit',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'sindrets/diffview.nvim',
            'nvim-telescope/telescope.nvim',
        },
        cmd = 'Neogit',
        keys = {
            { '<leader>gg', '<Cmd>Neogit<CR>', desc = 'Git status (Neogit)' },
            { '<leader>gd', '<Cmd>DiffviewOpen<CR>', desc = 'Diff view' },
            { '<leader>gh', '<Cmd>DiffviewFileHistory %<CR>', desc = 'File history' },
            { '<leader>gq', '<Cmd>DiffviewClose<CR>', desc = 'Close diff view' },
        },
        opts = {},
    },
}
