vim.opt.completeopt = 'menu,menuone,noinsert'

local cmp = require('cmp')

cmp.setup({
    snippet = {
        expand = function(args)
            vim.fn['vsnip#anonymous'](args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ["<Tab>"] = cmp.mapping(function(fallback)
            -- This little snippet will confirm with tab, and if no entry is selected, will confirm the first item
            if cmp.visible() then
                local entry = cmp.get_selected_entry()
                if not entry then
                    cmp.select_next_item({ behavior = cmp.SelectBehavior.Select })
                end
                cmp.confirm()
            else
                fallback()
            end
        end, {"i","s", "c"}),
    }),
    -- first group wins; buffer words only show when the LSP has nothing
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'vsnip' },
        { name = 'crates' },
        { name = 'npm' },
        { name = 'nvim_lua' },
        { name = 'path' },
    }, {
        { name = 'buffer' },
    })
})

-- spellcheck suggestions only where prose lives
cmp.setup.filetype({ 'markdown', 'text', 'gitcommit' }, {
    sources = cmp.config.sources({
        { name = 'spell' },
        { name = 'path' },
    }, {
        { name = 'buffer' },
    }),
})

cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = 'path' },
        { name = 'cmdline' },
    }),
    matching = { disallow_symbol_nonprefix_matching = false },
})
