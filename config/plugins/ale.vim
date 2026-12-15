" ALE — linting and fixing. https://github.com/dense-analysis/ale
" Runs `mix format` on save for Elixir files.
let g:ale_fixers = { 'elixir': ['mix_format'] }
let g:ale_fix_on_save = 1
