" CtrlP — fuzzy finder. https://github.com/ctrlpvim/ctrlp.vim
let g:ctrlp_by_filename = 1
let g:ctrlp_working_path_mode = 'r'
let g:ctrlp_custom_ignore = '\.swp$\|\.git$\|\.hg$\|\.svn$\|\.pyc$\|unused$'
set wildignore+=*/node/*,*/node_modules/*,*/libs/*,*.so,*.swp,*.zip,*.png,*.swf,*.pdf
set wildignore+=*.eot,*.ttf,*.woff,*.bmp,*.svg,*.jpg,*.gif,*/userfiles/*,*/static/*,*.pyc

nnoremap <leader><Space> <Esc>:CtrlPBuffer<CR>
nnoremap m<Space> :CtrlPTag<CR>
