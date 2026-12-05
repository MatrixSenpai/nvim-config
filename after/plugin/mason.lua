local dap, dapui = require("dap"), require("dapui")

-- hand nvim-cmp's capabilities (snippets, auto-imports) to every LSP server,
-- including rust-analyzer started by rustaceanvim
vim.lsp.config('*', {
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

require('mason').setup()

require('mason-lspconfig').setup({
    ensure_installed = {
        'biome',
        'css_variables',
        'eslint',
        'harper_ls',
        'lua_ls',
        'rust_analyzer',
        'tailwindcss',
    },
    -- rustaceanvim starts rust-analyzer itself; enabling it here too runs two copies
    automatic_enable = {
        exclude = { 'rust_analyzer' },
    },
})

-- built-in LSP maps (nvim 0.11+): K hover, grn rename, gra code action,
-- grr references, gri implementation, gO document symbols, <C-s> signature help
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(event)
        local opts = { buffer = event.buf }

        vim.keymap.set('n', '<F1>', function() dapui.toggle() end, opts)
        vim.keymap.set('n', '<leader>dd', vim.diagnostic.open_float, opts)
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)

        -- inline type/parameter hints, RustRover style
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client:supports_method('textDocument/inlayHint') then
            vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
        end
    end,
})

vim.keymap.set('n', '<leader>ih', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle inlay hints' })

vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'Toggle breakpoint' })
vim.keymap.set('n', '<leader>dr', dap.continue, { desc = 'Debug continue' })
vim.keymap.set('n', '<leader>dso', dap.step_over, { desc = 'Step over' })
vim.keymap.set('n', '<leader>dsi', dap.step_into, { desc = 'Step into' })

vim.keymap.set('n', '<leader>rr', function() vim.cmd.RustLsp('runnables') end, { desc = 'Rust runnables' })
vim.keymap.set('n', '<leader>rd', function() vim.cmd.RustLsp('debuggables') end, { desc = 'Rust debuggables' })

dapui.setup()

vim.keymap.set('n', '<F2>', dapui.toggle);

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

-- harper (grammar/spellcheck) only on prose; chip names in code comments are just noise
vim.lsp.config('harper_ls', {
    filetypes = { 'markdown', 'text', 'gitcommit' },
})
