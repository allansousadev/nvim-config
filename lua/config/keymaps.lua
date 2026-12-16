vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>write<cr>", { desc = "Save file" })
vim.keymap.set("n", "<C-p>", function() Snacks.picker.files() end, { desc = "Find files" })
vim.keymap.set("n", "<C-b>", function() Snacks.explorer() end, { desc = "Toggle explorer" })

-- Linguagens em que a indentação tem significado: nunca reindentar automaticamente
vim.g.indent_sensitive_ft = { python = true, yaml = true, make = true, haskell = true }

local function wrap_width()
  return vim.bo.textwidth > 0 and vim.bo.textwidth or (vim.g.wrap_width or 100)
end

-- Quebra uma linha longa em várias, por palavras, mantendo a indentação inicial
local function split_line(line, width)
  local indent = line:match("^%s*")
  local out, cur = {}, indent
  for word in line:gmatch("%S+") do
    if cur ~= indent and vim.api.nvim_strwidth(cur .. " " .. word) > width then
      out[#out + 1] = cur
      cur = indent .. word
    else
      cur = cur == indent and (indent .. word) or (cur .. " " .. word)
    end
  end
  out[#out + 1] = cur
  return out
end

-- Quebra em colunas as linhas longas entre s..e (cada linha separada; não junta linhas)
local function hard_wrap(s, e)
  local width = wrap_width()
  local lines = vim.api.nvim_buf_get_lines(0, s - 1, e, false)
  local out = {}
  for _, l in ipairs(lines) do
    if vim.api.nvim_strwidth(l) > width then
      vim.list_extend(out, split_line(l, width))
    else
      out[#out + 1] = l
    end
  end
  vim.api.nvim_buf_set_lines(0, s - 1, e, false, out)
end

-- Linha longa de texto corrido (não código): muitas palavras e sem símbolos de código
local function is_long_prose(l, width)
  if vim.api.nvim_strwidth(l) <= width then
    return false
  end
  local _, words = l:gsub("%S+", "")
  return words >= 8 and not l:find("[{};=<>|`$\\]")
end

-- Quebrar em colunas manualmente: último texto colado (normal) ou seleção (visual)
vim.keymap.set("n", "<leader>cw", function()
  hard_wrap(vim.fn.line("'["), vim.fn.line("']"))
end, { desc = "Wrap last paste in columns" })
vim.keymap.set("x", "<leader>cw", function()
  local s, e = vim.fn.line("v"), vim.fn.line(".")
  if s > e then
    s, e = e, s
  end
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
  hard_wrap(s, e)
end, { desc = "Wrap selection in columns" })

-- Paste do terminal (Ctrl+Shift+V):
--   texto corrido com linhas longas: quebra em colunas
--   código com várias linhas: reindenta (exceto linguagens sensíveis à indentação)
local paste_start
vim.paste = (function(orig)
  return function(lines, phase)
    if phase == -1 or phase == 1 then
      paste_start = vim.fn.line(".")
    end
    local ok = orig(lines, phase)
    if (phase == -1 or phase == 3) and vim.bo.modifiable and vim.bo.buftype == "" then
      local s, e = paste_start or vim.fn.line("."), vim.fn.line(".")
      vim.schedule(function()
        local width = wrap_width()
        local prose = false
        for _, l in ipairs(vim.api.nvim_buf_get_lines(0, s - 1, e, false)) do
          if is_long_prose(l, width) then
            prose = true
            break
          end
        end
        if prose then
          hard_wrap(s, e)
        elseif s ~= e and not vim.g.indent_sensitive_ft[vim.bo.filetype] then
          vim.cmd(("silent! keepjumps normal! %dG=%dG"):format(s, e))
        end
      end)
    end
    return ok
  end
end)(vim.paste)
