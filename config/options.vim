let mapleader = ','
set termguicolors
set fileencoding=utf-8
set number
set ruler
set showcmd
filetype plugin indent on
syntax enable
set nobackup
set nowritebackup
set noswapfile
set showmatch
set incsearch
set hlsearch
" make searches case-sensitive only if they contain upper-case characters
set ignorecase smartcase
set autoread
set autoindent    " always set autoindenting on
set copyindent    " copy the previous indentation on autoindenting
set complete-=i
set smarttab
set history=1000
set nowrap
set hidden
set mouse=a
set ttimeout
set ttimeoutlen=100
set title

" a tab is two spaces
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab   " use spaces, not tabs

" use the system clipboard as the default register
if !empty($SSH_CONNECTION) || !empty($SSH_TTY)
  lua << EOF
  local osc52 = require('vim.ui.clipboard.osc52')
  local cache = { ['+'] = { {}, '' }, ['*'] = { {}, '' } }
  local function copy(reg)
    local osc_copy = osc52.copy(reg)
    return function(lines, regtype)
      cache[reg] = { lines, regtype }
      osc_copy(lines, regtype)
    end
  end
  local function paste(reg)
    return function()
      return cache[reg]
    end
  end
  vim.g.clipboard = {
    name = 'OSC 52 (copy only)',
    copy = {
      ['+'] = copy('+'),
      ['*'] = copy('*'),
    },
    paste = {
      ['+'] = paste('+'),
      ['*'] = paste('*'),
    },
  }
EOF
endif
set clipboard=unnamedplus

" Simpler alternative: skip unnamedplus over SSH (y/p stay local; use "+y to copy via OSC 52)
" if !empty($SSH_CONNECTION) || !empty($SSH_TTY)
"   let g:clipboard = 'osc52'
" else
"   set clipboard=unnamedplus
" endif

set backspace=indent,eol,start    " backspace through everything in insert mode

set list                          " Show invisible characters
" List chars
set listchars=tab:>⋅              " a tab should display as ">⋅", trailing whitespace as "⋅"
set listchars+=trail:⋅            " show trailing spaces as middle-dots
