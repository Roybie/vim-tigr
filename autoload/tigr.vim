" Omni-completion for tigr — tier-1 static symbol set.
" Set as 'omnifunc' by ftplugin/tigr.vim; trigger with <C-x><C-o>.

let s:keywords = ['fn', 'if', 'else', 'for', 'while', 'break', 'continue',
      \ 'return', 'import', 'try', 'catch', 'raise', 'match',
      \ 'true', 'false', 'null']

let s:builtins = ['print', 'str', 'num', 'int', 'float', 'bool',
      \ 'floor', 'ceil', 'rand', 'type', 'gc']

let s:modules = ['Array', 'Iter', 'Object', 'Map', 'Set', 'String',
      \ 'Math', 'Test', 'JSON', 'IO', 'Os', 'Path', 'Time',
      \ 'DateTime', 'Random']

" Members of each stdlib module — `Module.<member>`.
let s:members = {
      \ 'Array': ['push', 'extend', 'pop', 'shift', 'unshift', 'insert',
      \           'remove', 'clear', 'create', 'concat', 'map', 'filter',
      \           'reduce', 'flatten', 'reverse', 'index', 'find',
      \           'find_index', 'any', 'all', 'head', 'tail', 'take',
      \           'drop', 'slice', 'sum', 'max_of', 'min_of', 'uniq',
      \           'zip', 'join', 'group_by', 'chunk', 'windows',
      \           'partition', 'flat_map', 'count_of', 'sort', 'sort_by'],
      \ 'Iter': ['from', 'count', 'repeat', 'map', 'filter', 'take',
      \          'drop', 'enumerate', 'zip', 'chain', 'collect', 'reduce',
      \          'for_each', 'count_of', 'find', 'nth'],
      \ 'Object': ['keys', 'values', 'entries', 'from_entries', 'has',
      \            'merge', 'map', 'filter'],
      \ 'Map': ['new', 'get', 'set', 'has', 'delete', 'keys', 'values',
      \         'entries', 'size', 'clear'],
      \ 'Set': ['new', 'add', 'has', 'delete', 'items', 'size', 'clear',
      \         'union', 'intersection', 'difference'],
      \ 'String': ['split', 'join', 'replace', 'contains', 'index_of',
      \            'lower', 'upper', 'starts_with', 'ends_with', 'trim',
      \            'trim_start', 'trim_end', 'repeat', 'chars',
      \            'pad_start', 'pad_end', 'format', 'printf'],
      \ 'Math': ['PI', 'E', 'sqrt', 'log', 'log2', 'log10', 'exp', 'sin',
      \          'cos', 'tan', 'pow', 'abs', 'sign', 'min', 'max', 'clamp'],
      \ 'Test': ['assert', 'assert_eq', 'assert_ne', 'assert_raises',
      \          'fail', 'case', 'suite'],
      \ 'JSON': ['parse', 'stringify'],
      \ 'IO': ['read_file', 'write_file', 'append_file', 'exists',
      \        'list_dir', 'mkdir', 'remove', 'is_dir', 'is_file', 'stat',
      \        'size', 'modified_ms', 'read_line', 'eprint'],
      \ 'Os': ['args', 'env', 'cwd', 'run', 'exit'],
      \ 'Path': ['join', 'dirname', 'basename', 'ext', 'is_absolute'],
      \ 'Time': ['now_ms', 'now_ns', 'sleep_ms'],
      \ 'DateTime': ['now', 'from_ms', 'to_ms', 'format', 'parse'],
      \ 'Random': ['seed', 'float', 'int', 'bool', 'choice', 'range',
      \            'shuffle'],
      \ }

function! tigr#complete(findstart, base) abort
  let line = getline('.')
  if a:findstart
    " Locate the start of the identifier under the cursor.
    let start = col('.') - 1
    while start > 0 && line[start - 1] =~# '\w'
      let start -= 1
    endwhile
    let s:start = start
    return start
  endif

  " Text on the line before the word being completed. (Vim always calls
  " the findstart phase first, but guard s:start in case it did not.)
  let start = get(s:, 'start', 0)
  let prefix = start > 0 ? line[0 : start - 1] : ''
  " A `Module.` qualifier immediately before the word?
  let modname = matchstr(prefix, '\<\zs\u\w*\ze\.$')

  let candidates = []
  if modname !=# '' && has_key(s:members, modname)
    for m in s:members[modname]
      call add(candidates,
            \ {'word': m, 'kind': 'm', 'menu': modname . ' member'})
    endfor
  else
    for kw in s:keywords
      call add(candidates, {'word': kw, 'kind': 'k', 'menu': 'keyword'})
    endfor
    for b in s:builtins
      call add(candidates, {'word': b, 'kind': 'f', 'menu': 'builtin'})
    endfor
    for md in s:modules
      call add(candidates, {'word': md, 'kind': 't', 'menu': 'module'})
    endfor
  endif

  if a:base ==# ''
    return candidates
  endif
  return filter(candidates,
        \ 'strpart(v:val.word, 0, len(a:base)) ==# a:base')
endfunction
