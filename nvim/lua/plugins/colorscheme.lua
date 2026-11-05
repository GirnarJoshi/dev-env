return {

  -- Catppuccin (active theme)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "macchiato",
      -- latte = light mode
      -- frappe = medium light mode
      -- macchiato = medium mode
      -- mocha = dark mode
    },

    -- Gruvbox
    {
      "ellisonleao/gruvbox.nvim",
      priority = 1000,
      opts = {},
    },

    -- Miasma
    {
      "xero/miasma.nvim",
      lazy = false,
      priority = 1000,
    },

    -- Everforest
    {
      "neanias/everforest-nvim",
      version = false,
      lazy = false,
      priority = 1000,
      config = function()
        require("everforest").setup({
          background = "hard", -- "soft", "medium", or "hard"
        })
      end,
    },

    -- Bluloco
    {
      "uloco/bluloco.nvim",
      lazy = false,
      priority = 1000,
      dependencies = { "rktjmp/lush.nvim" },
      config = function()
        -- your optional config goes here, see below.
      end,
    },

    -- PaperColor
    {
      "NLKNguyen/papercolor-theme",
      lazy = false,
      priority = 1000, -- load before other plugins
    },

    -- Rose Pine
    {
      "rose-pine/neovim",
      name = "rose-pine",
      lazy = true,
      priority = 1000,
    },

    -- Set active colorscheme
    {
      "LazyVim/LazyVim",
      opts = {
        colorscheme = "bluloco",
      },
    },
  },
}
