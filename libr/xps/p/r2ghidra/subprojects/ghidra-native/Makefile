BUILD_TYPE := release

.PHONY: all clean mrproper patch test

all:
	@if [ -d build/meson-private ]; then meson configure build -Dbuildtype=$(BUILD_TYPE); else meson setup build --buildtype=$(BUILD_TYPE); fi
	meson compile -C build

clean:
	@if [ -d build/meson-private ]; then meson compile -C build --clean; fi

mrproper: clean
	@echo 'Vendored Ghidra sources remain in the Radare2 tree.'

patch:
	@test -f VENDORED.md

test:
	@if [ -d build/meson-private ]; then meson configure build -Dbuildtype=release -Dtests=true; else meson setup build --buildtype=release -Dtests=true; fi
	meson compile -C build
	meson test -C build --print-errorlogs
