

-- Transparent background
vim.cmd [[
  highlight Normal guibg=none
  highlight NonText guibg=none
]]


-- Line numbers
vim.opt.number = true         -- absolute line numbers
vim.opt.relativenumber = false -- relative numbers (optional but useful)

-- Tabs & indentation (4 spaces)
vim.opt.tabstop = 4       -- number of spaces a <Tab> counts for
vim.opt.shiftwidth = 4    -- size of an indent
vim.opt.expandtab = true  -- convert tabs to spaces
vim.opt.smartindent = true
vim.opt.wrap = false

-- Clipboard (system clipboard)
vim.opt.clipboard = "unnamedplus"

-- Search behavior
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.scrolloff = 16

-- Better splits
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.swapfile = false

