; LAB 02: print the number 12345 in decimal followed by a newline.
; Algorithm: repeatedly divide by 10; each remainder + '0' is the next digit,
; produced from the LAST digit to the first. Fill the buffer from the end.
; Expected output: 12345
global _start
section .bss
buf: resb 32

section .text
_start:
    mov rax, 12345
    ; TODO: convert to ASCII in buf (build it backwards)
    ; TODO: write(1, start_of_digits, length)
    ; TODO: exit(0)
