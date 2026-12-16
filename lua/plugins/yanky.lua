-- Colar reindentando: p/P no modo normal aplicam `=` no texto colado,
-- ajustando a indentação ao contexto do destino. Visual mantém o padrão.
return {
  "gbprod/yanky.nvim",
  keys = {
    { "p", "<Plug>(YankyPutAfterFilter)", mode = "n", desc = "Put After (reindent)" },
    { "P", "<Plug>(YankyPutBeforeFilter)", mode = "n", desc = "Put Before (reindent)" },
    { "p", "<Plug>(YankyPutAfter)", mode = "x", desc = "Put Text After Cursor" },
    { "P", "<Plug>(YankyPutBefore)", mode = "x", desc = "Put Text Before Cursor" },
  },
}
