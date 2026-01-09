return {
  -- Tokyo Night Theme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme tokyonight]])
    end,
  },
  -- Icons
  { "nvim-tree/nvim-web-devicons", lazy = true },
  -- File Explorer
  {
    "nvim-tree/nvim-tree.lua",
    opts = {}, -- This is shorthand for setup({})
  },
  -- Fuzzy Finder
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
}