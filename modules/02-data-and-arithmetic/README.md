# Module 02: Data and arithmetic (week 2)
**Goal:** move data, address memory, do integer math.

## Read (1 h)
- `mov dst, src` (no mem-to-mem). Size from register or `byte/word/dword/qword` prefix.
- Addressing: `[base + index*scale + disp]`, scale 1/2/4/8. Use `[rel label]` for position-independent access.
- `lea` computes an address without touching memory, so it doubles as fast arithmetic.
- `add sub inc dec neg`, `mul/imul`, `div/idiv` (divide `rdx:rax`; zero `rdx` first), `movzx/movsx` for widening.

## Do (1 h)
Step through [arith.asm](examples/arith.asm); check `rcx`, `rax`, `rdx` with `p $rax`, `p/x $rdx`.

## Lab (2 h)
[labs/printnum.asm](labs/printnum.asm): integer to decimal ASCII. Bonus: print 9876543210, then a negative number such as -42 (hint: `neg`, and print the `-` yourself).

## Check yourself
Why `xor edx, edx` before `div`? What does `lea rcx, [rax+rax*2]` compute?
