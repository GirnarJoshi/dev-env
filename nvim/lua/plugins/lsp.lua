return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Use clangd installed by apt in the Docker image, not Mason's download
        clangd = { mason = false },
      },
    },
  },
}
