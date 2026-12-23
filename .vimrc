vim9script

# BASIC CONFIGURATION
set number
set showmatch
set hlsearch
set smartcase
set ignorecase
set incsearch
set autoindent
set shiftwidth=2
set smarttab
set expandtab
set softtabstop=2
set undolevels=2000
set undoreload=20000
set updatetime=300
set termguicolors
set autoread
set autowriteall
set laststatus=2
filetype indent plugin on
syntax on
set signcolumn=yes
set backup
set writebackup
set backupdir=$HOME/.vim/backup//
set swapfile
set directory=$HOME/.vim/swap//
set undofile
set undodir=$HOME/.vim/undo//
set noshowmode
set cursorline

# PACKADD
packadd! comment
packadd! matchit

# AUTOCLOSE BRACKETS, QUOTES, PARENTESIS, ETC.
inoremap " ""<left>
inoremap ' ''<left>
inoremap { {}<left>
inoremap [ []<left>
inoremap ( ()<left>
inoremap ` ``<left>
inoremap <expr> ) getline('.')[col('.') - 1] == ')' ? "\<Right>" : ')'
inoremap <expr> ] getline('.')[col('.') - 1] == ']' ? "\<Right>" : ']'
inoremap <expr> } getline('.')[col('.') - 1] == '}' ? "\<Right>" : '}'

# STATUSLINE
const MODES: dict<string> = {
  n: 'NORMAL',
  v: 'VISUAL',
  V: 'V-LINE',
  ["\<C-V>"]: 'V-BLOCK',
  s: 'SELECT',
  S: 'S-LINE',
  ["\<C-S>"]: 'S-BLOCK',
  i: 'INSERT',
  R: 'REPLACE',
  c: 'COMMAND',
  '!': 'SHELL',
  t: 'TERMINAL',
}

def g:CompactStatus(): string
  const m = mode(1)
  const label = m =~# '^no' ? 'OP-PENDING'
    : m =~# '^Rv' ? 'V-REPLACE'
    : get(MODES, m[0], m[0])
  const ft = empty(&filetype) ? 'none' : &filetype
  return $' {label} │ %f %m │ {ft} │ %=L %l/%L │ C %c │ %p%% '
enddef
set statusline=%!CompactStatus()

# THEME
set background=dark
g:gruvbox_bold = 1
g:gruvbox_italic = 1
g:gruvbox_contrast_dark = 'soft'
colorscheme gruvbox
highlight signcolumn ctermbg=NONE guibg=NONE

# THEME LSP
highlight LspDiagInlineError ctermbg=NONE guibg=NONE ctermfg=RED guifg=RED
highlight LspDiagInlineHint ctermbg=NONE guibg=NONE ctermfg=CYAN guifg=CYAN
highlight LspDiagInlineInfo ctermbg=NONE guibg=NONE ctermfg=MAGENTA guifg=MAGENTA
highlight LspDiagInlineWarning ctermbg=NONE guibg=NONE ctermfg=YELLOW guifg=YELLOW

highlight LspDiagSignErrorText ctermbg=NONE guibg=NONE ctermfg=RED guifg=RED
highlight LspDiagSignHintText ctermbg=NONE guibg=NONE ctermfg=CYAN guifg=CYAN
highlight LspDiagSignInfoText ctermbg=NONE guibg=NONE ctermfg=MAGENTA guifg=MAGENTA
highlight LspDiagSignWarningText ctermbg=NONE guibg=NONE ctermfg=YELLOW guifg=YELLOW

highlight LspDiagVirtualTextError ctermbg=NONE guibg=NONE ctermfg=RED guifg=RED
highlight LspDiagVirtualTextHint ctermbg=NONE guibg=NONE ctermfg=CYAN guifg=CYAN
highlight LspDiagVirtualTextInfo ctermbg=NONE guibg=NONE ctermfg=MAGENTA guifg=MAGENTA
highlight LspDiagVirtualTextWarning ctermbg=NONE guibg=NONE ctermfg=YELLOW guifg=YELLOW

highlight LspInlayHintsParam ctermbg=NONE guibg=NONE ctermfg=GREY guifg=GREY
highlight LspInlayHintsType ctermbg=NONE guibg=NONE ctermfg=GREY guifg=GREY

# FUZZBOX KEYMAP
nnoremap <silent> <leader>fb :FuzzyBuffers<CR>
nnoremap <silent> <leader>ff :FuzzyFiles<CR>
nnoremap <silent> <leader>fg :FuzzyGrep<CR>
nnoremap <silent> <leader>fh :FuzzyHelp<CR>
nnoremap <silent> <leader>fi :FuzzyInBuffer<CR>
nnoremap <silent> <leader>fr :FuzzyMru<CR>
nnoremap <silent> <leader>fp :FuzzyPrevious<CR>
nnoremap <silent> <leader>fq :FuzzyQuickfix<CR>

# LSP KEYMAP
nnoremap <silent> gd :LspGotoDefinition<cr>
nnoremap <silent> K  :LspHover<cr>
nnoremap <silent> [d :LspDiag prev<cr>
nnoremap <silent> ]d :LspDiag next<cr>
nnoremap <silent> <leader>rn :LspRename<cr>
nnoremap <silent> <leader>ca :LspCodeAction<cr>
nnoremap <silent> <leader>sr :LspShowReferences<cr>
nnoremap <silent> <leader>gi :LspGotoImpl<cr>
nnoremap <silent> <leader>pi :LspPeekImpl<cr>
nnoremap <silent> <leader>fc :LspFormat<cr>

# RESET SEMANTIC HIGHLIGHT
def ResetSemanticHighlight(): void
  const view = winsaveview()
  silent! execute $'keepjumps edit {fnameescape(expand("%:p"))}'
  winrestview(view)
enddef
nnoremap <silent> <leader>sh <ScriptCmd>ResetSemanticHighlight()<CR>

# LSP
var lspOpts = {
  aleSupport: false,
  autoComplete: true,
  autoHighlight: true,
  autoHighlightDiags: true,
  autoPopulateDiags: false,
  completionMatcher: 'case',
  completionMatcherValue: 1,
  diagSignErrorText: '■',
  diagSignHintText: '◆',
  diagSignInfoText: '●',
  diagSignWarningText: '▲',
  echoSignature: false,
  hideDisabledCodeActions: false,
  highlightDiagInline: true,
  hoverInPreview: false,
  completionInPreview: false,
  closePreviewOnComplete: true,
  ignoreMissingServer: false,
  keepFocusInDiags: true,
  keepFocusInReferences: true,
  completionTextEdit: true,
  diagVirtualTextAlign: 'above',
  diagVirtualTextWrap: 'default',
  noNewlineInCompletion: false,
  maxDiagnostics: 200,
  omniComplete: null,
  omniCompleteAllowBare: false,
  onTypeFormatting: false,
  outlineOnRight: false,
  outlineWinSize: 20,
  popupBorder: true,
  popupBorderHighlight: 'Title',
  popupBorderHighlightPeek: 'Special',
  popupBorderSignatureHelp: false,
  popupHighlightSignatureHelp: 'Pmenu',
  popupHighlight: 'Normal',
  semanticHighlight: true,
  showDiagInBalloon: false,
  showDiagInPopup: false,
  showDiagOnStatusLine: false,
  showDiagWithSign: true,
  showDiagWithVirtualText: true,
  showInlayHints: true,
  showSignature: true,
  showSignatureDocs: false,
  snippetSupport: true,
  ultisnipsSupport: false,
  useBufferCompletion: false,
  usePopupInCodeAction: false,
  useQuickfixForLocations: false,
  vsnipSupport: true,
  bufferCompletionTimeout: 100,
  customCompletionKinds: false,
  completionKinds: {},
  filterCompletionDuplicates: false,
  condensedCompletionMenu: false,
  documentationFormat: ['markdown', 'plaintext'],
}

var lspServers = [
  {
    name: 'gopls',
    filetype: ['go'],
    path: 'gopls',
    args: ['serve'],
    syncInit: true,
    initializationOptions: {
      hints: {
        assignVariableTypes: true,
        constantValues: true,
        functionTypeParameters: true,
        parameterNames: true,
      },
    },
  },
  {
    name: 'python_ls',
    filetype: ['python'],
    path: 'basedpyright-langserver',
    args: ['--stdio'],
    rootSearch: ['pyproject.toml'],
    initializationOptions: {
      settings: {
        basedpyright: {
          analysis: {
            autoSearchPaths: true,
            diagnosticMode: 'openFilesOnly'
          },
          disableTaggedHint: true
        }
      }
    }
  },
  {
    name: 'ruff',
    filetype: ['python'],
    path: 'ruff',
    args: ['server'],
    rootSearch: ['pyproject.toml']
  },
  {
    name: 'ts_ls',
    filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
    path: 'typescript-language-server',
    args: ['--stdio'],
    rootSearch: ['jsconfig.json', 'tsconfig.json', 'package.json'],
    initializationOptions: {
      preferences: {
        includeInlayParameterNameHints: 'literals', 
        includeInlayParameterNameHintsWhenArgumentMatchesName: false,
        includeInlayFunctionParameterTypeHints: false,
        includeInlayVariableTypeHints: false,
        includeInlayVariableTypeHintsWhenTypeMatchesName: false,
        includeInlayPropertyDeclarationTypeHints: false,
        includeInlayFunctionLikeReturnTypeHints: true,
        includeInlayEnumMemberValueHints: true,
      },
    },
  },
  {
    name: 'biome',
    filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'html', 'css', 'scss', 'json', 'jsonc'],
    path: 'biome',
    args: ['lsp-proxy'],
    rootSearch: ['biome.json']
  },
  {
    name: 'html_ls',
    filetype: ['html'],
    path: 'vscode-html-language-server',
    args: ['--stdio'],
    initializationOptions: {
      configurationSection: ['html', 'css', 'javascript'],
      embeddedLanguages: {
        css: true,
        javascript: true
      },
      provideFormatter: false
    }
  },
  {
    name: 'css_ls',
    filetype: ['css', 'scss', 'less'],
    path: 'vscode-css-language-server',
    args: ['--stdio'],
    initializationOptions: {
      provideFormatter: false,
      settings: {
        css: {
          validate: true
        },
        less: {
          validate: true
        },
        scss: {
          validate: true
        }
      }
    }
  },
  {
    name: 'json_ls',
    filetype: ['json', 'jsonc'],
    path: 'vscode-json-language-server',
    args: ['--stdio'],
    initializationOptions: {
      provideFormatter: false
    }
  },
  {
    name: 'yaml_ls',
    filetype: ['yaml'],
    path: 'yaml-language-server',
    args: ['--stdio'],
    initializationOptions: {
      settings: {
        yaml: {
          format: {
            enable: true
          }
        }
      }
    }
  },
  {
    name: 'taplo',
    filetype: ['toml'],
    path: 'taplo',
    args: ['lsp', 'stdio'],
    rootSearch: ['.']
  }
]
augroup LspClientInit
  autocmd!
  autocmd User LspSetup call LspOptionsSet(lspOpts)
  autocmd User LspSetup call LspAddServer(lspServers)
augroup END
