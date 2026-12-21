return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- Packs file icons
  event = "VeryLazy", -- Optimizes startup time
  opts = {
    options = {
      theme = "auto", -- Syncs automatically with active colorscheme
      component_separators = { left = '', right = ''},
      section_separators = { left = '', right = ''},
      globalstatus = true, -- Single statusline at the bottom
    },
    sections = {
      lualine_a = {'mode'},
      lualine_b = {'branch', 'diff', 'diagnostics'},
      lualine_c = {'filename'},
      lualine_x = {'encoding', 'fileformat', 'filetype'},
      lualine_y = {'progress'},
      lualine_z = {'location'}
    },
  },
}

