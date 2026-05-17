" Vim filetype plugin for the tigr language
" Language: tigr (https://github.com/ — examples/*.tg)

if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1

let s:save_cpo = &cpo
set cpo&vim

" tigr uses `//` line comments and `/* */` block comments.
" commentstring drives vim-commentary's `gcc`; comments drives the
" auto-continuation of comments on `o`/`O` and `gq`.
setlocal commentstring=//\ %s
setlocal comments=s1:/*,mb:*,ex:*/,://

" Tier-1 static omni-completion (<C-x><C-o>): keywords, builtins,
" stdlib module names, and `Module.` members.
setlocal omnifunc=tigr#complete

" `gf` on a bare module name resolves `Name` -> `Name.tg`.
setlocal suffixesadd=.tg

let b:undo_ftplugin = 'setlocal commentstring< comments< omnifunc< suffixesadd<'

let &cpo = s:save_cpo
unlet s:save_cpo
