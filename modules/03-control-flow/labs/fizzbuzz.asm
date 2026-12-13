; LAB 03: FizzBuzz for 1..15, one item per line.
; Multiples of 3 -> Fizz, of 5 -> Buzz, of both -> FizzBuzz, else the number.
; Use r12 as your counter (print_num does not touch it).
; Hint: n % 3 == 0  <=>  after `div`, edx == 0.
global _start
section .data
fizz:     db "Fizz", 10
buzz:     db "Buzz", 10
fizzbuzz: db "FizzBuzz", 10
section .bss
numbuf: resb 32

section .text
_start:
    ; TODO: loop r12 from 1 to 15, print the right thing each time
    ; TODO: exit(0)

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
