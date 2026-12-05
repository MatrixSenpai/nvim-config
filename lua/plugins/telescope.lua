-- Search Everywhere / Find in Files. live_grep needs ripgrep; find_files is faster with fd.
return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    cmd = 'Telescope',
    keys = {
        { '<leader>ff', '<Cmd>Telescope find_files<CR>', desc = 'Find files' },
        { '<leader>fg', '<Cmd>Telescope live_grep<CR>', desc = 'Grep project' },
        { '<leader>fw', '<Cmd>Telescope grep_string<CR>', desc = 'Grep word under cursor' },
        { '<leader>fb', '<Cmd>Telescope buffers<CR>', desc = 'Buffers' },
        { '<leader>fr', '<Cmd>Telescope oldfiles<CR>', desc = 'Recent files' },
        { '<leader>fh', '<Cmd>Telescope help_tags<CR>', desc = 'Help' },
        { '<leader>fk', '<Cmd>Telescope keymaps<CR>', desc = 'Keymaps' },
        { '<leader>fs', '<Cmd>Telescope lsp_document_symbols<CR>', desc = 'Symbols (file)' },
        { '<leader>fS', '<Cmd>Telescope lsp_dynamic_workspace_symbols<CR>', desc = 'Symbols (project)' },
        { '<leader>fd', '<Cmd>Telescope diagnostics<CR>', desc = 'Diagnostics' },
        { '<leader><leader>', '<Cmd>Telescope resume<CR>', desc = 'Resume last search' },
    },
    config = function()
        local telescope = require('telescope')
        telescope.setup({
            defaults = {
                file_ignore_patterns = { '^.git/', '^target/', 'node_modules/' },
            },
            pickers = {
                find_files = { hidden = true },
            },
        })
        telescope.load_extension('fzf')
    end,
}
