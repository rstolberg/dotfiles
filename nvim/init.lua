
-- Set leader keys
local vim = vim
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.fillchars = { eob = " " }
vim.opt_local.conceallevel = 2
--vim.opt.showmode = false
--vim.opt.showcmd = false
--vim.opt.ruler = false
--vim.opt.laststatus = 0
vim.opt.undofile = true
vim.opt.clipboard = "unnamedplus"
vim.opt.foldmethod = 'marker'
vim.opt.foldmarker = '{{,}}'

vim.opt.autochdir = true


-- {{ KEYBINDS


vim.keymap.set('n', 'L', 'A')
vim.keymap.set('n', 'H', 'I')

--Center the screen when using ctrl+d and ctrl+u
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Godly Keymaps. Yank to system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- delete without saving
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Deletes selected text into the black hole register (discarding it) and then pastes the content from the unnamed register. This allows for a quick replacement of text with previously yanked or deleted content without affecting the clipboard.
vim.keymap.set("x", "<leader>p", [["_dP]])



-- Auto run c compile and run? 
-- vim.keymap.set( "n", "<leader>c", :!gcc)

-- }}


-- {{ Lazy.nvim Bootstrap


-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Plugin setup
require("lazy").setup("plugins")
require("lazy").setup("config")



-- }}
-- {{ Don't look

require("lazy").setup({
   {"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"}
 })
-- }}
