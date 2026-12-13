global _start

section .data
msg: db "Hello, assembly!", 10
len: equ $ - msg

section .text
_start:
    mov rax, 1
    mov rdi, 1
    lea rsi, [rel msg]
    mov rdx, len
    syscall

    mov rax, 60
    mov rdi, 0
    syscall
