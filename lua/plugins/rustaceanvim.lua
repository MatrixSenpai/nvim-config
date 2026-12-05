return {
    'mrcjkb/rustaceanvim',
    lazy = false,
    init = function()
        vim.g.rustaceanvim = {
            server = {
                -- toolchain-matched rust-analyzer (rustup proxy), not mason's standalone build:
                -- the mason one lagged rustc and loaded an empty crate graph (everything unresolved)
                cmd = { vim.fn.expand('~/.cargo/bin/rust-analyzer') },
                default_settings = {
                    ['rust-analyzer'] = {
                        -- clippy lints on save instead of plain `cargo check`
                        check = { command = 'clippy' },
                        cargo = { allFeatures = true },
                    },
                },
            },
        }
    end,
}
