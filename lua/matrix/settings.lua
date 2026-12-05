-- use line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- disable netrw
-- vim.g.loaded_netrw = 1
-- vim.g.loaded_netrwPlugin = 1

-- sane text defaults
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false

-- sane scrolloff
vim.opt.scrolloff = 8

-- keep the gutter from shifting text when diagnostics/git signs appear
vim.opt.signcolumn = 'yes'

-- persistent undo, so undotree history survives restarts
vim.opt.undofile = true

-- case-insensitive search unless the query has capitals
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- system clipboard, true color, snappier diagnostics and key sequences
vim.opt.clipboard = 'unnamedplus'
vim.opt.termguicolors = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- rounded borders on diagnostic floats, errors sorted first
vim.diagnostic.config({ float = { border = 'rounded' }, severity_sort = true })
