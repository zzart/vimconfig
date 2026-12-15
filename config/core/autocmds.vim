" Autocommands. Everything is in an augroup so re-sourcing the vimrc
" (:reload) doesn't stack duplicates.

function! s:StripTrailingWhitespace() abort
  let l:view = winsaveview()
  keeppatterns keepjumps %s/\s\+$//e
  call winrestview(l:view)
endfunction

augroup vimrc
  autocmd!
  " remove trailing whitespace on save (keeps cursor position)
  autocmd BufWritePre * call s:StripTrailingWhitespace()
  " work in the directory of the current file
  autocmd BufEnter * silent! lcd %:p:h
  " <CR> is remapped globally; keep its normal meaning in the quickfix list
  autocmd FileType qf nnoremap <buffer> <CR> <CR>

  " markdown
  autocmd BufRead,BufNewFile *.md setlocal spell

  " python
  autocmd FileType python nnoremap <buffer> <leader>c I#<Esc>
  " stop smartindent from dedenting comments
  autocmd FileType python inoremap <buffer> # X<C-h>#<Space>
augroup END

" rust: built-in ftplugin runs rustfmt on save
let g:rustfmt_autosave = 1
