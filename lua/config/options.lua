-- Set line numbers visible.
vim.opt.number = true

-- Expand tabs to spaces.
vim.opt.expandtab = true

-- Set indentation amout via >> and << to 4.
vim.opt.shiftwidth = 4

-- Set the width of a tab character to 4.
vim.opt.tabstop = 4

-- Pressing tab inserts 4 spaces, and deletes 4 spaces with backspace.
vim.opt.softtabstop = 4

-- Use system clipboard.
vim.opt.clipboard = "unnamedplus"

-- Keep netrw's browsing directory synced with the current directory.
vim.g.netrw_keepdir = 0

-- Set the size of netrw window when it creates split.
vim.g.netrw_winsize = 30

-- Remap 'gd' to 'go to definition'. 
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { noremap = true, silent = true, desc = 'Go to Definition' })

-- Remap 'gh' to 'show hover'. 
vim.keymap.set('n', 'gh', vim.lsp.buf.hover, { noremap = true, silent = true, desc = 'Show Hover' })

vim.keymap.set('n', '<leader>f', function()
    vim.lsp.buf.format({ async = true })
end, opts)
