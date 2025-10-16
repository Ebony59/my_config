
call plug#begin('~/.config/nvim/plugged')
Plug 'Shougo/deoplete.nvim', { 'do': ':UpdateRemotePlugins' }
Plug 'zchee/deoplete-jedi'
Plug 'w0rp/ale'
Plug 'scrooloose/nerdtree'
Plug 'kien/ctrlp.vim'
Plug 'vim-airline/vim-airline'
Plug 'airblade/vim-gitgutter'
Plug 'bronson/vim-trailing-whitespace'
Plug 'ervandew/supertab'
Plug 'rking/ag.vim'
call plug#end()

let g:deoplete#enable_at_startup = 1
let b:ale_fixers = ['flake8', 'pylint']
let g:ale_lint_delay = 200

set number
set clipboard=unnamed

noremap ff :nohlsearch <CR>
imap kk <Esc>:w<CR>

noremap <expr><tab> pumvisible() ? "\<c-n>" : "\<tab>"
nnoremap ( :tabprevious<CR>
nnoremap ) :tabnext<CR>

" Showing line numbers and length
set tw=79   " width of document (used by gd)
set wrap  " don't automatically wrap on load
set fo-=t   " don't automatically wrap text when typing
highlight ColorColumn ctermbg=233

" no preview window
set completeopt-=preview

let g:ctrlp_prompt_mappings = {
   \ 'AcceptSelection("e")': ['<c-t>'],
   \ 'AcceptSelection("t")': ['<cr>', '<2-LeftMouse>'],
   \ }

let g:python4_host_prog = '/Users/ebony/miniforge3/bin/python'
