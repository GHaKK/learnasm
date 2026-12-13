; Sum 1..10 with a loop; final sum (55) is the exit code. Run, then: echo $?
global _start
section .text
_start:
    xor eax, eax                ; sum = 0
    mov ecx, 1                  ; i = 1
.top:
    cmp ecx, 10
    jg .done                    ; signed greater -> leave loop
    add eax, ecx
    inc ecx
    jmp .top
.done:
    mov edi, eax
    mov eax, 60
    syscall
