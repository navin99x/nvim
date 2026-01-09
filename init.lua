-- Set leader key to space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load options (your sane defaults)
require("config.options")

-- Bootstrap lazy.nvim (plugin manager)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Initialize lazy with the plugins directory
require("lazy").setup("plugins")

-- Load keymaps
require("config.keymaps")