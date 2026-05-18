" Omni-completion for tigr — tier-1 static symbol set.
" Set as 'omnifunc' by ftplugin/tigr.vim; trigger with <C-x><C-o>.

let s:keywords = ['fn', 'if', 'else', 'for', 'while', 'break', 'continue',
      \ 'return', 'import', 'try', 'catch', 'raise', 'match',
      \ 'spawn', 'select', 'parallel', 'true', 'false', 'null']

let s:builtins = ['print', 'str', 'num', 'int', 'float', 'bool',
      \ 'floor', 'ceil', 'rand', 'type', 'gc']

let s:modules = ['Array', 'Iter', 'Object', 'Map', 'Set', 'String',
      \ 'Math', 'Test', 'JSON', 'IO', 'Os', 'Path', 'Time',
      \ 'DateTime', 'Random', 'Bytes', 'BigInt', 'Channel', 'Task',
      \ 'Net', 'Http', 'Url']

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
      \ 'Bytes': ['new', 'from_array', 'from_hex', 'from_base64',
      \           'from_string', 'to_array', 'to_hex', 'to_base64',
      \           'to_string', 'concat', 'extend', 'push', 'slice',
      \           'read_u8', 'read_u16_be', 'read_u16_le', 'read_u32_be',
      \           'read_u32_le', 'read_u64_be', 'read_u64_le', 'read_i8',
      \           'read_i16_be', 'read_i16_le', 'read_i32_be',
      \           'read_i32_le', 'read_i64_be', 'read_i64_le',
      \           'write_u8', 'write_u16_be', 'write_u16_le',
      \           'write_u32_be', 'write_u32_le', 'write_u64_be',
      \           'write_u64_le', 'write_i8', 'write_i16_be',
      \           'write_i16_le', 'write_i32_be', 'write_i32_le',
      \           'write_i64_be', 'write_i64_le'],
      \ 'BigInt': ['new', 'parse', 'abs', 'sign', 'is_negative', 'pow',
      \            'div', 'divmod', 'gcd', 'lcm', 'to_int', 'to_float',
      \            'to_str_radix'],
      \ 'Channel': ['new', 'send', 'recv', 'try_recv', 'close'],
      \ 'Task': ['join'],
      \ 'Net': ['connect', 'connect_tls', 'listen', 'accept', 'bind',
      \         'close', 'read', 'read_exact', 'read_line', 'read_until',
      \         'read_all', 'write', 'send_to', 'recv_from', 'set_timeout',
      \         'local_addr', 'peer_addr'],
      \ 'Http': ['request', 'get', 'post', 'put', 'delete', 'head',
      \          'patch', 'text', 'json', 'read_request',
      \          'write_response', 'serve'],
      \ 'Url': ['parse', 'build', 'encode', 'decode', 'encode_query',
      \         'parse_query'],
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
