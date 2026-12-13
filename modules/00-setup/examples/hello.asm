; Hello world using raw Linux syscalls (no libc).
; Build: nasm -felf64 -g -F dwarf hello.asm && ld -o hello hello.o && ./hello
global _start

section .data
msg: db "Hello, world!", 10     ; 10 = newline
len: equ $ - msg

section .text
_start:
    mov rax, 1                  ; syscall number: write
    mov rdi, 1                  ; fd 1 = stdout
    lea rsi, [rel msg]          ; pointer to the text
    mov rdx, len                ; number of bytes
    syscall

    mov rax, 60                 ; syscall number: exit
    xor edi, edi                ; status 0
    syscall
