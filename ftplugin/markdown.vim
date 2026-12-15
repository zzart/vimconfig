" run only in studia dictionary
if expand('%:p') !~# expand('~/Dropbox/studia') . '/'
  finish
endif
" " ========================================
" Markdown dictionary completion setup
" ========================================
if filereadable(expand('~/.vim/studia_dict.txt'))
  " Use the wordlist for dictionary completion
  setlocal dictionary+=~/.vim/studia_dict.txt
  setlocal complete+=k
  setlocal completeopt=menuone,noinsert,noselect

  " Smart Tab / Shift-Tab for dictionary completion navigation
  inoremap <buffer> <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<C-x>\<C-k>"
  inoremap <buffer> <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<Tab>"

  " Function: length of current alphabetic word before cursor
  function! s:AlphaWordLengthBeforeCursor() abort
    let line = getline('.')
    let coln = col('.') - 1
    let fragment = strpart(line, 0, coln)
    let word = matchstr(fragment, '[A-Za-z]\+$')
    return strlen(word)
  endfunction

  " Global (buffer-local) guard to avoid repeated triggers
  let b:last_trigger_col = 0

  " Timer callback: trigger dictionary completion if word >= 3 chars
  function! s:TriggerDictCompletion(timer) abort
    " only run if not already triggered for this cursor column
    if col('.') == b:last_trigger_col
      return
    endif
    let b:last_trigger_col = col('.')

    " trigger only if >=3 chars, popup not visible
    if s:AlphaWordLengthBeforeCursor() >= 3 && pumvisible() == 0
      silent! call feedkeys("\<C-x>\<C-k>", "n")
    endif
  endfunction

  " Reset the guard whenever the user types a new character
  autocmd InsertCharPre <buffer> let b:last_trigger_col = 0

  " Autopopup with 200 ms delay
  augroup studia_md_autopopup
    autocmd!
    autocmd TextChangedI,TextChangedP <buffer> call timer_start(200, function('s:TriggerDictCompletion'))
  augroup END
endif


