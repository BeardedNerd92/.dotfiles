let mapleader=" "

colorscheme habamax

set number
set autochdir
set relativenumber
set statusline+=%F
set laststatus=2
set shortmess+=I
set splitbelow
set expandtab
set tabstop=2
set shiftwidth=2
set syntax

autocmd VimEnter * if argc() == 0 | Explore | endif


function! MyCompile()
  !gcc % -o %< && ./%<
endfunction

function! RunPHP()
  set hidden
  terminal php -S localhost:8000 
  hide
endfunction

command! RUNPHP call RunPHP()
command! Compile call MyCompile()

tnoremap <Esc>  <C-\><C-n>


nnoremap<leader>t :terminal<CR>
nnoremap<leader><TAB> :bprevious<CR>
nnoremap<leader>e :Explore<CR>
nnoremap<leader>c :bw<CR>
nnoremap<leader>d :bdelete!<CR>
nnoremap<leader>h :hide<Bar>set hidden<CR>
