return {
  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      transparent = true,
      theme = "wave",
    },
  },
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      transparent = true,
      style = "night",
    },
  },
  {
    "EdenEast/nightfox.nvim",
    lazy = true,
    opts = {
      options = {
        transparent = true,
      },
    },
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = {
      styles = {
        transparency = true,
      },
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
    opts = {
      transparent_background = true,
      flavour = "mocha",
    },
  },
  {
    "ribru17/bamboo.nvim",
    lazy = true,
    opts = {
      transparent = true,
      style = "vulgaris",
    },
  },
  {
    "navarasu/onedark.nvim",
    lazy = true,
    opts = {
      style = "darker",
      transparent = true,
    },
  },
  {
    "Shatur/neovim-ayu",
    lazy = true,
    config = function()
      require("ayu").setup({
        mirage = true,
        terminal = true,
        overrides = {
          Normal = { bg = "None" },
          NormalFloat = { bg = "None" },
          SignColumn = { bg = "None" },
          EndOfBuffer = { bg = "None" },
        },
      })
    end,
  },
  {
    "Mofiqul/dracula.nvim",
    lazy = true,
    opts = {
      transparent_bg = true,
    },
  },
  {
    "marko-cerovac/material.nvim",
    lazy = true,
    init = function()
      vim.g.material_style = "deep ocean"
    end,
    opts = {
      disable = {
        background = true,
      },
    },
  },
  {
    "sainnhe/edge",
    lazy = true,
    init = function()
      vim.g.edge_style = "neon"
      vim.g.edge_transparent_background = 2
    end,
  },
  {
    "sainnhe/gruvbox-material",
    lazy = true,
    init = function()
      vim.g.gruvbox_material_background = "hard"
      vim.g.gruvbox_material_foreground = "material"
      vim.g.gruvbox_material_transparent_background = 2
    end,
  },
  {
    "sainnhe/everforest",
    lazy = true,
    init = function()
      vim.g.everforest_transparent_background = 2
      vim.g.everforest_background = "hard"
    end,
  },
  {
    "sainnhe/sonokai",
    lazy = true,
    init = function()
      vim.g.sonokai_style = "shusia"
      vim.g.sonokai_transparent_background = 2
    end,
  },
}
