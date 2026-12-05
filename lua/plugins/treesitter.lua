return {
    'nvim-treesitter/nvim-treesitter',
    -- master is frozen but still has the `configs` module this config uses;
    -- `main` is a rewrite that needs a different setup
    branch = 'master',
    build = ':TSUpdate',
}
