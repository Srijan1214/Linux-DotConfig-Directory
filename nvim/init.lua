require("config.lazy") -- Configuration for the Lazy.vim package manager.

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.wrap = false
vim.opt.clipboard = 'unnamedplus'
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("data") .. '/nvim/NvimUndoDir/'
vim.opt.undofile = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.swapfile = false
vim.opt.termguicolors = true

vim.api.nvim_cmd({
    cmd = 'colorscheme',
    args = {'torte'}
}, {})

-- Example keymap to toggle neo-tree (in your init.lua or a dedicated keymap file)
vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { noremap = true, silent = true, desc = "Toggle Neo-tree file explorer" })
