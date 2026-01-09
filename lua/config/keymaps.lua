local keymap = vim.keymap

-- File Explorer
keymap.set("n", "<leader>e", ":NvimTreeFocus<CR>", { desc = "Focus File Explorer" })
keymap.set("n", "<leader>w", ":w<CR>")
keymap.set("n", "<leader>q", ":q<CR>")
keymap.set("n", "<leader>h", ":nohl<CR>", { desc = "Clear Highlights" })

-- Telescope
local builtin = require('telescope.builtin')
keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Find Files" })
keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Live Grep" })

-- Bufferline Navigation (Browser-like Tab switching)
keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "Next Tab" })
keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "Previous Tab" })

-- Close current buffer (Close "Tab")
keymap.set("n", "<leader>x", ":Bdelete<CR>", { desc = "Close Current Tab (Preserve Layout)" })

-- Move Tabs (Re-order them)
keymap.set("n", "<leader>mn", ":BufferLineMoveNext<CR>", { desc = "Move Tab Right" })
keymap.set("n", "<leader>mp", ":BufferLineMovePrev<CR>", { desc = "Move Tab Left" })

-- Navigate between windows easily
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move focus to left window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move focus to right window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move focus to bottom window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move focus to top window" })