format ELF64

public string_length
public print_char
public print_line
public string_to_number
public number_to_string
public print_number
public print_string

section 'string_length' executable
; input: rdi = string
string_length:
	xor rax, rax
.len_loop:
	cmp [rdi+rax], byte 0
	je .exit_loop
	inc rax
	jmp .len_loop
.exit_loop:
	ret

section 'print_char' executable
; input: rax = character

print_char:
    push rcx
    push rdx
    push rdi
    push rsi
    push rax

    sub rsp, 1          ; выделяем место на стеке
    mov [rsp], al       ; сохраняем символ

    mov rax, 1
    mov rdi, 1
    mov rsi, rsp
    mov rdx, 1
    syscall

    add rsp, 1

    pop rax
    pop rsi
    pop rdi
    pop rdx
    pop rcx
    ret

section 'print_line' executable
print_line:
    push rax
    mov rax, 10
    call print_char
    pop rax
    ret

section 'print_number' executable
; input: rax = number
print_number:
    push rax
    push rbx
    push rdx
    push rcx

    xor rcx, rcx
    cmp rax, 0
    jl .is_minus
    jmp .loop
    .is_minus:
        neg rax
        push rax
        mov rax, '-'
        call print_char
        pop rax
    .loop:  
        xor rdx, rdx
        mov rbx, 10
        div rbx
        add rdx, '0'
        push rdx
        inc rcx
        cmp rax, 0
        je .print_result
        jmp .loop
    .print_result:
        cmp rcx, 0
        je .done
        dec rcx
        pop rax
        call print_char


        jmp .print_result
    .done:
        pop rcx
        pop rdx
        pop rbx
        pop rax
        ret

section '.print_string' executable
; input: rax = string

print_string:
    push rbx

    xor rbx, rbx
    .loop:
        cmp [rax+rbx], byte 0
        je .done
        push rax
        mov rax, [rax+rbx]
        call print_char
        inc rbx
        pop rax
        jmp .loop
    .done:
        pop rbx
        ret

section '.string_to_number' executable
; input: rax = string
; output: rax = number
string_to_number:
    push rcx
    push rdx
    push rbx

    xor rcx, rcx
    xor rbx, rbx
    xor rdx, rdx
    .loop:
        cmp [rax+rbx], byte 0
        je .next_step
        mov cl, [rax+rbx]
        sub cl, '0'
        push rcx
        inc rbx      
        jmp .loop
    .next_step:
        xor rax, rax
        mov rcx, 1
    .to_number:
        cmp rbx, 0
        je .done
        pop rdx
        imul rdx, rcx
        imul rcx, 10
        add rax, rdx
        dec rbx
        jmp .to_number
    .done:
        pop rbx
        pop rdx
        pop rcx
        
        ret

section '.number_to_string' executable
; input rax = number
;       rdi = buff
;       rsi = buff_size
number_to_string:
    push rax
    push rbx
    push rdx
    push rcx
    push rsi

    dec rsi
    xor rcx, rcx

    .loop:
        xor rdx, rdx
        mov rbx, 10
        div rbx
        add rdx, '0'
        push rdx
        inc rcx
        cmp rax, 0
        je .next_step
        jmp .loop
    .next_step:
        mov rdx, rcx
        xor rcx, rcx
    .to_string:
        cmp rcx, rsi
        je .pop_digits
        cmp rcx, rdx
        je .null_char
        pop rax
        mov [rdi+rcx], rax
        inc rcx
        jmp .to_string
    .pop_digits:
        cmp rcx, rdx
        je .done
        pop rax
        inc rcx
        jmp .pop_digits
    .null_char:
        mov rsi ,rdx
    .done:
        mov [rdi+rsi], byte 0
        pop rsi
        pop rcx
        pop rdx
        pop rbx
        pop rax
        ret
