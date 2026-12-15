scriptencoding utf-8
" Command-line and insert-mode abbreviations.
" <+++> markers are placeholders to jump to.

" --- Command line ------------------------------------------------------------
cabbr alied   e ~/.vim/config/core/abbreviations.vim<CR>
cabbr vimdoc  e ~/sdocs/l/vim.txt<CR>
cabbr gvimrc  e ~/.gvimrc<CR>
cabbr reload  source ~/.vimrc<CR>
cabbr vimrc   e ~/.vimrc<CR>
cabbr drukuj  set penc=iso-8859-2<CR>
cabbr cdww    cd /var/www<CR>

" --- Elixir ------------------------------------------------------------------
iabbr << <%= @<+++> %><Esc>hi
iabbr qe <%=%><Esc>hi
iabbr eq <%%><Esc>hi
iabbr xxx #{<+++>}

" --- Python / Django ---------------------------------------------------------
iabbr __u def __unicode__(self):<Esc>
iabbr __s def __str__(self):<Esc>
iabbr __i def __init__(self):<Esc>
iabbr utff # -*- coding: utf-8 -*-
iabbr ppp """ <+++> """
iabbr pdbb import pdb; pdb.set_trace()
iabbr pppp print('<+++> __________________________ xxx')
iabbr mainn if __name__ == "__main__":
iabbr qw {%%}<Esc>hi
iabbr wq {{}}<Esc>hi

" --- Docs (Read the Docs admonitions) ----------------------------------------
iabbr mdn <div class="admonition note"><p class="first admonition-title">Nota</p><p class="last"><+++></p></div>
iabbr mdt <div class="admonition tip"><p class="first admonition-title">Wskazówka</p><p class="last"><+++></p></div>
iabbr mdw <div class="admonition warning"><p class="first admonition-title">Uwaga</p><p class="last"><+++></p></div>
