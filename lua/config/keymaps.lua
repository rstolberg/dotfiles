-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Quick insert at beginning/end of line
vim.keymap.set("n", "L", "A")
vim.keymap.set("n", "H", "I")

-- Center the screen when using ctrl+d and ctrl+u
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Yank to system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Delete without saving to clipboard
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Replace selection with yanked text without overwriting clipboard
vim.keymap.set("x", "<leader>p", [["_dP]])
