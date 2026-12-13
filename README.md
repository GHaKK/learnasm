# Learn x86-64 Assembly (NASM, Intel syntax)

A hands-on course (a setup week plus 12 weekly modules) for programmers who know C/C++ and want to read and write x86-64 assembly on Linux, with a reverse-engineering and security focus.

- **Pace:** ~4 hours/week (1 h reading, 1 h guided examples, 2 h labs)
- **Tools:** `nasm`, `ld`, `gcc`, `gdb`, `make` (see [SETUP.md](SETUP.md))
- **Method:** every module has a lesson, runnable examples, a lab with an automatic checker, and a reference solution. Try the lab before opening `solutions/`.

## How to use
```sh
make check LAB=modules/00-setup/labs/hello.asm   # check your own lab
make build FILE=modules/00-setup/examples/hello.asm  # build into build/ to run or debug: gdb build/hello
make test                                        # build all examples, verify all solutions (maintainers/CI)
```

## Syllabus
| Wk | Module | Lab | Status |
|----|--------|-----|--------|
| 0 | [Setup](modules/00-setup) | Hello world via syscall | ready |
| 1 | [Machine model](modules/01-machine-model) | Build a string byte by byte, inspect in gdb | ready |
| 2 | [Data and arithmetic](modules/02-data-and-arithmetic) | Print a number in decimal | ready |
| 3 | [Control flow](modules/03-control-flow) | FizzBuzz | ready |
| 4 | [Stack and procedures](modules/04-stack-and-procedures) | Recursive factorial/fibonacci | outline |
| 5 | [Calling convention and C interop](modules/05-calling-convention) | Call libc from asm, asm from C | outline |
| 6 | [Arrays and strings](modules/06-arrays-and-strings) | strlen/strcpy/memcmp | outline |
| 7 | [Syscalls and I/O](modules/07-syscalls-and-io) | mini `cat` and `echo` | outline |
| 8 | [Bit ops and SIMD intro](modules/08-bitops-and-simd) | popcount, XOR cipher | outline |
| 9 | [Reading compiler output](modules/09-compiler-output) | C to asm and back | outline |
| 10 | [RE tooling](modules/10-re-tooling) | Crackmes 1-2 | outline |
| 11 | [Security basics](modules/11-security-basics) | Stack overflow lab (own binaries only) | outline |
| 12 | [Capstone](modules/12-capstone) | Crackme 3 + own tool in asm | outline |

Progress tracker: copy the table into your notes and tick modules off as you finish them.

## Core references
- Instruction reference (from the Intel SDM): <https://www.felixcloutier.com/x86/>
- System V AMD64 ABI, Linux syscall table, Compiler Explorer (<https://godbolt.org>)
- Books: Ray Seyfarth, *Introduction to 64-Bit Assembly Programming for Linux and OS X*; Dennis Andriesse, *Practical Binary Analysis*
- Practice: <https://pwn.college>, <https://crackmes.one>, OverTheWire Narnia/Behemoth

## Ethics
Security labs use binaries you build yourself. Only analyse or attack software you own or have permission to test.

License: MIT. Contributions welcome, see [CONTRIBUTING.md](CONTRIBUTING.md).
