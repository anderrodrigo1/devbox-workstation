" ============================================================================
" DevBox - Configuração do Vim
" ============================================================================

" Básico
set nocompatible
filetype plugin indent on
syntax on

" Encoding
set encoding=utf-8
set fileencoding=utf-8

" Visual
set number
set relativenumber
set cursorline
set showmatch
set laststatus=2
set ruler
set showcmd
set wildmenu
set wildmode=longest:full,full
set scrolloff=8
set sidescrolloff=8
set signcolumn=yes

" Cores
set termguicolors
set background=dark
colorscheme desert

" Indentação
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set smarttab

" Busca
set incsearch
set hlsearch
set ignorecase
set smartcase

" Comportamento
set hidden
set nobackup
set nowritebackup
set noswapfile
set undofile
set undodir=~/.vim/undodir
set updatetime=300
set timeoutlen=500
set splitright
set splitbelow
set mouse=a
set clipboard=unnamedplus

" Desabilita sons
set noerrorbells
set novisualbell

" ============================================================================
" Keymaps
" ============================================================================

" Leader
let mapleader = " "

" Salvar e sair
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>x :x<CR>

" Limpar highlight da busca
nnoremap <leader><space> :nohlsearch<CR>

" Navegação entre splits
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Resize splits
nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" Mover linhas
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Manter cursor no centro
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Yank até o final da linha
nnoremap Y y$

" ============================================================================
" Autocommands
" ============================================================================

" Remove trailing whitespace ao salvar
autocmd BufWritePre * :%s/\s\+$//e

" Retornar ao último cursor ao abrir arquivo
autocmd BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Tipos de arquivo
autocmd FileType python setlocal tabstop=4 shiftwidth=4
autocmd FileType javascript,typescript,json,yaml setlocal tabstop=2 shiftwidth=2
autocmd FileType make setlocal noexpandtab

" ============================================================================
" Status line simples
" ============================================================================
set statusline=
set statusline+=%#PmenuSel#
set statusline+=\ %f
set statusline+=\ %m
set statusline+=%=
set statusline+=%#CursorColumn#
set statusline+=\ %y
set statusline+=\ %{&fileencoding?&fileencoding:&encoding}
set statusline+=\ [%{&fileformat}]
set statusline+=\ %l:%c
set statusline+=\ %p%%
set statusline+=\
