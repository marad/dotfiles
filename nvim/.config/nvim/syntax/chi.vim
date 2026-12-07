if exists("b:current_syntax")
  finish
endif

syntax clear

syn keyword chiKeyword pub val var fn as package import data effect handle with trait type
syn keyword chiConditional if else when match is
syn keyword chiRepeat while for in break continue
syn keyword chiStatement return
syn keyword chiBoolean true false
syn keyword chiConstant unit
syn keyword chiType int float bool string any array

syn match chiFunction "\<fn\s\+\zs[a-zA-Z_][a-zA-Z0-9_]*"
syn match chiTypeName "\<[A-Z][a-zA-Z0-9_]*\>"
syn match chiNumber "\<\d\+\(\.\d\+\)\?\>"
syn match chiOperator "->\|\~>\|==\|!=\|<=\|>=\|&&\|||\|[-+*/%=<>!]"

syn match chiEscape "\\[nrt\\\"$]" contained
syn match chiInterp "\$[a-zA-Z_][a-zA-Z0-9_]*" contained
syn region chiInterpExpr matchgroup=chiInterpDelim start="\${" end="}" contained contains=TOP
syn region chiString start=+"+ skip=+\\\\\|\\"+ end=+"+ contains=chiEscape,chiInterp,chiInterpExpr

syn keyword chiTodo TODO FIXME XXX contained
syn match chiComment "//.*$" contains=chiTodo
syn region chiComment start="/\*" end="\*/" contains=chiTodo

hi def link chiKeyword Keyword
hi def link chiConditional Conditional
hi def link chiRepeat Repeat
hi def link chiStatement Statement
hi def link chiBoolean Boolean
hi def link chiConstant Constant
hi def link chiType Type
hi def link chiTypeName Type
hi def link chiFunction Function
hi def link chiNumber Number
hi def link chiOperator Operator
hi def link chiString String
hi def link chiEscape SpecialChar
hi def link chiInterp Identifier
hi def link chiInterpDelim Special
hi def link chiComment Comment
hi def link chiTodo Todo

let b:current_syntax = "chi"
