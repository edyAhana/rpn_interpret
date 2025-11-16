format ELF64

public printf

include "../include/str.inc"

section '.printf' executable
; input:
; rax = format
; stack = values

printf:
    push rbx

    mov rbx, 24
    .next_iter:
        cmp [rax], byte 0
        je .close
        cmp [rax], byte '%'
        je .special_symbol
        jmp .default_symbol
        .special_symbol:
            inc rax
            cmp [rax], byte 's'
            je .print_string
            cmp [rax], byte 'd'
            je .print_number
            cmp [rax], byte 'c'
            je .print_char
            jmp .next_step
        .print_string:
            push rax
            mov rax, [rsp+rbx]
            call print_string
            pop rax
            jmp .shift_stack
        .print_number:
            push rax
            mov rax, [rsp+rbx]
            call print_number
            pop rax
            jmp .shift_stack
        .print_char:
            push rax
            mov rax, [rsp+rbx]
            call print_char
            pop rax
            jmp .shift_stack
        .default_symbol:
            push rax
            mov rax, [rax]
            call print_char
            pop rax
            jmp .next_step
        .shift_stack:
            add rbx, 8
        .next_step:
            inc rax
            jmp .next_iter
        .close:
            pop rbx
            ret