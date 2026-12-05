-- press , and wait to see every leader map
return {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
        preset = 'modern',
        spec = {
            { '<leader>c', group = 'code / crates' },
            { '<leader>d', group = 'debug' },
            { '<leader>ds', group = 'step' },
            { '<leader>f', group = 'find' },
            { '<leader>g', group = 'git' },
            { '<leader>h', group = 'hunks' },
            { '<leader>r', group = 'rust' },
            { '<leader>s', group = 'split' },
            { '<leader>t', group = 'test / tab' },
            { '<leader>x', group = 'trouble' },
        },
    },
}
