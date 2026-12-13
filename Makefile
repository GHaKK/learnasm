# make test            build every example and verify every solution
# make check LAB=modules/00-setup/labs/hello.asm   check YOUR lab file
# make build FILE=modules/00-setup/examples/hello.asm   build with debug info into build/
# make clean
.PHONY: test check build clean
test:
	@fail=0; for f in modules/*/examples/*.asm modules/*/solutions/*.asm; do \
	  [ -e "$$f" ] || continue; scripts/check.sh "$$f" || fail=1; done; exit $$fail
check:
	@test -n "$(LAB)" || { echo "usage: make check LAB=path/to/file.asm"; exit 2; }
	@scripts/check.sh "$(LAB)"
build:
	@test -n "$(FILE)" || { echo "usage: make build FILE=path/to/file.asm"; exit 2; }
	@mkdir -p build
	nasm -felf64 -g -F dwarf "$(FILE)" -o build/$(basename $(notdir $(FILE))).o
	ld -o build/$(basename $(notdir $(FILE))) build/$(basename $(notdir $(FILE))).o
	@echo "built build/$(basename $(notdir $(FILE)))  (run it, or: gdb build/$(basename $(notdir $(FILE))))"
clean:
	rm -rf build
	find . -name '*.o' -delete
