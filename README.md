# vim-tigr

Vim support for the [tigr](https://github.com/Roybie/tigr) language —
syntax highlighting and tier-1 autocomplete for `.tg` files.

## Features

- **Filetype detection** — `*.tg` → `filetype=tigr`.
- **Syntax highlighting** — keywords, builtins, stdlib module names,
  numbers (incl. `0x`/`0b`/`0o`, scientific, leading-dot floats),
  single-quoted strings with `{expr}` interpolation, comments, and
  operators.
- **`//` comments** — `commentstring` is set to `// %s`, so
  [vim-commentary](https://github.com/tpope/vim-commentary)'s `gcc`
  comments with `//` rather than `/* */`.
- **Autocomplete** — built-in omni-completion (`<C-x><C-o>`) over a
  static symbol set: keywords, builtins, stdlib module names, and
  `Module.` members (e.g. `Array.` → `push`, `map`, `filter`, …).

## Install

### vim-plug

```vim
Plug 'Roybie/vim-tigr'
```

Then `:PlugInstall`.

### Manual

Clone the repo and copy its directories into `~/.vim` (or symlink it):

```sh
git clone https://github.com/Roybie/vim-tigr
cp -r vim-tigr/{ftdetect,ftplugin,syntax,autoload} ~/.vim/
```

## Usage

- Highlighting and `//` commenting work as soon as a `.tg` file opens.
- Autocomplete: in insert mode, type a prefix and press `<C-x><C-o>`.
  - `Arr` → `Array`
  - `Array.` → module members
  - `re` → `return`

## Limitations

Autocomplete is **tier 1**: a static table of language and stdlib
symbols. It has no awareness of local variables or arbitrary object
members — that needs a language server (deferred; see the tigr
[ROADMAP](https://github.com/Roybie/tigr/blob/master/ROADMAP.md)).
