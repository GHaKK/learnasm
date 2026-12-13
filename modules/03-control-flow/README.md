# Module 03: Control flow (week 3)
**Goal:** express `if`, `while` and `for` with compare and jump.

## Read (1 h)
- `cmp a, b` computes `a-b` and sets flags only; `test a, b` is `a & b` (flags only). `test rax,rax` checks zero.
- Conditional jumps: `je/jne`, signed `jl/jle/jg/jge`, unsigned `jb/jbe/ja/jae`. Picking signed vs unsigned wrongly is a classic bug.
- Patterns: loop = label + body + `cmp`/`jcc` back; `if/else` = `jcc` over the block. Local labels start with `.`.
- Compiler idiom: check how `gcc -S -masm=intel -O0` writes a `for` loop and compare with yours.

## Do (1 h)
Run [loop.asm](examples/loop.asm); change the bound; rewrite it as a `do/while`.

## Lab (2 h)
[labs/fizzbuzz.asm](labs/fizzbuzz.asm). `print_num` is given as a black box. Bonus: count down 10 to 1.

## Check yourself
When does `jg` differ from `ja`? Why does `test eax,eax; jz` work?
