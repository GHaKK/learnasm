global _start
section .data
fizz:     db "Fizz", 10
buzz:     db "Buzz", 10
fizzbuzz: db "FizzBuzz", 10
section .bss
numbuf: resb 32

section .text
%macro puts 2
    mov eax, 1
    mov edi, 1
    lea rsi, [rel %1]
    mov edx, %2
    syscall
%endmacro

_start:
    mov r12d, 1
.next:
    cmp r12d, 15
    jg .done

    mov eax, r12d
    xor edx, edx
    mov ecx, 15
    div ecx
    test edx, edx
    jz .fb

    mov eax, r12d
    xor edx, edx
    mov ecx, 3
    div ecx
    test edx, edx
    jz .fz

    mov eax, r12d
    xor edx, edx
    mov ecx, 5
    div ecx
    test edx, edx
    jz .bz

    mov eax, r12d
    call print_num
    jmp .inc
.fb: puts fizzbuzz, 9
    jmp .inc
.fz: puts fizz, 5
    jmp .inc
.bz: puts buzz, 5
.inc:
    inc r12d
    jmp .next
.done:
    mov eax, 60
    xor edi, edi
    syscall

; ---- GIVEN: prints rax in decimal + newline. Clobbers rax rcx rdx rsi rdi r11.
; Treat it as a black box for now; you will fully understand it after modules 4-5.
print_num:
    lea rdi, [rel numbuf + 21]
    mov byte [rdi], 10
    mov ecx, 10
.l: xor edx, edx
    div rcx
    add dl, '0'
    dec rdi
    mov [rdi], dl
    test rax, rax
    jnz .l
    mov rsi, rdi
    lea rdx, [rel numbuf + 22]
    sub rdx, rsi
    mov eax, 1
    mov edi, 1
    syscall
    ret
