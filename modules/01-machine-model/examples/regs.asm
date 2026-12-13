; Step through this in gdb and watch registers and flags change.
;   gdb ./regs  ->  break _start  ->  run  ->  layout regs  ->  stepi (repeat)
global _start
section .text
_start:
    mov rax, 0x1122334455667788
    mov eax, 0xAABBCCDD         ; writing eax ZEROES the upper half of rax!
    mov ax, 0x1234              ; writing ax leaves the rest alone
    mov al, 0xFF
    mov rbx, -1
    add rbx, 1                  ; result 0 -> ZF=1, CF=1
    mov eax, 60
    xor edi, edi
    syscall
