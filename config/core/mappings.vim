" General key mappings (plugin-specific ones live in config/plugins/).

" --- Escape / save -----------------------------------------------------------
inoremap kj <Esc>
cnoremap jj <C-c>
noremap  ;j<Space> <Esc>:w<CR><Esc>
inoremap ;j<Space> <Esc>:w<CR><Esc>

" --- Movement ----------------------------------------------------------------
nnoremap j gj
nnoremap k gk
nnoremap <S-h> 0
nnoremap <S-l> $

" --- Windows & buffers -------------------------------------------------------
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l
map <C-h> <C-w>h
noremap <silent> <Left>  :silent bprevious<CR>:redraw!<CR>
noremap <silent> <Right> :silent bnext<CR>:redraw!<CR>
for s:n in range(1, 9)
  execute 'map <A-' . s:n . '> <Esc>:b' . s:n . '<CR>'
endfor
map <A-0> <Esc>:b#<CR>
map <A--> <Esc>:bprevious<CR>
map <A-=> <Esc>:bnext<CR>

" --- Search ------------------------------------------------------------------
nnoremap <leader>m :nohlsearch<CR>

" --- Clipboard ---------------------------------------------------------------
vnoremap <C-c> "+y
nnoremap ;k<Space> "+p
imap <leader>pp <C-r>+
" replace the word under cursor with the last yank
nmap <silent> cp "_cw<C-r>"<Esc>

" --- Select all --------------------------------------------------------------
noremap  <leader>a gggH<C-o>G
inoremap <leader>a <C-o>gg<C-o>gH<C-o>G
cnoremap <leader>a <C-c>gggH<C-o>G
onoremap <leader>a <C-c>gggH<C-o>G
snoremap <leader>a <C-c>gggH<C-o>G
xnoremap <leader>a <C-c>ggVG

" --- Editing -----------------------------------------------------------------
map  <C-b> <C-v>
imap <C-b> <C-v>
" uppercase the word before the cursor
map! <C-f> <Esc>gUiw`]a
" add / remove line comments
map <leader>/ :s/^/#/<CR>
map ]/ :s/\/\//<CR>
" insert a blank line below
nmap <CR> o<Esc>k
" take the first spelling suggestion
noremap <leader>z 1z=`]a<C-g>u<Esc>

" --- Folding -----------------------------------------------------------------
nnoremap <Space>z zR
nnoremap <Space>a za
vnoremap <Space>a zf

" --- Toggles -----------------------------------------------------------------
" F6: presentation mode
nmap <F6> :set showmode! showcmd! hidden! ruler!<CR>
nmap <F7> :set number!<CR>
nmap <F8> :set paste!<CR>
map <F12> :!ctags --languages=python -R .<CR>
