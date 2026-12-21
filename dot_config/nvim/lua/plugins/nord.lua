return {
  {
    "shaunsingh/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Example configuration adjustments for the Lua port
      vim.g.nord_contrast = true
      vim.g.nord_borders = true
      vim.g.nord_disable_background = false

      -- Activate
      vim.cmd([[colorscheme nord]])
    end,
  }
}

