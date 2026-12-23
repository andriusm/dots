vim.g.mapleader = ' '
vim.g.maplocalleader = ','

-- Add mason bin to PATH so mason-installed LSP servers are found.
-- Appended (not prepended) so mise shims win for project-pinned tools;
-- unpinned shims fall through to mason/bin (mise not_found_system_fallback).
vim.env.PATH = vim.env.PATH .. ':' .. vim.fn.stdpath('data') .. '/mason/bin'

-- See `:help vim.o`

-- Set highlight on search
vim.o.hlsearch = true

-- Make line numbers default
vim.wo.number = true

-- Enable mouse mode
vim.o.mouse = 'a'

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.o.clipboard = 'unnamedplus'

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 100
vim.o.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.o.completeopt = 'menuone,noselect'

-- NOTE: You should make sure your terminal supports this
vim.o.termguicolors = true

vim.o.background = 'dark'

-- Folding
vim.o.foldmethod = 'expr'
vim.o.foldcolumn = '1'
vim.o.foldlevel = 20
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

vim.opt.colorcolumn = '120'
vim.opt.textwidth = 120
vim.opt.tabstop = 4
vim.opt.shiftwidth = 0
