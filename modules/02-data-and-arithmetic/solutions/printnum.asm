global _start
section .bss
buf: resb 32

section .text
_start:
    mov rax, 12345
    lea rdi, [rel buf + 21]
    mov byte [rdi], 10          ; trailing newline
    mov ecx, 10
.loop:
    xor edx, edx
    div rcx                     ; rax = rax / 10, rdx = digit
    add dl, '0'
    dec rdi
    mov [rdi], dl
    test rax, rax
    jnz .loop

    mov rsi, rdi                ; start of digits
    lea rdx, [rel buf + 22]
    sub rdx, rsi                ; length incl. newline
    mov eax, 1
    mov edi, 1
    syscall

    mov eax, 60
    xor edi, edi
    syscall
