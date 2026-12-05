-- format on save, only for the filetypes listed (keeps it from reformatting this config)
local formatters = {
    rust = { 'rustfmt' },
    typescript = { 'biome' },
    typescriptreact = { 'biome' },
    javascript = { 'biome' },
    javascriptreact = { 'biome' },
    json = { 'biome' },
    css = { 'biome' },
}

return {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    cmd = 'ConformInfo',
    keys = {
        { '<leader>F', function() require('conform').format({ async = true, lsp_format = 'fallback' }) end, desc = 'Format buffer' },
    },
    opts = {
        formatters_by_ft = formatters,
        format_on_save = function(bufnr)
            if vim.g.disable_autoformat or not formatters[vim.bo[bufnr].filetype] then
                return
            end
            return { timeout_ms = 1000 }
        end,
    },
    init = function()
        vim.api.nvim_create_user_command('FormatToggle', function()
            vim.g.disable_autoformat = not vim.g.disable_autoformat
            print('format on save: ' .. (vim.g.disable_autoformat and 'off' or 'on'))
        end, {})
    end,
}
