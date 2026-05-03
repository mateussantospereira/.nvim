-- LSP
return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp", -- Permite que o LSP mande sugestões para o seu menu de completamento
    },
    config = function()
      -- 1. Configura o Mason (Interface para instalar os servidores)
      require("mason").setup({
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
          }
        }
      })

      -- 2. Configura o Mason-LSPConfig (Instalação automática)
      require("mason-lspconfig").setup({
        -- Coloque aqui as linguagens que você quer que ele instale sozinho
        ensure_installed = {
            -- Web Development
            "html",
            "cssls",
            "ts_ls",
            "eslint",
            -- "tailwindcss",
            "emmet_ls",
            
            -- Scripts e Backend
            "pyright",    -- Python
            "lua_ls",     -- Lua
            -- "gopls",      -- Go
            -- "phpactor",   -- PHP
            -- "ruby_ls",    -- Ruby
            
            -- Sistemas e Performance
            -- "clangd",         -- C / C++
            -- "rust_analyzer",  -- Rust
            -- "jdtls",          -- Java
            -- "csharp_ls",      -- C#
            
            -- Mobile
            -- "kotlin_language_server", -- Kotlin
            -- "dartls",                 -- Dart / Flutter

            -- Infra e Dados
            "bashls",     -- Bash / Shell
            -- "dockerls",   -- Docker
            -- "yamlls",     -- YAML
            "jsonls",     -- JSON
            "sqls",       -- SQL
            "terraformls" -- Terraform
        },
        automatic_installation = true,
        automatic_enable = true,
      })

      -- Configura formatadores no Mason
      local mr = require("mason-registry")
      local formatters = { "prettier", "stylua" }
      for _, tool in ipairs(formatters) do
        local p = mr.get_package(tool)
        if not p:is_installed() then
          p:install()
        end
      end

      -- 3. Configura como o Neovim conversa com cada servidor
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Atalhos para usar quando o LSP estiver ativo
      local on_attach = function(_, bufnr)
        local opts = { buffer = bufnr, remap = false }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)      -- 'gd' vai para a definição da função
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)            -- 'K' mostra a documentação no popup
        vim.keymap.set("n", "rn", vim.lsp.buf.rename, opts)  -- Renomeia a variável em todo o projeto
        vim.keymap.set("n", "ca", vim.lsp.buf.code_action, opts) -- Sugere correções (Quick Fix)
      end

      -- Aplica as configurações globais para todos os servidores (Nativo do Neovim 0.11+)
      vim.lsp.config("*", {
        on_attach = on_attach,
        capabilities = capabilities,
      })
    end,
  },
}
