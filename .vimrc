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
set clipboard=unnamedplus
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

# EMMET KEYMAP
g:user_emmet_leader_key = '<c-e>'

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
    name: 'clangd',
    filetype: ['c', 'cpp'],
    path: 'clangd',
    rootSearch: ['compile_flags.txt']
  },
  {
    name: 'rust_ls',
    filetype: ['rust'],
    path: 'rust-analyzer',
    rootSearch: ['Cargo.toml', 'rust-analyzer.toml'],
    initializationOptions: {
      inlayHints: {
        typeHints: {
          enable: true
        },
        parameterHints: {
          enable: true
        }
      }
    }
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
    rootSearch: ['jsconfig.json', 'tsconfig.json', 'package.json']
  },
  {
    name: 'oxlint',
    filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
    path: 'oxlint',
    args: ['--lsp'],
    rootSearch: ['.oxlintrc.json']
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

# OXFMT CONFIGURATION
var active_jobs: dict<job> = {}
var error_popup_id: number = 0

def CloseErrorPopup(): void
    if error_popup_id != 0 && !empty(popup_getpos(error_popup_id))
        popup_close(error_popup_id)
    endif
    error_popup_id = 0
enddef

def ShowCenteredPopup(lines: list<string>): void
    CloseErrorPopup()

    var max_width = max([20, min([&columns - 8, 90])])
    var max_height = max([5, min([&lines - 6, 25])])
    var wrap_limit = max_width - 4
    var formatted_lines: list<string> = []

    for line in lines
        var clean = substitute(line, '\e\[[0-9;?]*[ -/]*[@-~]', '', 'g')
        if empty(clean)
            add(formatted_lines, '')
        else
            while strchars(clean) > wrap_limit
                add(formatted_lines, strcharpart(clean, 0, wrap_limit))
                clean = strcharpart(clean, wrap_limit)
            endwhile
            add(formatted_lines, clean)
        endif
    endfor

    if empty(formatted_lines)
        formatted_lines = ['Unknown oxfmt formatting error']
    endif

    error_popup_id = popup_create(formatted_lines, {
        pos: 'center',
        maxwidth: max_width,
        maxheight: max_height,
        padding: [1, 2, 1, 2],
        border: [1, 1, 1, 1],
        borderchars: ['─', '│', '─', '│', '╭', '╮', '╯', '╰'],
        title: ' Oxfmt Error ',
        highlight: 'ErrorMsg',
        borderhighlight: ['ErrorMsg'],
        close: 'click',
        moved: 'any',
        mapping: false,
    })
enddef

def ApplyFormattedLines(bufnr: number, new_lines: list<string>): void
    if !bufexists(bufnr)
        return
    endif

    var old_lines = getbufline(bufnr, 1, '$')
    if empty(new_lines) || (len(new_lines) == 1 && empty(new_lines[0]) && !(len(old_lines) == 1 && empty(old_lines[0])))
        ShowCenteredPopup(['Oxfmt returned empty output; buffer was not modified.'])
        return
    endif

    if old_lines == new_lines
        CloseErrorPopup()
        echohl MoreMsg
        echomsg 'Oxfmt format succeeded'
        echohl None
        return
    endif

    var win_views: dict<dict<any>> = {}
    for winid in win_findbuf(bufnr)
        var raw_view = win_execute(winid, 'echon json_encode(winsaveview())')
        if !empty(raw_view)
            win_views[string(winid)] = json_decode(raw_view)
        endif
    endfor

    var was_modifiable = getbufvar(bufnr, '&modifiable')
    if !was_modifiable
        setbufvar(bufnr, '&modifiable', 1)
    endif

    var old_count = len(old_lines)
    var new_count = len(new_lines)
    var min_count = min([old_count, new_count])
    if min_count > 0
        setbufline(bufnr, 1, new_lines[0 : min_count - 1])
    endif

    if new_count > old_count
        appendbufline(bufnr, old_count, new_lines[old_count : -1])
    elseif old_count > new_count
        deletebufline(bufnr, new_count + 1, old_count)
    endif

    if !was_modifiable
        setbufvar(bufnr, '&modifiable', 0)
    endif

    for [winid_str, view] in items(win_views)
        var winid = str2nr(winid_str)
        if win_id2win(winid) != 0
            var max_lnum = len(new_lines)
            view.lnum = min([view.lnum, max_lnum])
            var line_len = strlen(new_lines[view.lnum - 1])
            view.col = min([view.col, max([0, line_len - 1])])
            var encoded_view = string(json_encode(view))
            win_execute(winid, $'call winrestview(json_decode({encoded_view}))')
        endif
    endfor

    CloseErrorPopup()
    echohl MoreMsg
    echomsg 'Oxfmt format succeeded'
    echohl None
enddef

def FormatOxfmt(): void
    var bufnr = bufnr('%')
    var filepath = expand('%:p')

    if empty(filepath)
        var ext = &filetype != '' ? $'.{&filetype}' : '.js'
        filepath = $'stdin{ext}'
    endif

    if executable('oxfmt') == 0
        ShowCenteredPopup(['Executable "oxfmt" not found in PATH.'])
        return
    endif

    var buf_key = string(bufnr)
    if has_key(active_jobs, buf_key)
        var prev_job = active_jobs[buf_key]
        if job_status(prev_job) == 'run'
            job_stop(prev_job)
        endif
        remove(active_jobs, buf_key)
    endif

    var start_tick = getbufvar(bufnr, 'changedtick')
    var input_lines = getbufline(bufnr, 1, '$')
    var stdout_chunks: list<string> = []
    var stderr_chunks: list<string> = []
    var cmd = ['oxfmt', '--stdin-filepath', filepath]

    var job = job_start(cmd, {
        mode: 'raw',
        out_cb: (_ch: channel, msg: string) => {
            add(stdout_chunks, msg)
        },
        err_cb: (_ch: channel, msg: string) => {
            add(stderr_chunks, msg)
        },
        exit_cb: (_job: job, exit_code: number) => {
            if has_key(active_jobs, buf_key)
                remove(active_jobs, buf_key)
            endif

            if !bufexists(bufnr)
                return
            endif

            if exit_code != 0
                var raw_err = join(stderr_chunks, '')
                if empty(raw_err)
                    raw_err = join(stdout_chunks, '')
                endif
                var err_lines = split(raw_err, '\r\?\n')
                ShowCenteredPopup(err_lines)
                return
            endif

            if getbufvar(bufnr, 'changedtick') != start_tick
                return
            endif

            var raw_out = join(stdout_chunks, '')
            raw_out = substitute(raw_out, '\r\n', '\n', 'g')
            if raw_out =~ '\n$'
                raw_out = substitute(raw_out, '\n$', '', '')
            endif

            var formatted_lines = split(raw_out, '\n', true)
            ApplyFormattedLines(bufnr, formatted_lines)
        },
    })

    if job_status(job) == 'fail'
        ShowCenteredPopup(['Failed to start oxfmt background job.'])
        return
    endif

    active_jobs[buf_key] = job

    var ch = job_getchannel(job)
    ch_sendraw(ch, join(input_lines, "\n") .. "\n")
    ch_close_in(ch)
enddef

command! Oxfmt FormatOxfmt()

nnoremap <leader>fx <Cmd>Oxfmt<CR>
