-- Autocompletion system

return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- LSP source for nvim-cmp
    "hrsh7th/cmp-buffer",   -- Sugere palavras do arquivo atual
    "hrsh7th/cmp-path",     -- Sugere caminhos de arquivos/pastas
    "L3MON4D3/LuaSnip",     -- Engine de Snippets (necessário para o cmp)
    "saadparwaiz1/cmp_luasnip",
    "rafamadriz/friendly-snippets", -- Snippets prontos tipo VS Code
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    -- Carrega os snippets do friendly-snippets
    require("luasnip.loaders.from_vscode").lazy_load()

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(), -- Força abrir o menu
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter aceita a sugestão
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          else
            fallback() -- Isso permite que o tabout.nvim ou o Tab normal funcione
          end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          else
            fallback()
          end
        end, { "i", "s" }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- Se você tiver LSP (em breve)
        { name = "luasnip" },  -- Sugere snippets
      }, {
        { name = "buffer" },   -- AQUI está o que você quer: palavras do arquivo!
        { name = "path" },     -- Caminhos de arquivos
      }),
    })

    -- Integração com o nvim-autopairs
    local ok, cmp_autopairs = pcall(require, "nvim-autopairs.completion.cmp")
    if ok then
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
  end,
}
