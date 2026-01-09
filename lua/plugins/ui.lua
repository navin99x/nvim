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
  -- Bufferline (The "Tab" Bar)
  {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    after = "tokyonight.nvim", -- Ensure theme loads first for colors
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers", -- show open files
          separator_style = "slant",
          show_buffer_close_icons = true,
          show_close_icon = true,
          -- This offset ensures the bufferline starts after the file explorer
          offsets = {
            {
              filetype = "NvimTree",
              text = "File Explorer",
              text_align = "left",
              separator = true,
            }
          },
        }
      })
    end,
  },
-- File Explorer
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filters = {
          dotfiles = true, -- Set to true to hide hidden files by default
          git_ignored = true, -- Also hides files ignored by git
      },
      view = {
        width = 30,
        side = "left",
      },
    },
  },
  -- Fuzzy Finder
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  -- Smart buffer deletion (prevents layout collapse)
  {
    "famiu/bufdelete.nvim",
  }
}