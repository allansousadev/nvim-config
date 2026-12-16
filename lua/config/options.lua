-- Opções carregadas antes do LazyVim (complementam os defaults)
local opt = vim.opt

opt.relativenumber = true
opt.scrolloff = 8
opt.colorcolumn = "100"

-- Quebra visual de linhas longas (não altera o arquivo)
opt.wrap = true
opt.linebreak = true -- quebra em palavras, não no meio
opt.breakindent = true -- continuação mantém a indentação
opt.showbreak = "↪ "

-- Largura usada por gw/gq quando o buffer não define textwidth
vim.g.wrap_width = 100
