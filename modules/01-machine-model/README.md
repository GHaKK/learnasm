# Module 01: The machine model (week 1)
**Goal:** know what registers, flags and memory are, and read them in gdb.

## Read (1 h)
- 16 general registers (`rax rbx rcx rdx rsi rdi rbp rsp r8-r15`), `rip`, `rflags`. Sub-registers: `rax > eax > ax > al`.
- **Writing a 32-bit register zeroes the upper 32 bits**; writing 16/8-bit does not. So `mov eax, 1` and `mov rax, 1` leave the same value in `rax`, but the `eax` form encodes shorter. From here on the course uses the 32-bit form when the value fits, and `xor eax, eax` as the idiom for zeroing a register.
- Flags: ZF (zero), SF (sign), CF (carry), OF (overflow). Set by arithmetic/compare; used by jumps (module 3).
- Memory is bytes; x86 is **little-endian** (least significant byte at the lowest address).
- Hex and two's complement: `-1 == 0xFFFFFFFFFFFFFFFF`.

## Do (1 h)
Build [regs.asm](examples/regs.asm) with `make build FILE=modules/01-machine-model/examples/regs.asm`, run `gdb build/regs`, step with `stepi`, and predict `rax` after each line before looking.

## Lab (2 h)
[labs/bytes.asm](labs/bytes.asm). Build it with `make build`, then inspect the buffer with `x/4xb &buf` in gdb. Do the bonus: one `mov dword`.

## Check yourself
What is `rax` after `mov rax,-1` then `mov eax, 5`? Where does byte `0x0A` end up when you `mov dword [buf], 0x0A434241`?
