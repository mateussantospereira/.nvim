return {
  -- 1. Flatten (Mantido pois é essencial para o workflow)
  {
    "willothy/flatten.nvim",
    config = true,
    lazy = false,
    priority = 1001,
  },

  -- 2. FTerm: Alternativa minimalista e extremamente rápida
  {
    "numToStr/FTerm.nvim",
    config = function()
      local fterm = require("FTerm")

      fterm.setup({
        border = "rounded",
        dimensions = {
          height = 0.8,
          width = 0.8,
        },
      })

      -- Atalhos para abrir/fechar
      vim.keymap.set("n", "<C-k>", function() fterm.toggle() end)
      vim.keymap.set("t", "<C-k>", function() fterm.toggle() end)

      -- Garantir modo de inserção ao abrir o terminal do FTerm
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "term://*FTerm*",
        callback = function()
          vim.cmd("startinsert")
        end,
      })
    end,
  },
}
