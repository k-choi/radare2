# Vendored Ghidra bridge sources

These sources are ordinary files in the Radare2 checkout. Make and Meson use the
local trees and do not clone or fetch dependencies during configuration.

- `r2ghidra`: `radareorg/r2ghidra` commit `1cfd5a7eca1c94bf07b7f07adbd0b610f3ccf415`.
- `ghidra-native`: `radareorg/ghidra-native` commit `dffb74ff130acc94bfa50e2172371e95d391045e`.
  Its checked-in patch stack is applied to the vendored native source.
- `zlib`: `madler/zlib` commit `51b7f2abdade71cd9bb0e7a373ef2610ec6f9daf`.
  The bridge stores it once at the sibling path `../zlib` with its pinned Meson definition.

Keep the accompanying `LICENSE.md`, native `LICENSE`, and zlib `LICENSE` files
with their source trees.
