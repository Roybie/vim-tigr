" Vim syntax file for the tigr language
" Language:  tigr
" Filenames: *.tg

if exists('b:current_syntax')
  finish
endif

let s:save_cpo = &cpo
set cpo&vim

syn case match

" --- Keywords ---------------------------------------------------------
syn keyword tigrKeyword fn if else for while break continue return
syn keyword tigrKeyword import try catch raise match
syn keyword tigrKeyword spawn select parallel
syn keyword tigrBoolean true false
syn keyword tigrNull    null

" --- Built-in functions (global) --------------------------------------
syn keyword tigrBuiltin print str num int float bool floor ceil rand type gc

" --- Stdlib module names ----------------------------------------------
syn keyword tigrModule Array Iter Object Map Set String Math Test JSON
syn keyword tigrModule IO Os Path Time DateTime Random Bytes BigInt
syn keyword tigrModule Channel Task Net Http Url

" --- Numbers ----------------------------------------------------------
" Underscores are permitted between digits (1_000, 0xFF_FF).
syn match tigrNumber '\<0[xX][0-9A-Fa-f][0-9A-Fa-f_]*\>'
syn match tigrNumber '\<0[bB][01][01_]*\>'
syn match tigrNumber '\<0[oO][0-7][0-7_]*\>'
syn match tigrNumber '\<\d[0-9_]*\>'
" Floats: 3.14, 2.5e-3, 1e6, .5
syn match tigrFloat  '\<\d[0-9_]*\.\d[0-9_]*\%([eE][-+]\?\d[0-9_]*\)\?\>'
syn match tigrFloat  '\<\d[0-9_]*[eE][-+]\?\d[0-9_]*\>'
syn match tigrFloat  '\%(\d\|\.\)\@<!\.\d[0-9_]*\%([eE][-+]\?\d[0-9_]*\)\?'

" --- Strings ----------------------------------------------------------
" Single-quoted only; escapes \n \t \r \\ \' \{ ; {expr} interpolation.
syn match  tigrStringEscape contained +\\[ntr\\'{]+
" tigrInterp nests in itself so braces inside an interpolation (e.g. an
" object literal) do not end it early.
syn region tigrInterp       contained matchgroup=tigrInterpDelim start=+{+ end=+}+ contains=TOP,tigrInterp
syn region tigrString       start=+'+ skip=+\\.+ end=+'+ contains=tigrStringEscape,tigrInterp

" --- Operators --------------------------------------------------------
syn match tigrOperator '[-+*/%<>=!&|~^#$?]'
syn match tigrOperator ':='
syn match tigrOperator '=>'
syn match tigrOperator '|>'
syn match tigrOperator '\^\^'
syn match tigrOperator '\.\.=\?'
syn match tigrOperator '\.\.\.'

" --- Function definitions ---------------------------------------------
" Highlight the name in `name := fn(...)`.
syn match tigrFunction '\<\h\w*\ze\s*:=\s*fn\>'

" --- Comments ---------------------------------------------------------
" Defined last so the `//` and `/*` starts win over the `/` and `*`
" operator matches above (Vim gives a later-defined item priority).
syn keyword tigrTodo         contained TODO FIXME XXX NOTE
syn region  tigrComment      start=+//+ end=+$+ contains=tigrTodo,@Spell keepend
" Block comments do not nest in tigr.
syn region  tigrBlockComment start=+/\*+ end=+\*/+ contains=tigrTodo,@Spell

syn sync minlines=100

" --- Highlight links --------------------------------------------------
hi def link tigrComment      Comment
hi def link tigrBlockComment Comment
hi def link tigrTodo         Todo
hi def link tigrKeyword      Keyword
hi def link tigrBoolean      Boolean
hi def link tigrNull         Constant
hi def link tigrBuiltin      Identifier
hi def link tigrModule       Type
hi def link tigrNumber       Number
hi def link tigrFloat        Float
hi def link tigrString       String
hi def link tigrStringEscape SpecialChar
hi def link tigrInterpDelim  Special
hi def link tigrOperator     Operator
hi def link tigrFunction     Function

let b:current_syntax = 'tigr'

let &cpo = s:save_cpo
unlet s:save_cpo
