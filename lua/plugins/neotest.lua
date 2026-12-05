-- run/debug tests like the gutter arrows in RustRover (uses cargo-nextest if installed)
return {
    'nvim-neotest/neotest',
    dependencies = {
        'nvim-neotest/nvim-nio',
        'nvim-lua/plenary.nvim',
        'nvim-treesitter/nvim-treesitter',
        'mrcjkb/rustaceanvim',
    },
    keys = {
        { '<leader>tt', function() require('neotest').run.run() end, desc = 'Run nearest test' },
        { '<leader>tf', function() require('neotest').run.run(vim.fn.expand('%')) end, desc = 'Run file tests' },
        { '<leader>tD', function() require('neotest').run.run({ strategy = 'dap' }) end, desc = 'Debug nearest test' },
        { '<leader>ts', function() require('neotest').summary.toggle() end, desc = 'Test summary' },
        { '<leader>to', function() require('neotest').output.open({ enter = true }) end, desc = 'Test output' },
    },
    config = function()
        require('neotest').setup({
            adapters = { require('rustaceanvim.neotest') },
        })
    end,
}
