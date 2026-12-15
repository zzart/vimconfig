" NERDTree — file browser. https://github.com/preservim/nerdtree
let g:NERDTreeBookmarksFile = expand('~/.vim/.NERDTreeBookmarks')
let g:NERDTreeShowBookmarks = 1
let g:NERDTreeIgnore = [
      \ '\.pyc$', '\.pyo$', '\.py\$class$', '\.obj$',
      \ '\.o$', '\.so$', '\.egg$', '^\.git$', '^\.svn$',
      \ '\.c$', '\.bak$', '\.back$', '^\.swp$',
      \ ]

nmap <F4> :NERDTreeToggle<CR>
