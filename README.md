# llvm-tools

Tiny xmake-repo package for developer LLVM tools.

This repository publishes release archives that contain only:

- `bin/clangd(.exe)`
- `bin/clang-format(.exe)`

The goal is to avoid requiring the full LLVM package when projects only need
editor tooling binaries.

## xmake usage

Add this repository and require the host binary package:

```lua
add_repositories("llvm-tools https://github.com/zzxzzk115/llvm-tools.git")
add_requires("llvm-tools 21.1.0", {host = true, kind = "binary"})
```

Use the package install directory to locate tools:

```lua
local pkg = project.required_package("llvm-tools")
local clangd = path.join(pkg:installdir(), "bin", is_host("windows") and "clangd.exe" or "clangd")
local clang_format = path.join(pkg:installdir(), "bin", is_host("windows") and "clang-format.exe" or "clang-format")
```

## Release assets

The package expects assets named:

```text
llvm-tools-<version>-windows-x64.zip
llvm-tools-<version>-linux-x64.tar.xz
```

Each archive should extract to a directory containing `bin/clangd` and`r`n`bin/clang-format`. LLVM 21.1.0 has no official macOS binary archive, so this`r`nworkflow currently publishes Windows x64 and Linux x64 assets only.

