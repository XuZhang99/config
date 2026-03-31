" =========================================================
" Core
" =========================================================
set nocompatible                  " Disable old Vi compatibility
set encoding=utf-8                " Use UTF-8 internally
scriptencoding utf-8              " Use UTF-8 for this vimrc
set hidden                        " Allow switching buffers without saving
set autoread                      " Reload file changed outside Vim
set history=2000                  " Keep more command/search history
set updatetime=300                " Faster CursorHold/update events
set timeoutlen=500                " Shorter mapped key timeout
set ttimeoutlen=10                " Fast keycode timeout in terminal
set mouse=a                       " Enable mouse in all modes
set clipboard=unnamed             " Use system clipboard when supported
set backspace=indent,eol,start    " Make backspace work naturally
set confirm                       " Confirm before closing unsaved changes

" =========================================================
" UI / Display
" =========================================================
syntax on                         " Enable syntax highlighting
set number                        " Show absolute line numbers
set relativenumber                " Show relative line numbers
set showcmd                       " Show partial command in status area
set showmode                      " Show current mode
set ruler                         " Show cursor position
set laststatus=2                  " Always show status line
set title                         " Set terminal/window title
set nowrap                        " Do not wrap long lines
set linebreak                     " Break at word boundaries when wrapping is enabled
set scrolloff=5                   " Keep context above/below cursor
set sidescrolloff=8               " Keep context left/right of cursor
set sidescroll=1                  " Smooth horizontal scrolling
set showmatch                     " Briefly jump to matching bracket
set matchtime=2                   " Matching bracket blink time
set splitbelow                    " Horizontal split goes below
set splitright                    " Vertical split goes right
set wildmenu                      " Better command-line completion menu
set wildmode=longest:full,full    " Completion behavior
set cmdheight=1                   " Compact command area
set signcolumn=yes                " Always reserve sign column if supported
set list                          " Show invisible characters
set listchars=tab:>-,trail:.,extends:>,precedes:<,nbsp:+ " Invisible char symbols

" =========================================================
" Search
" =========================================================
set hlsearch                      " Highlight search matches
set incsearch                     " Show matches while typing
set ignorecase                    " Case-insensitive search by default
set smartcase                     " Case-sensitive if uppercase appears
set wrapscan                      " Search wraps around file
nnoremap <Leader>h :nohlsearch<CR> " Clear search highlight

" =========================================================
" Indentation / Tabs
" =========================================================
filetype plugin indent on         " Enable filetype detection, plugins, indent
set autoindent                    " Copy indent from current line
set smartindent                   " Smarter indentation for code
set expandtab                     " Convert tabs to spaces
set tabstop=4                     " Display tab as 4 spaces
set shiftwidth=4                  " Indent width = 4
set softtabstop=4                 " Editing tab width = 4
set shiftround                    " Round indent to multiple of shiftwidth
set textwidth=0                   " Disable forced auto-wrap for code
set formatoptions-=t              " Do not auto-wrap text while typing
set formatoptions+=croqj          " Reasonable comment formatting behavior

" =========================================================
" Files / Backup / Undo
" =========================================================
set nobackup                      " Do not create backup files
set nowritebackup                 " Do not create extra write backup
set noswapfile                    " Disable swap files (often preferred on servers)
set undofile                      " Persistent undo
set undodir=~/.vim/undodir        " Undo file directory

" =========================================================
" Folding
" =========================================================
set foldmethod=indent             " Indent-based folding
set foldlevelstart=99             " Start with folds open
set foldnestmax=3                 " Limit fold nesting depth

" =========================================================
" Statusline
" =========================================================
set statusline=
set statusline+=%f                " File path
set statusline+=%m                " Modified flag
set statusline+=%r                " Readonly flag
set statusline+=%h                " Help flag
set statusline+=%w                " Preview flag
set statusline+=\ [%{&filetype}]  " Filetype
set statusline+=\ [fmt:%{&ff}]    " File format
set statusline+=\ [enc:%{&fenc!=''?&fenc:&enc}] " Encoding
set statusline+=\ [pos:%l/%L:%c]  " Line/column
set statusline+=%=%p%%            " Percentage through file

" =========================================================
" Leader key
" =========================================================
let mapleader=" "

