format ELF64

public exit
public fcreate
public fclose
public fopen
public fwrite
public fseek
public fread
public fdelete


section '.data' writable
    O_CREATE equ 64

    O_RDONLY equ 0
    O_WRONLY equ 1
    O_RDWR equ 2
    O_TRUNC equ 512
    
    SEEK_SET equ 0
    SEEK_CUR equ 1
    SEEK_END equ 2

section '.exit' executable
exit:
    mov rax, 60
    xor rdi, rdi
    syscall


section '.fcreate' executable
; input:
; rax = filename
; output:
; rax = descriptor
fcreate:
    push rdi
    push rsi 
    push rdx

    mov rdx, 666o
    mov rsi, 577
    mov rdi, rax
    mov rax, 2 ; sys_open

    syscall

    pop rdx
    pop rsi
    pop rdi

    ret

section '.fdelete' executable
; input:
; rax = filename
fdelete:
    push rax
    push rdi

    mov rdi, rax
    mov rax, 87 ; sys_unlink
    syscall

    pop rdi
    pop rax
    ret

section '.fopen' executable
; input:
; rax = filename
; rdi = mode
; O_RDONLY = 0
; O_WRONLY = 1
; O_RDWR = 2
; output:
; rax = descriptor
fopen:
    push rdi
    push rsi

    mov rsi, rdi 
    mov rdi, rax
    mov rax, 2

    syscall

    pop rsi
    pop rdi
    ret

section '.fclose' executable
; input:
; rax = filename
fclose:
    push rdi
    mov rdi, rax
    mov rax, 3
    syscall
    pop rdi
    ret

section '.fwrite' executable
; input :
; rax = descriptor
; rdi = data
; rsi = data size
fwrite:
    push rax
    push rdi
    push rsi
    push rdx

    push rdi
    push rsi

    xor rdi, rdi
    mov rsi, SEEK_SET
    call fseek

    pop rsi
    pop rdi

    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rax
    mov rax, 1

    syscall

    pop rdx
    pop rsi
    pop rdi
    pop rax

    ret

section '.fread' executable
; input :
; rax = descriptor
; rdi = buffer
; rsi = buffer size
fread:
    push rax
    push rdi
    push rsi
    push rdx

    push rdi
    push rsi

    xor rdi, rdi
    mov rsi, SEEK_CUR
    call fseek

    pop rsi
    pop rdi

    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rax
    mov rax, 0 

    syscall

    mov [rsi+rax], byte 0


    pop rdx
    pop rsi
    pop rdi
    pop rax

    ret



    ret

section '.fseek' executable
; input:
; rax = descriptor
; rdi = offset
; rsi = whence
; MODE:
; SEEK_SET = 0
; SEEK_CUR = 1
; SEEK_END = 2
fseek:
    push rax
    push rdi
    push rsi
    push rdx

    mov rdx, rsi
    mov rsi, rdi
    mov rdi, rax
    mov rax, 8

    syscall

    pop rdx
    pop rsi
    pop rdi
    pop rax
    ret