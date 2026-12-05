local tree = require('neo-tree')

tree.setup({
    close_if_last_window = true,
    filesystem = {
        filtered_items = {
            visible = true,
        },
    },
})

vim.keymap.set('n', '<leader>pv', function() tree.command.execute({ action = 'focus', position = 'left', toggle = 'true' }) end, {})
