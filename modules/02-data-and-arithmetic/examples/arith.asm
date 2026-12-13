; Arithmetic and addressing; inspect results in gdb (p $rax, p/x $rdx, info registers).
global _start
section .data
nums: dq 10, 20, 30, 40
section .text
_start:
    lea rbx, [rel nums]
    mov rax, [rbx]              ; 10  (load from memory)
    add rax, [rbx + 8]          ; +20
    lea rcx, [rax + rax*2]      ; lea does math: rcx = rax*3 = 90
    mov rax, 100
    xor edx, edx                ; div uses rdx:rax, so clear rdx first
    mov rsi, 7
    div rsi                     ; rax = 14 (quotient), rdx = 2 (remainder)
    mov eax, 60
    xor edi, edi
    syscall
