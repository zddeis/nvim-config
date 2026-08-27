-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.g.mapleader = " "

vim.keymap.set("n", "\\", vim.cmd.Ex)

-- Clipboard
vim.keymap.set("v", "<C-S-c>", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set("n", "<C-S-c>", '"+yy', { desc = "Yank line to clipboard" })

vim.keymap.set("v", "<C-S-x>", '"+d', { desc = "Cut to clipboard" })
vim.keymap.set("n", "<C-S-x>", '"+dd', { desc = "Cut line to clipboard" })

-- Menu key as right mouse button
vim.keymap.set({ "n", "v", "i" }, "<Menu>", "<RightMouse>", { desc = "Menu key as right mouse" })
vim.keymap.set({ "n", "v", "i" }, "<F29>", "<RightMouse>", { desc = "Menu key as right mouse (F29 fallback)" })
