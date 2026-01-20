-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Set leader keys (must be set before lazy.nvim)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- UI
vim.opt.fillchars = { eob = " " }
vim.opt_local.conceallevel = 2

-- Undo and clipboard
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"

-- Folding
vim.opt.foldmethod = "marker"
vim.opt.foldmarker = "{{,}}"

-- Auto change directory
vim.opt.autochdir = true
