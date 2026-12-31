# Ghidra native and zlib are vendored at pinned revisions.
.PHONY: ghidra-native ghidra-native_all ghidra-native_clean

ghidra-native ghidra-native_all:
	@test -f ghidra-native/meson.build
	@test -f ghidra-native/VENDORED.md
	@test -f ghidra-native/subprojects/zlib/meson.build

ghidra-native_clean:
	@echo 'Vendored native sources remain in the Radare2 tree.'
