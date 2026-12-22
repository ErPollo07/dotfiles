" GENERAL -------------------------------- {{{

set foldmethod=marker

set termguicolors
colorscheme catppuccin_mocha

" Enable the detection of the file type
filetype on

" Enable the plugin for file type
filetype plugin on

" Enable indent for fily type
filetype indent on

" Enable synstax highlighting
syntax on

" Show line number
set number

" Hightlight the cursor line
set cursorline

" Hightlight the cursor column
" set cursorcolumn

" Shift length
set shiftwidth=4

" Tab stop length
set tabstop=4

" Use spaces as tabulation char
set expandtab
" }}}


" KEY REMAPPING -------------------------- {{{

let mapleader = " "

nnoremap j h
nnoremap k j
nnoremap l k
nnoremap ; l

inoremap <leader>j <esc>

" }}}
