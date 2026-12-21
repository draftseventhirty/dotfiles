-- ~/.config/nvim/lua/plugins/tree-sitter.lua
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    -- The new API configures treesitter directly via main module
    require("nvim-treesitter").setup({
      -- Add languages you want installed here
      ensure_installed = { "lua", "vim", "vimdoc", "query", "javascript", "typescript", "python", "go", "zig", "c" },
      sync_install = false,
      highlight = { enable = true },
      indent = { enable = true },
    })

    -- Auto-close and auto-rename HTML/JSX tags
    require("nvim-ts-autotag").setup({
      opts = {
        enable = true,
      },
    })
  end,
}
