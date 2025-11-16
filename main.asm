format ELF64
public _start

include "asmlib/include/sys.inc"
include "asmlib/include/str.inc"

extrn rpn_interpretator
extrn value_len

section '.data' writable
    input db '25 neg abs'

section '.start' executable
_start:
    mov rax, input
    call rpn_interpretator
    call print_number
    call print_line
    call exit

