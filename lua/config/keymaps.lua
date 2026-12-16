vim.keymap.set({ "n", "i" }, "<C-s>", "<cmd>write<cr>", { desc = "Save file" })
vim.keymap.set("n", "<C-p>", function() Snacks.picker.files() end, { desc = "Find files" })
vim.keymap.set("n", "<C-b>", function() Snacks.explorer() end, { desc = "Toggle explorer" })

-- Paste do terminal (Ctrl+Shift+V) com múltiplas linhas: reindenta o bloco ao final
vim.paste = (function(orig)
  return function(lines, phase)
    local ok = orig(lines, phase)
    if (phase == -1 or phase == 3) and vim.bo.modifiable and vim.bo.buftype == "" then
      vim.schedule(function()
        if vim.fn.line("'[") ~= vim.fn.line("']") then
          vim.cmd("silent! normal! `[=`]")
        end
      end)
    end
    return ok
  end
end)(vim.paste)
