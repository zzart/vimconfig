" ~/.vimrc — loads everything from ~/.vim/config/
"
"   config/core/      general settings, mappings, autocommands, abbreviations
"   config/plugins/   one file per plugin (named after the plugin)
"   ftplugin/         per-filetype settings
"   plugins/          the plugins themselves (loaded by pathogen)
"
" To remove a plugin: delete plugins/<name> and config/plugins/<name>.vim.

set encoding=utf-8
scriptencoding utf-8

let mapleader = ','
let maplocalleader = ','

" --- Plugins (pathogen) ------------------------------------------------------
call pathogen#infect('plugins')
call pathogen#helptags()

" --- Config ------------------------------------------------------------------
for s:file in ['settings', 'mappings', 'autocmds', 'abbreviations']
  execute 'source' fnameescape(expand('~/.vim/config/core/' . s:file . '.vim'))
endfor

for s:file in glob('~/.vim/config/plugins/*.vim', 0, 1)
  execute 'source' fnameescape(s:file)
endfor
