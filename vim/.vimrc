set nocompatible

set exrc
set secure

set backspace=2
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
"set number
"set relativenumber
set number relativenumber "hybrid
set scrolloff=20

filetype off
syntax off

set rtp+=/usr/bin/fzf

call plug#begin()

Plug 'ycm-core/YouCompleteMe'
"Plug 'ternjs/tern_for_vim'
"Plug 'moll/vim-node'
Plug 'scrooloose/nerdTree'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

call plug#end()


"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                           fzf fuzzy find                                "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" junegunn/fzf.vim
" nmap <C-P> :Files<CR> is all the files
" nmap <C-P> :GFiles<CR> is git ls-files

function! s:SmartFiles() abort
  let l:dir = getcwd() . ';'
  if !empty(finddir('.git', l:dir)) || !empty(findfile('.git', l:dir))
    GFiles --cached --others --exclude-standard
  else
    Files
  endif
endfunction

nnoremap <leader>p :call <SID>SmartFiles()<CR>
nnoremap <leader>b :Buffers<CR>


" junegunn/fzf
"nmap <C-P> :FZF<CR>

" let s:fzf_default_cmd = $FZF_DEFAULT_COMMAND
"
" let s:fzf_workspaces = [
"       \ 'c:/work/repo/navstation',
"       \ ]
"
" function! s:InWorkspace() abort
"   let l:cwd = tolower(substitute(getcwd(), '\\', '/', 'g')) . '/'
"   for l:ws in s:fzf_workspaces
"     if stridx(l:cwd, tolower(l:ws) . '/') == 0
"       return 1
"     endif
"   endfor
"   return 0
" endfunction
"
" function! s:SetFzfSource() abort
"   if s:InWorkspace()
"     let $FZF_DEFAULT_COMMAND = 'git ls-files --cached --others --exclude-standard'
"   else
"     let $FZF_DEFAULT_COMMAND = s:fzf_default_cmd
"   endif
" endfunction
"
" augroup fzf_workspace
"   autocmd!
"   autocmd VimEnter,DirChanged * call s:SetFzfSource()
" augroup END

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                           reset vimrc augroup                           "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" We reset the vimrc augroup. Autocommands are added to this group throughout
" the file
augroup vimrc
  autocmd!
augroup END

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                       turn off sounds and visuals                       "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
set noerrorbells visualbell t_vb=
autocmd GUIEnter * set visualbell t_vb=

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                       regexp engine                                     "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if v:version >= 704
  " Current regexp engine is pretty slow.
  " Consider removing it when it becomes faster.
  set regexpengine=1
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                        turn on filetype plugins                         "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" Enable detection, plugins and indenting in one step
" This needs to come AFTER the Plugin commands!
filetype plugin indent on
syntax on

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                        gvim sepcific settings                           "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
if has('gui_running')
"    set background=dark
"    colorscheme solarized
"    colorscheme evening
"    colorscheme habamax
"    colorscheme retrobox
  colorscheme sorbet

  set guioptions-=T
  set guioptions-=e

  " +------+--------------------------------------------------+
  " | Flag | What it controls                                 |
  " +------+--------------------------------------------------+
  " | T    | Toolbar with buttons                             |
  " | m    | Menu bar (File, Edit, View and so on)            |
  " | r    | Right-hand scrollbar                             |
  " | L    | Left-hand scrollbar when the window is split     |
  " |      | vertically                                       |
  " | e    | GUI tab pages instead of text tab labels         |
  " +------+--------------------------------------------------+

  if has("gui_win32")
    set guifont=Consolas:h11:cANSI
  else
    "set guifont=Monospace\ 12
    set guifont=Liberation\ Mono\ 12
    "to checkout
    "elseif has('gui_gtk')
    "set guifont=Inconsolata\ 11,DejaVu\ Sans\ Mono\ 11,Source\ Code\ Pro\ 11,Noto\ Sans\ Mono\ 11,Liberation\ Mono\ 11
  endif
endif

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                        treat .gradle as groovy                          "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

autocmd vimrc BufEnter *.gradle setf groovy

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                        NERDTre  settings                                "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

"autocmd vimenter * if &filetype ==# 'javascript' || &filetype ==# 'cpp' || &filetype ==# 'c' | NERDTree | endif
let NERDTreeQuitOnOpen=0
nnoremap <leader>nd :NERDTree<CR>
nnoremap <leader>ndf :NERDTreeFind<CR>

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                          TERN settings                                  "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

"let g:tern_show_argument_hints='on_hold'
let g:tern_map_keys=1

"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"                        YouCompleteMe settings                           "
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

" this does not seems to be needed
" let g:ycm_clangd_args = ['--query-driver=C:\\PROGRA~1\\MICROS~4\\2022\\PROFES~1\\VC\\Tools\\MSVC\\1444~1.352\\bin\\Hostx64\\x64\\cl.exe']
"
      \'-std=c++23',
" let g:ycm_clangd_args = [
      \'--completion-style=detailed',
      \'--log=verbose'
      \]

let g:ycm_auto_hover=''

let g:ycm_goto_buffer_command = 'vertical-split'
"let g:ycm_goto_buffer_command = 'split'
let g:ycm_global_ycm_extra_conf = "~/vimfiles/ycm_extra_conf.py"
let g:ycm_confirm_extra_conf = 0

" let g:ycm_cache_omnifunc = 1 // default 1

let g:ycm_min_num_of_chars_for_completion = 3 " default 1
let g:ycm_min_num_identifier_candidate_chars = 3 " default 2

"let g:ycm_filetype_whitelist = { 'h': 1,'cpp' : 1, 'c' : 1, 'javascript' : 1 }
let g:ycm_filetype_whitelist = { 'h': 1, 'hpp': 1, 'cpp' : 1, 'c' : 1 }
let g:ycm_seed_identifiers_with_syntax = 1
let g:ycm_collect_identifiers_from_tags_files = 1

let g:ycm_autoclose_preview_window_after_insertion = 1

let g:ycm_server_log_level = 'error'

nnoremap <F4> :YcmDiags<CR>
nnoremap <F5> :YcmForceCompileAndDiagnostics<CR>
nnoremap <F6> :YcmCompleter GoToAlternateFile<CR>
nnoremap <leader>gd :YcmCompleter GoToDeclaration<CR>
nnoremap <leader>gdf :YcmCompleter GoToDefinition<CR>
nnoremap <leader>gi :YcmCompleter GoToInclude<CR>
nnoremap <leader>gr :YcmCompleter GoToReferences<CR>
nnoremap <leader>gu :YcmCompleter GoToCallers<CR>
nnoremap <leader>fi :YcmCompleter FixIt<CR>
