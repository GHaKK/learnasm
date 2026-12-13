; LAB 01: build the 4 bytes "ABC\n" in the buffer one byte at a time,
; then write them to stdout. Expected output: ABC
; Bonus (after it passes): replace the four byte stores with ONE
; `mov dword [buf], 0x....` and work out the value. Why is it not 0x4142430A?
global _start
section .bss
buf: resb 4

section .text
_start:
    ; TODO: mov byte [buf], 'A' ... etc.

    ; TODO: write(1, buf, 4)

    ; TODO: exit(0)
