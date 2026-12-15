" General editor options.

" --- Encoding / printing -----------------------------------------------------
set encoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8,latin1
set printencoding=utf-8
set printdevice=HP_LaserJet_1020
set printoptions=paper:A4,syntax:y,wrap:y

" --- UI ----------------------------------------------------------------------
syntax on
colorscheme mustang
set ttyfast
set belloff=all
set shortmess+=Ic         " no splash screen, no completion-menu messages
set ruler
set showcmd
set showmode
set showmatch             " show matching bracket
set laststatus=2
set cmdheight=2
set signcolumn=number     " ALE signs share the number column
set updatetime=300
set wildmenu
set wildmode=list:longest
set conceallevel=1
highlight CursorLine guibg=lightblue ctermbg=red

" --- Buffers / files ---------------------------------------------------------
set hidden                " allow unsaved buffers in the background
set clipboard+=unnamed
set nobackup
set directory=~/.vim/tmp//  " swap files
set undodir=~/.vim/tmp
set undofile
set undolevels=1000
set undoreload=10000
set cryptmethod=blowfish2

" --- Searching ---------------------------------------------------------------
set ignorecase
set smartcase
set incsearch
set hlsearch
set gdefault              " :s is global by default
set scrolloff=7

" --- Editing -----------------------------------------------------------------
set virtualedit=all       " cursor can move into empty space
set cpoptions+=$          " show $ at end of changed text
set completeopt=menuone,longest,preview

" --- Indent / folding --------------------------------------------------------
set tabstop=4
set shiftwidth=4
set expandtab
set smarttab
set smartindent
set copyindent
set shiftround
set foldnestmax=99

" --- Spelling ----------------------------------------------------------------
set spelllang=pl,en_gb
set spellcapcheck=        " don't flag lowercase sentence starts

" --- Tags --------------------------------------------------------------------
set tags=tags;/           " search for tags file upwards

" --- Built-in plugins --------------------------------------------------------
packadd! matchit
