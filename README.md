# nvim-config

Configuração pessoal do Neovim baseada em [LazyVim](https://www.lazyvim.org/), montada como IDE para
TypeScript/React/Next.js, NestJS + Prisma, PHP/Laravel, Vue, Java, Docker, YAML/Ansible, SQL e Markdown.

## Requisitos

| Ferramenta | Versão / observação |
| --- | --- |
| Neovim | >= 0.11 (testado em 0.13.0) |
| git | clone dos plugins |
| Compilador C (`gcc`/`clang`) + `make` | parsers do Treesitter |
| `tree-sitter` CLI | instalado pelo Mason automaticamente |
| `ripgrep` (`rg`), `fd` | busca (picker) |
| `lazygit` | opcional, `<leader>gg` |
| Node.js (LTS) + npm | LSPs e formatters em JS (vtsls, prettier, eslint, tailwind...) |
| Python 3 + pip | sqlfluff, ansible-lint |
| Java (JDK 21+) + `jdtls` | lang.java; `jdtls` instalado pelo sistema (`brew install jdtls`), não pelo Mason |
| PHP + Composer | phpactor, php-cs-fixer |
| Clipboard | Wayland: `wl-clipboard`; X11: `xclip` ou `xsel`; macOS: nativo |
| Nerd Font | ícones (ex.: JetBrainsMono Nerd Font) no terminal |

## Instalação manual

```bash
# 1. Backup da config atual (se existir)
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak

# 2. Clonar
git clone https://github.com/allansousadev/nvim-config.git ~/.config/nvim

# 3. Instalar plugins (versões travadas em lazy-lock.json)
nvim --headless "+Lazy! restore" +qa

# 4. Abrir o Neovim: Mason instala LSPs/formatters/linters e o Treesitter compila os parsers
nvim
```

Depois, dentro do Neovim:

- `:Lazy` — status dos plugins
- `:Mason` — LSPs/ferramentas instaladas
- `:LazyExtras` — ativar/desativar extras
- `:checkhealth` — diagnóstico

## Instalação via agentes (Claude Code, Codex, Gemini CLI, Cursor etc.)

Cole o prompt abaixo no agente, na máquina de destino:

```text
Instale a configuração de Neovim do repositório https://github.com/allansousadev/nvim-config
seguindo o README.md dele:
1. Verifique os requisitos da tabela "Requisitos" e instale os que faltarem com o gerenciador
   de pacotes do sistema (dnf/apt/brew). Peça confirmação antes de usar sudo.
2. Faça backup (mv para *.bak) de ~/.config/nvim, ~/.local/share/nvim, ~/.local/state/nvim e
   ~/.cache/nvim, se existirem. Nunca apague sem backup.
3. Clone o repositório em ~/.config/nvim.
4. Rode: nvim --headless "+Lazy! restore" +qa
5. Abra um arquivo .ts em modo headless e aguarde o Mason concluir as instalações; depois liste
   os pacotes com require("mason-registry").get_installed_package_names().
6. Rode :checkhealth lazyvim em headless e reporte apenas WARNING/ERROR.
```

### Regras para agentes que editarem este repositório

- Extras do LazyVim ficam em `lazyvim.json` (mesmo formato que `:LazyExtras` grava).
- Plugins próprios/overrides: um arquivo por plugin em `lua/plugins/`.
- Opções em `lua/config/options.lua`; atalhos em `lua/config/keymaps.lua`.
- Após mudar plugins: `nvim --headless "+Lazy! sync" +qa` e commitar o `lazy-lock.json` junto.
- Não commitar segredos, tokens, caminhos de máquina ou config de projetos privados.

## Estrutura

```text
.
├── init.lua                 # bootstrap: require("config.lazy")
├── lazyvim.json             # extras ativos do LazyVim
├── lazy-lock.json           # versões travadas dos plugins
└── lua
    ├── config
    │   ├── lazy.lua         # setup do lazy.nvim + LazyVim
    │   ├── options.lua      # opções do editor
    │   └── keymaps.lua      # atalhos, paste reindentado e quebra em colunas
    └── plugins
        ├── vscode.lua       # tema vscode.nvim
        ├── yanky.lua        # p/P colam reindentando
        ├── java.lua         # jdtls do sistema (não Mason)
        └── disabled.lua     # temas padrão desativados
```

## Extras ativos

| Grupo | Extras |
| --- | --- |
| IA | `ai.claudecode` |
| Linguagens | `lang.typescript`, `lang.tailwind`, `lang.vue`, `lang.php`, `lang.prisma`, `lang.java`, `lang.docker`, `lang.yaml`, `lang.ansible`, `lang.json`, `lang.sql`, `lang.markdown` |
| Formatação / lint | `formatting.prettier`, `linting.eslint` |
| Debug / testes | `dap.core`, `test.core` |
| Edição | `coding.yanky`, `editor.harpoon2`, `editor.inc-rename`, `editor.mini-move`, `util.dot`, `util.mini-hipatterns` |

## Personalizações

- **Colar com indentação correta**: `p`/`P` no modo normal reindentam o texto colado conforme o
  destino (yanky `PutAfterFilter`). Colar pelo terminal (`Ctrl+Shift+V`) com várias linhas de código
  também reindenta. Em linguagens sensíveis à indentação (`python`, `yaml`, `make`, `haskell` —
  `vim.g.indent_sensitive_ft`) cola sem reindentar. No modo visual, `p`/`P` mantêm o padrão.
- **Colar texto corrido quebrando em colunas**: ao colar pelo terminal um texto com linhas longas
  de prosa (8+ palavras, sem símbolos de código), cada linha é quebrada por palavras na largura
  `textwidth` do buffer, ou `vim.g.wrap_width` (100). Linhas separadas não são juntadas.
- **Quebrar manualmente**: `<leader>cw` quebra em colunas o último texto colado (normal) ou a
  seleção (visual).
- **Quebra visual**: `wrap` + `linebreak` + `breakindent` — linhas longas aparecem quebradas na tela
  sem alterar o arquivo.
- **Histórico de yank**: `<leader>p`.
- **Opções**: números relativos, `scrolloff=8`, guia na coluna 100.
- **Tema**: `vscode.nvim` (tokyonight/catppuccin desativados).

## Atalhos próprios

| Atalho | Ação |
| --- | --- |
| `<C-s>` | Salvar (normal/insert) |
| `<C-p>` | Buscar arquivos |
| `<C-b>` | Alternar explorer |
| `<leader>cw` | Quebrar em colunas (último paste / seleção) |

Demais atalhos: padrão do LazyVim (`<leader>` = espaço; `<leader>?` mostra os mapeamentos do buffer).

## Problemas conhecidos

- **`mason-lspconfig.nvim failed to install jdtls`**: o pacote `jdtls` do Mason baixa snapshots do
  Eclipse que são removidos do servidor (`wget` exit code 8 / 404). Por isso `lua/plugins/java.lua`
  usa o `jdtls` do sistema (`mason = false`). Instale com `brew install jdtls` e confira
  `which jdtls`. Sem o pacote do Mason não há `lombok.jar`; o javaagent é omitido.
