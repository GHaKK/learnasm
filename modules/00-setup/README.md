# Module 00: Setup and first program (week 0)
**Goal:** a working toolchain and your first assembled program.

## Read (1 h)
- Assembly is a human-readable form of machine code; one instruction ~ one CPU operation. NASM turns `.asm` into an object file (`.o`), `ld` links it into an ELF executable.
- No libc here: `_start` is the entry point and we talk to the kernel with `syscall`.
- Linux x86-64 syscall convention: number in `rax`; args in `rdi, rsi, rdx, r10, r8, r9`; `rcx` and `r11` are clobbered. `write` = 1, `exit` = 60.
- Sections: `.data` (initialised data), `.bss` (zeroed), `.text` (code).

## Do (1 h)
1. Follow [SETUP.md](../../SETUP.md).
2. Build and run [hello.asm](examples/hello.asm) and [exit42.asm](examples/exit42.asm) (`echo $?`).
3. Open `hello` in gdb: `break _start`, `run`, `stepi`, `info registers`.

## Lab (2 h)
Complete [labs/hello.asm](labs/hello.asm); verify with `make check LAB=modules/00-setup/labs/hello.asm`.

## Check yourself
What are `rax`, `rdi`, `rsi`, `rdx` for a `write` call? Why does `_start` need an `exit` syscall?

## Resources
Intel instruction reference <https://www.felixcloutier.com/x86/>, Linux syscall table (search "linux syscall table x86_64").
