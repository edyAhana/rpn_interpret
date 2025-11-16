format ELF64

include "asmlib/include/str.inc"

public rpn_interpretator
public value_len

section '.data' writable
    _ADD db "+", 0
    _SUB db "-", 0
    _MUL db "*", 0
    _DIV db "/", 0
    _ABS db "abs", 0
    _NEG db "neg", 0


    

section '.rpn_interpretator' executable
; input: rax = expression
; output: rax = result
rpn_interpretator:
    mov rdx, rax
    .next_iter:
        cmp [rdx], byte 0
        je .close
        cmp [rdx], byte ' '
        je .inc_ptr
    .read_value:
        call value_len
        mov r9, rcx
        inc r9

        mov r8, [rdx+rcx]
        mov [rdx+rcx], byte 0
    .close_read:
        mov rsi, _ADD
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_add

        mov rsi, _SUB
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_sub

        mov rsi, _MUL
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_mul

        mov rsi, _DIV
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_div

        mov rsi, _ABS
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_abs

        mov rsi, _NEG
        mov rdi, rdx
        mov rcx, r9
        
        repe cmpsb
        cmp rcx, 0
        je .is_neg

        jmp .push_int
    .push_int:
        mov rax, rdx
        call string_to_number
        push rax
        jmp .next_step
    .is_add:
        pop rax
        pop rbx
        add rax, rbx
        push rax
        jmp .next_step    
    .is_sub:
        pop rbx
        pop rax
        sub rax, rbx
        push rax
        jmp .next_step
    .is_mul:
        pop rax
        pop rbx
        imul rax, rbx
        push rax
        jmp .next_step
    .is_div:
        pop rbx
        pop rax
        push rdx
        xor rdx, rdx
        div rbx
        pop rdx
        push rax
        jmp .next_step
    .is_abs:
        pop rax
        cmp rax, 0
        jl .ng
        push rax
        jmp .next_iter
    .is_neg:
        pop rax
        neg rax
        push rax
        jmp .next_step
    .ng:
        neg rax
        push rax
        jmp .next_step
    .next_step:
        dec r9
        mov [rdx+r9], r8
        dec r9
        add rdx, r9
        jmp .inc_ptr
    .inc_ptr:
        inc rdx
        jmp .next_iter

    .close:
        pop rax
        ret

section '.value_len' executable
; input: rdx = string
; output: rcx = len
value_len:
    xor rcx, rcx
    .loop:
        cmp [rdx+rcx], byte ' '
        je .close
        cmp [rdx+rcx], byte 0
        je .close
        inc rcx
        jmp .loop
    .close:
        ret
        