" =========================================================
" Window / Buffer navigation
" =========================================================
nnoremap <C-h> <C-w>h             " Move to left split
nnoremap <C-j> <C-w>j             " Move to lower split
nnoremap <C-k> <C-w>k             " Move to upper split
nnoremap <C-l> <C-w>l             " Move to right split

nnoremap <Leader>w :w<CR>         " Save file
nnoremap <Leader>q :q<CR>         " Quit window
nnoremap <Leader>x :x<CR>         " Save and quit
nnoremap <Leader>bd :bd<CR>       " Delete current buffer
nnoremap <Leader>bn :bn<CR>       " Next buffer
nnoremap <Leader>bp :bp<CR>       " Previous buffer

" =========================================================
" Editing helpers
" =========================================================
nnoremap Y y$                     " Make Y behave like C/D
nnoremap <Leader>n :set number! relativenumber!<CR> " Toggle line numbers
nnoremap <Leader>l :set list!<CR> " Toggle invisible characters
nnoremap <Leader>c :set cursorline!<CR> " Toggle cursorline
nnoremap <Leader>tw :set wrap!<CR> " Toggle wrapping
nnoremap <Leader>ss :set spell!<CR> " Toggle spell check

" Better indenting in visual mode
vnoremap < <gv
vnoremap > >gv

" Keep cursor centered for common motions
nnoremap J mzJ`z
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzz
nnoremap N Nzz

" =========================================================
" Quickfix / build / grep
" =========================================================
set grepprg=grep\ -RIn\ --exclude-dir=.git\ --exclude-dir=build\ --exclude-dir=.venv\ --exclude=tags\ $*
set grepformat=%f:%l:%m

nnoremap <Leader>co :copen<CR>    " Open quickfix list
nnoremap <Leader>cc :cclose<CR>   " Close quickfix list
nnoremap <Leader>cn :cnext<CR>    " Next quickfix item
nnoremap <Leader>cp :cprev<CR>    " Previous quickfix item

" Search word under cursor via :grep
nnoremap <Leader>fw :execute 'grep! ' . expand('<cword>') . ' .'<CR>:copen<CR>

" =========================================================
" Make / compile convenience
" =========================================================
nnoremap <Leader>m :make<CR>      " Run :make
nnoremap <Leader>rn :!python3 %<CR> " Run current Python file
nnoremap <Leader>sh :!bash %<CR>  " Run current shell script

" =========================================================
" Restore cursor position
" =========================================================
augroup restore_cursor
  autocmd!
  autocmd BufReadPost *
        \ if line("'\"") > 0 && line("'\"") <= line("$") |
        \   execute "normal! g`\"" |
        \ endif
augroup END

" =========================================================
" Filetype-specific settings
" =========================================================
augroup my_filetypes
  autocmd!

  " Python: PEP8-ish width and spaces
  autocmd FileType python setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4 colorcolumn=88
  autocmd FileType python setlocal suffixesadd=.py
  autocmd FileType python setlocal foldmethod=indent

  " C / C++: 4-space indent, no hard wrap
  autocmd FileType c,cpp setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType c,cpp setlocal commentstring=//\ %s
  autocmd FileType c,cpp setlocal makeprg=make
  autocmd FileType c,cpp setlocal suffixesadd=.h,.hpp,.cc,.cpp,.cxx

  " CMake
  autocmd FileType cmake setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2

  " Shell
  autocmd FileType sh,bash,zsh setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2

  " YAML / JSON: usually 2 spaces
  autocmd FileType yaml setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2
  autocmd FileType json setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2

  " Markdown / gitcommit: allow wrapping
  autocmd FileType markdown,gitcommit setlocal wrap linebreak spell
  autocmd FileType markdown,gitcommit setlocal textwidth=80 colorcolumn=
augroup END

" =========================================================
" Better behavior for terminal / large files
" =========================================================
augroup large_file_optimizations
  autocmd!
  autocmd BufReadPre *
        \ if getfsize(expand('%')) > 5 * 1024 * 1024 |
        \   setlocal noswapfile noundofile |
        \   setlocal foldmethod=manual |
        \   setlocal eventignore+=FileType |
        \   syntax off |
        \ endif
augroup END
