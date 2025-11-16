format ELF64

include "../include/str.inc"

public input_number
public input_string
public input_char


section '.text' writable
    buffer_size equ 21

section '.bss' writable
    buffer rb buffer_size


section '.input_string' executable
;input:
; rdi = buffer
; rsi = buffer_size
input_string:
    push rdi
    push rsi

    push rdi

    mov rax, 0
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, 0
    syscall

    pop rbx
    mov [rbx+rax-1], byte 0

    pop rsi
    pop rdi
    ret

section '.input_number' executable
; output: rax = number
input_number:
    push rdi
    push rsi

    mov rdi, buffer
    mov rsi, buffer_size
    call input_string

    mov rax, buffer
    call string_to_number

    pop rsi
    pop rdi
    ret

section '.input_char' executable
; output: rax = char
input_char:
    push rdi
    push rsi

    mov rdi, buffer
    mov rsi, buffer_size

    call input_string
    
    mov rax, [rdi]
    pop rsi
    pop rdi

    ret



