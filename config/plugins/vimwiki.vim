" vimwiki — personal wikis. https://github.com/vimwiki/vimwiki
let s:md = {'ext': '.md', 'syntax': 'markdown', 'index': 'index'}
let g:vimwiki_list = [
      \ extend({'path': '~/Dropbox/wiki/main'},  s:md),
      \ extend({'path': '~/Dropbox/wiki/music'}, s:md),
      \ extend({'path': '~/Dropbox/wiki/cash'},  s:md),
      \ ]
let g:vimwiki_global_ext = 0
let g:vimwiki_hl_cb_checked = 1

" toggle a todo-list checkbox
nmap <leader>tt <Plug>VimwikiToggleListItem
