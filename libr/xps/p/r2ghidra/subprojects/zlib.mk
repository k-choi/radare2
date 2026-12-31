# zlib source is pinned in ghidra-native; keep its build output separate.
ZLIB_SOURCE=$(CURDIR)/ghidra-native/subprojects/zlib
ZLIB_BUILD=$(CURDIR)/build/zlib

.PHONY: zlib zlib_all zlib_clean

zlib:
	@test -x "$(ZLIB_SOURCE)/configure"
	@mkdir -p "$(ZLIB_BUILD)"
	@cd "$(ZLIB_BUILD)" && "$(ZLIB_SOURCE)/configure" --static
	$(MAKE) -C "$(ZLIB_BUILD)" -f Makefile libz.a

zlib_all: zlib

zlib_clean:
	@if [ -f "$(ZLIB_BUILD)/Makefile" ]; then $(MAKE) -C "$(ZLIB_BUILD)" -f Makefile clean; fi
