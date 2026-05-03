-- Opções

local opt = vim.opt

-- Interface
opt.number = true             -- Linhas numeradas
opt.relativenumber = true     -- Números relativos
opt.cursorline = true         -- Destaca a linha atual
opt.termguicolors = true      -- Cores modernas (24-bit)
opt.splitbelow = true         -- Abre horizontal splits embaixo
opt.wrap = false              -- Não quebra linha automaticamente

-- Indentação
opt.tabstop = 4               -- Tab vale 4 espaços
opt.shiftwidth = 4            -- Indentação vale 4 espaços
opt.expandtab = true          -- Converte Tab em espaços
opt.smartindent = true        -- Indentação inteligente

-- Busca
opt.hlsearch = true           -- Destaca buscas
opt.ignorecase = true         -- Ignora maiúsculas na busca
opt.smartcase = true          -- Se usar maiúscula na busca, ele respeita

-- Sistema
opt.clipboard = "unnamedplus" -- Clipboard do sistema
opt.encoding = "utf-8"
opt.backupcopy = "yes"

-- Tecla líder (Leader Key)
vim.g.mapleader = " "         -- Define o Espaço como tecla principal
