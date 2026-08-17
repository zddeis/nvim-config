vim.g.mapleader = " "

vim.keymap.set("n", "\\", vim.cmd.Ex)

-- Telescope
vim.keymap.set("n", "<leader>\\", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>e", "<cmd>Telescope find_files<CR>", { desc = "Find files" })

vim.keymap.set("n", "<leader>E", "<cmd>Telescope find_files cwd=~<CR>", { desc = "Find files from home" })
vim.keymap.set("n", "<leader>r", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
vim.keymap.set("n", "<leader>t", "<cmd>Telescope<CR>", { desc = "Telescope picker selector" })
vim.keymap.set("n", "<leader>d", "<cmd>lua vim.lsp.buf.definition()<CR>", { desc = "Go to definition" })
vim.keymap.set("n", "<leader>p", "<cmd>lua require('menus').projects.select()<CR>", { desc = "Switch project" })
vim.keymap.set("n", "<leader>R", function()
	local shada = vim.fn.stdpath('data') .. '/shada/main.shada'
	os.rename(shada, shada .. '.' .. os.time() .. '.bak')
	vim.cmd('wshada!')
	vim.cmd('rshada!')
	vim.schedule(function()
		vim.cmd('silent !' .. vim.v.progname)
		vim.cmd('qa!')
	end)
end, { desc = "Clear recent files and restart" })


-- Clipboard
vim.keymap.set("v", "<C-S-c>", '"+y', { desc = "Yank to clipboard" })
vim.keymap.set("n", "<C-S-c>", '"+yy', { desc = "Yank line to clipboard" })

vim.keymap.set("v", "<C-S-x>", '"+d', { desc = "Cut to clipboard" })
vim.keymap.set("n", "<C-S-x>", '"+dd', { desc = "Cut line to clipboard" })


-- Menu key as right mouse button
vim.keymap.set({"n", "v", "i"}, "<Menu>", "<RightMouse>", { desc = "Menu key as right mouse" })
vim.keymap.set({"n", "v", "i"}, "<F29>", "<RightMouse>", { desc = "Menu key as right mouse (F29 fallback)" })

-- Multi Cursor
vim.keymap.set("n", "<C-d>", "<cmd>call vm#commands#ctrln(1)<CR>", { desc = "Multi-cursor: find word under cursor" })
