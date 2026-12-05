local configs = require('nvim-treesitter.configs')

configs.setup({
    auto_install = true,
    ensure_installed = {
        'lua', 'rust', 'toml', 'typescript', 'tsx', 'javascript', 'json',
        'markdown', 'markdown_inline', 'bash', 'vim', 'vimdoc',
    },
    highlight = {
        enable = true,
        -- true makes vim's regex highlighter run on top of treesitter (slow, double colors)
        additional_vim_regex_highlighting = false,
    },
    indent = { enable = true },
})

vim.api.nvim_create_autocmd({ "FileType" }, {
    callback = function()
        if require("nvim-treesitter.parsers").has_parser() then
            vim.opt_local.foldmethod = "expr"
            vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        else
            vim.opt_local.foldmethod = "syntax"
        end
    end,
})

vim.opt.foldenable = false
vim.opt.foldlevel = 20
