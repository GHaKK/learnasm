# Setup

Linux x86-64 (native or VM/WSL2). Apple Silicon Macs need an x86-64 VM or container.

| Distro | Command |
|--------|---------|
| Arch | `sudo pacman -S nasm gcc gdb binutils make git` |
| Debian/Ubuntu | `sudo apt install nasm gcc gdb binutils make git` |
| Fedora | `sudo dnf install nasm gcc gdb binutils make git` |

Verify: `nasm -v && ld -v && gdb --version && make test`

## Recommended gdb extension
Install one of [pwndbg](https://github.com/pwndbg/pwndbg) or [GEF](https://github.com/hugsy/gef) for a readable register/stack view. Plain gdb works too: `layout regs`, `stepi`, `info registers`.

## Editor
Any editor; enable NASM syntax highlighting.
