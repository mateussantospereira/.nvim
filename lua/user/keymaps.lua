-- Atalhos

local keymap = vim.keymap.set

-- Comandos rápidos
keymap("n", "<C-s>", ":w<CR>", { desc = "Salvar com Ctrl+S" })
keymap("n", "<C-q>", ":q!<CR>", { desc = "Sair sem salvar" })

-- Terminal e Navegação
keymap("n", "tr", ":Neotree toggle<CR>", { desc = "Abrir Explorer" })

-- Sair do modo terminal com Esc
keymap("t", "<Esc>", [[<C-\><C-n>]])

-- Telescope
vim.keymap.set('n', 'fr', ':Telescope find_files<CR>', { desc = 'Telescope find files' })
vim.keymap.set('n', 'de', ':Telescope live_grep<CR>', { desc = 'Telescope live grep' })
vim.keymap.set('n', 'bt', ':Telescope current_buffer_fuzzy_find<CR>', { desc = 'Telescope buffers' })
