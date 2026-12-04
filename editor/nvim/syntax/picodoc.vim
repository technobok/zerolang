" Vim syntax file
" Language: Picodoc (`.pdoc`, docs/picodoc.pdoc)

if exists("b:current_syntax")
  finish
endif

" zerolang examples are highlighted as zerolang
syn include @picodocZerolang syntax/zerolang.vim
unlet! b:current_syntax

syn match picodocEscape /\\\%([\\"\[\]:nt]\|x\x\{2}\|u\x\{6}\)/

" A call: `[`, its name, its arguments, and its body. Only what follows the name or
" an argument can be an argument or a string, so each leads to the next.
syn region picodocCall matchgroup=picodocBracket start=/\[/ end=/\]/ contains=@picodocInner
syn cluster picodocInner contains=picodocName,picodocEscape,picodocCall,picodocHeading,picodocBold,picodocItalic,picodocComment,picodocExample
syn match picodocName /\[\@1<=[A-Za-z0-9.!#$%&*+\-/<=>?@^_|~]\+/ contained nextgroup=@picodocNext skipwhite skipnl
syn match picodocArgument /[A-Za-z0-9.!#$%&*+\-/<=>?@^_|~]\+:/ contained nextgroup=picodocValue,picodocString,picodocRaw,picodocCall skipwhite skipnl
syn match picodocValue /[A-Za-z0-9.!#$%&*+\-/<=>?@^_|~]\+\%([ \t\]]\|$\)\@=/ contained nextgroup=picodocArgument skipwhite skipnl
syn region picodocString start=/"/ skip=/\\\\\|\\"/ end=/"/ contained contains=picodocEscape,picodocCall nextgroup=picodocArgument skipwhite skipnl
syn region picodocRaw start=/\z("\{3,}\)/ end=/\z1/ contained nextgroup=picodocArgument skipwhite skipnl
syn cluster picodocNext contains=picodocArgument,picodocString,picodocRaw

syn region picodocHeading matchgroup=picodocHeadingMark start=/\[=\{1,6}\%([ \t\n]\)\@=/ end=/\]/ contains=@picodocInner
syn region picodocBold matchgroup=picodocBracket start=/\[\%(\*\*\|b\)\%([ \t\n]\)\@=/ end=/\]/ contains=@picodocInner
syn region picodocItalic matchgroup=picodocBracket start=/\[\%(__\|i\)\%([ \t\n]\)\@=/ end=/\]/ contains=@picodocInner
syn region picodocComment matchgroup=picodocComment start=/\[\%(#\|comment\)\%([ \t\n\]]\)\@=/ end=/\]/ contains=picodocComment,picodocNested
syn region picodocNested matchgroup=picodocComment start=/\[/ end=/\]/ contained transparent contains=picodocNested

" an example, from its header to the quotes that close its code
syn region picodocExample matchgroup=picodocBracket start=/\[code\_s\+language:\_s*zerolang\_[^"\]]\{-}\z("\{3,}\)/ end=/\z1/ contains=@picodocZerolang keepend nextgroup=picodocArgument skipwhite skipnl

syn sync minlines=200

hi def link picodocBracket Delimiter
hi def link picodocName Function
hi def link picodocArgument Identifier
hi def link picodocValue String
hi def link picodocString String
hi def link picodocRaw String
hi def link picodocEscape SpecialChar
hi def link picodocComment Comment
hi def link picodocHeading Title
hi def link picodocHeadingMark Title
hi def picodocBold term=bold cterm=bold gui=bold
hi def picodocItalic term=italic cterm=italic gui=italic

let b:current_syntax = "picodoc"
