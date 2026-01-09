local keymap = vim.keymap

-- File Explorer
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle Explorer" })

-- Telescope
local builtin = require('telescope.builtin')
keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Find Files" })
keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Live Grep" })