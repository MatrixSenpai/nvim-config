require('nvim-treesitter.configs').setup({
    auto_install = true,
    ensure_installed = {
        'lua',
        'rust',
        'typescript'
    },
    highlight = {
        enable = true,
        additional_vim_regex_highlighting = true,
    },
    indent = {
        enable = true,
    },
})
