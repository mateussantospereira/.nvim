return {
  -- 1. nvim-autopairs: Fecha parênteses, aspas, etc. automaticamente
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup({
        check_ts = true, -- Usa Treesitter para ser mais inteligente
        disable_filetype = { "TelescopePrompt" },
      })
    end,
  },

  -- 2. tabout.nvim: Permite sair de dentro de () ou "" usando a tecla TAB
  {
    "abecodes/tabout.nvim",
    event = "InsertEnter",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "L3MON4D3/LuaSnip",
      "hrsh7th/nvim-cmp",
    },
    config = function()
      require("tabout").setup({
        tabkey = "<Tab>", -- Tecla para pular para fora
        backtabkey = "<S-Tab>", -- Shift+Tab pula para trás
        act_as_tab = true, -- Se não houver nada para pular, age como um Tab normal
        completion = true, -- Integra com o menu de sugestões
      })
    end,
  },
}
