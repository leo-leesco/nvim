if exists("current_compiler")
  finish
endif
let current_compiler = "bun"

" pass arguments to bun, unless bare :make is called which defaults to
" `bun dev --background`
CompilerSet makeprg=bun\ $*
cnoremap <expr> <CR> (getcmdtype() ==# ':' && getcmdline() ==# 'make' && get(b:, 'current_compiler', '') ==# 'bun')
  \ ? "\<C-u>make dev --background\<CR>" 
  \ : "\<CR>"

" Parse Bun / JS / TS stack frames and diagnostics into the quickfix list
CompilerSet errorformat=
      \%A%\\s*at\ %.%#\ (%f:%l:%c),
      \%A%\\s*at\ %f:%l:%c,
      \%E%f:%l:%c:\ error:\ %m,
      \%W%f:%l:%c:\ warning:\ %m,
      \%f:%l:%c:\ %m,
      \%-G%.%#
