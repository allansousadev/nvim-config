-- Colar reindentando: p/P no modo normal aplicam `=` no texto colado,
-- ajustando a indentação ao contexto do destino. Visual mantém o padrão.
-- Em linguagens sensíveis à indentação (vim.g.indent_sensitive_ft) cola sem reindentar.
local function put(after)
  return function()
    local sensitive = (vim.g.indent_sensitive_ft or {})[vim.bo.filetype]
    if sensitive then
      return after and "<Plug>(YankyPutAfter)" or "<Plug>(YankyPutBefore)"
    end
    return after and "<Plug>(YankyPutAfterFilter)" or "<Plug>(YankyPutBeforeFilter)"
  end
end

return {
  "gbprod/yanky.nvim",
  keys = {
    { "p", put(true), mode = "n", expr = true, desc = "Put After (reindent)" },
    { "P", put(false), mode = "n", expr = true, desc = "Put Before (reindent)" },
    { "p", "<Plug>(YankyPutAfter)", mode = "x", desc = "Put Text After Cursor" },
    { "P", "<Plug>(YankyPutBefore)", mode = "x", desc = "Put Text Before Cursor" },
  },
}
