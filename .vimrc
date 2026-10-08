runtime! debian.vim

if filereadable("/etc/vim/vimrc.local")
  source /etc/vim/vimrc.local
endif

if has("syntax")
  syntax on
endif

scriptencoding utf-8
set encoding=utf-8
set backspace=indent,eol,start

set background=dark
set history=1000
set undolevels=1000
set suffixesadd+=.py,.go

set hidden
set list
set number
set linebreak

set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set noautoindent

set ignorecase
set smartcase
set incsearch
set hlsearch

set nosol
set noai
set mouse-=a
set laststatus=2

set foldmethod=indent
set foldlevel=99

" Disable stupid backup and swap files - they trigger too many events
" for file system watchers
set nobackup
set nowritebackup
set noswapfile

set mmp=2000000

nmap <silent> gx :bdelete<CR>
nmap <silent> gX :bufdo :bdelete<CR>
nmap <silent> [oo :set list number<CR>
nmap <silent> ]oo :set nolist nonumber<CR>
nmap <silent> ]oa :nohlsearch<CR>
nmap <silent> [op :set paste<CR>
nmap <silent> ]op :set nopaste<CR>
nmap <silent> gn :NERDTreeToggle<CR>
nmap <silent> gw "_yiw:s/\(\%#\w\+\)\(\_W\+\)\(\w\+\)/\3\2\1/<CR><C-o>:noh<CR>

nmap <silent> g/ :RecentNotes<CR>

nmap <silent> g( i(<Esc>ea)<Esc>
nmap <silent> G( i(<Esc>eA)<Esc>

nmap <silent> g{ i{<Esc>ea}<Esc>
nmap <silent> G{ i{<Esc>eA}<Esc>

nmap <silent> g[ i[<Esc>ea]<Esc>
nmap <silent> G[ i[<Esc>eA]<Esc>

nmap <silent> g" i"<Esc>ea"<Esc>
nmap <silent> G" i"<Esc>eA"<Esc>

nmap <silent> g` i`<Esc>ea`<Esc>
nmap <silent> G` i`<Esc>eA`<Esc>

nmap <silent> g' i'<Esc>ea'<Esc>
nmap <silent> G' i'<Esc>eA'<Esc>


cmap w!! w !sudo tee % > /dev/null

nnoremap j gj
nnoremap k gk
"nnoremap <TAB> zj
nnoremap <S-TAB> zk
nnoremap <silent> <Space> @=(foldlevel('.')?'zA':"\<Space>")<CR>

" bind Ctrl+<movement> keys to move around the windows, instead of using Ctrl+w + <movement>
" Every unnecessary keystroke that can be saved is good for your health :)
map <c-j> <c-w>j
map <c-k> <c-w>k
map <c-l> <c-w>l
map <c-h> <c-w>h

" easier moving of code blocks
" Try to go into visual mode (v), thenselect several lines of code here and
" then press ``>`` several times.
vnoremap < <gv  " better indentation
vnoremap > >gv  " better indentation

" sops in-place encrypt/decrypt
cnoremap sei !sops -e -i %
cnoremap sdi !sops -d -i %

" needed?
let g:skip_defaults_vim = 1
let python_highlight_all = 1

" I know, I am a slappy typist
command! Q q
command! W w

" change git diff colours
hi diffAdded cterm=NONE ctermfg=DarkGreen
hi diffRemoved cterm=NONE ctermfg=DarkRed

"vmap X /y<C-R>"<CR>

" vundle plugins
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
Plugin 'Lokaltog/vim-powerline'
Plugin 'preservim/nerdtree'
Plugin 'xolox/vim-misc'
Plugin 'xolox/vim-notes'
Plugin 'tpope/vim-unimpaired'
Plugin 'tpope/vim-commentary'
Plugin 'tpope/vim-fugitive'
Plugin 'kien/ctrlp.vim'
Plugin 'chrisbra/csv.vim'
Plugin 'prabirshrestha/vim-lsp'
Plugin 'mattn/vim-lsp-settings'
Plugin 'prabirshrestha/asyncomplete.vim'
Plugin 'prabirshrestha/asyncomplete-lsp.vim'
Plugin 'prabirshrestha/asyncomplete-gocode.vim'
Plugin 'hashivim/vim-terraform.git'
call vundle#end()

" LSP keymaps (vim-lsp; active only in buffers with a language server)
" autocmd ColorScheme * highlight Pmenu ctermbg=darkgray
autocmd ColorScheme * highlight PmenuSel ctermfg=black ctermbg=white
highlight Pmenu ctermbg=darkgray
highlight PmenuSel ctermbg=white
nmap <silent> gd  <plug>(lsp-definition)
nmap <silent> gD  <plug>(lsp-peek-definition)
nmap <silent> gI  <plug>(lsp-implementation)
nmap <silent> gy  <plug>(lsp-type-definition)
nmap <silent> gr  <plug>(lsp-references)
nmap <silent> K   <plug>(lsp-hover)
nmap <silent> gs  <plug>(lsp-signature-help)
nmap <silent> go  <plug>(lsp-document-symbol)
nmap <silent> gO  <plug>(lsp-workspace-symbol)
nmap <silent> gR  <plug>(lsp-rename)
nmap <silent> ga  <plug>(lsp-code-action)
nmap <silent> ]d  <plug>(lsp-next-diagnostic)
nmap <silent> [d  <plug>(lsp-previous-diagnostic)
nmap <silent> gl  :LspDocumentDiagnostics<CR>

filetype on
filetype plugin on
filetype plugin indent on

" always show EOFs. show tabs, unless go file
set listchars=tab:▸\ ,eol:¬
autocmd FileType go set listchars+=tab:\ \ 

" disable auto comments
autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o

" abbreviations
iab shebang #!/usr/bin/env bash<CR>set -euo pipefail<CR>
iab ifte if [ ]; then<CR>echo bla<CR>else<CR>echo blub<CR>fi<c-o>?\[ \]?e
iab utba Update team bootstrap's activities

" wider navigation tree
let g:NERDTreeWinSize=55
