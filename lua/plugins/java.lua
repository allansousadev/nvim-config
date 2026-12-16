-- jdtls via sistema (brew/dnf) em vez do Mason: o pacote do Mason baixa snapshots do Eclipse
-- que são removidos do servidor (404), e o mason-lspconfig mostra
-- "failed to install jdtls" ao abrir qualquer arquivo.
-- Requisito: `brew install jdtls` (ou equivalente) com `jdtls` no PATH.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        jdtls = { mason = false },
      },
    },
  },
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- Remove o javaagent do lombok se o jar não existir (só vem no pacote do Mason)
      opts.cmd = vim.tbl_filter(function(arg)
        local jar = arg:match("^%-%-jvm%-arg=%-javaagent:(.+)$")
        return not jar or vim.uv.fs_stat(jar) ~= nil
      end, opts.cmd or { vim.fn.exepath("jdtls") })
    end,
  },
}
