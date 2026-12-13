; Smallest useful program. Run it, then: echo $?   (prints 42)
global _start
section .text
_start:
    mov eax, 60
    mov edi, 42
    syscall
