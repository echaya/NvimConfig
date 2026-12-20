" system
filetype plugin indent on
set nobackup
set nowritebackup
set nocompatible
set mouse=a
set showmatch
set backspace=indent,eol,start

"change <leader> to SPACE
nnoremap <SPACE> <Nop>
let mapleader=" "
set clipboard=unnamedplus

"seaerch
set incsearch
set hlsearch
set ignorecase
set smartcase

" color, display, theme
syntax on
filetype plugin indent on
set linebreak
set noshowmode
set ruler
set fillchars = "eob: "
set signcolumn=yes
set splitbelow
set splitright

if has('termguicolors')
    set termguicolors
endif

noremap <C-s> :w<cr>

noremap <C-h> <C-w><C-h>
noremap <C-j> <C-w><C-j>
noremap <C-k> <C-w><C-k>
noremap <C-l> <C-w><C-l>

"Move to previous/next tabpage
noremap <silent> J :tabp<CR>
noremap <silent> K :tabn<CR>
noremap <silent> T :tabnew<CR>
noremap <silent> <Del> :tabc<CR>

" adjust split window size
nnoremap <c-up> :res +2<CR>
nnoremap <c-down> :res -2<CR>
nnoremap <c-left> :vertical resize-5<CR>
nnoremap <c-right> :vertical resize+5<CR>

" change default Y behavior to match with D, C, etc
noremap Y y$
" reselect just pasted block
nnoremap gV `[v`]

" " better j/k using gj and gk
nnoremap <expr> j v:count == 0 ? 'gj' : 'j'
xnoremap <expr> j v:count == 0 ? 'gj' : 'j'
nnoremap <expr> k v:count == 0 ? 'gk' : 'k'
xnoremap <expr> k v:count == 0 ? 'gk' : 'k'

" insert lines without entering insert mode (allow count)
nnoremap  <silent> go :<C-u>call append(line("."),   repeat([""], v:count1))<CR>
nnoremap <silent> gO :<C-u>call append(line(".")-1, repeat([""], v:count1))<CR>

"adding more character objectives
for s:char in [',','/', '*', '%', '_', '`', '!','.']
    execute 'xnoremap i' . s:char . ' :<C-u>normal! T' . s:char . 'vt' . s:char . '<CR>'
    execute 'onoremap i' . s:char . ' :normal vi' . s:char . '<CR>'
    execute 'xnoremap a' . s:char . ' :<C-u>normal! F' . s:char . 'vf' . s:char . '<CR>'
    execute 'onoremap a' . s:char . ' :normal va' . s:char . '<CR>'
endfor


" using vim-signify
nnoremap <leader>hd :SignifyDiff<cr>
nnoremap <leader>hh :SignifyHunkDiff<cr>

"coloring and status line
set laststatus=2
let g:lightline = {
            \ 'colorscheme': 'nightfly',
            \ 'active': {
            \   'left': [ [ 'mode', 'paste' ],
            \             [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
            \ },
            \ 'component_function': {
            \   'gitbranch': 'gitbranch#name'
            \ },
            \ }

"open the cursor at the last saved position even without session
au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif

" Escape shortcut
inoremap jk <ESC>
tnoremap jk <C-\><C-n>

let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"


let g:undotree_WindowLayout = 2
nnoremap <leader>fu :UndotreeToggle<CR>

:command! PU PlugUpdate

" auto root change by vim-roooter
let g:rooter_targets = '/,*'
let g:rooter_buftypes = ['']
let g:rooter_patterns = ['.git']

:command RemoveTrailingSpace %s/\s\+$//e

" vim-sandich keymap override
let g:sandwich_no_default_key_mappings = 1
let g:sandwich#recipes = deepcopy(g:sandwich#default_recipes)
let g:sandwich#recipes += [
            \   {'buns': ['{ ', ' }'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['{']},
            \   {'buns': ['[ ', ' ]'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['[']},
            \   {'buns': ['( ', ' )'], 'nesting': 1, 'match_syntax': 1, 'kind': ['add', 'replace'], 'action': ['add'], 'input': ['(']},
            \ ]

nmap yz <Plug>(sandwich-add)
nmap yzz <Plug>(sandwich-add)_
nmap yZ <Plug>(sandwich-add)$
xmap z <Plug>(sandwich-add)
nmap dz <Plug>(sandwich-delete)
nmap cz <Plug>(sandwich-replace)

" execute macro at visual range, does not stop when no match
function! ExecuteMacroOverVisualRange()
    echo "@".getcmdline()
    execute ":'<,'>normal! @".nr2char(getchar())
endfunction
xnoremap @ :<C-u>call ExecuteMacroOverVisualRange()<CR>

runtime autoload/repeat.vim
if hasmapto('<Plug>(RepeatDot)')
    nmap . <Plug>(operator-sandwich-predot)<Plug>(RepeatDot)
else
    nmap . <Plug>(operator-sandwich-dot)
endif
