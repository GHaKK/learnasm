global _start
section .bss
buf: resb 4

section .text
_start:
    mov byte [rel buf],   'A'
    mov byte [rel buf+1], 'B'
    mov byte [rel buf+2], 'C'
    mov byte [rel buf+3], 10

    mov eax, 1
    mov edi, 1
    lea rsi, [rel buf]
    mov edx, 4
    syscall

    mov eax, 60
    xor edi, edi
    syscall
