# make test            build every example and verify every solution
# make check LAB=modules/00-setup/labs/hello.asm   check YOUR lab file
# make clean
.PHONY: test check clean
test:
	@fail=0; for f in modules/*/examples/*.asm modules/*/solutions/*.asm; do \
	  [ -e "$$f" ] || continue; scripts/check.sh "$$f" || fail=1; done; exit $$fail
check:
	@test -n "$(LAB)" || { echo "usage: make check LAB=path/to/file.asm"; exit 2; }
	@scripts/check.sh "$(LAB)"
clean:
	find . -name '*.o' -delete
