return {
  -- Snacks explorer (LazyVim's default file explorer)
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            layout = { layout = { position = "right" } },
          },
        },
      },
    },
  },

  -- neo-tree (only applies if you use the neo-tree extra)
  {
    "nvim-neo-tree/neo-tree.nvim",
    optional = true,
    opts = {
      window = { position = "right" },
    },
  },
}
