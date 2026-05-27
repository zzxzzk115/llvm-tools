# Release checklist

1. Create the GitHub repository, for example `zzxzzk115/llvm-tools`.
2. Push this xmake-repo skeleton.
3. Run the `package llvm tools` workflow with the target LLVM version.
4. Download or inspect the generated release asset hashes.
5. Add or update the platform-specific `add_versions` hashes in `packages/l/llvm-tools/xmake.lua` for each published version.
6. Test from a consumer repository:

```powershell
xmake repo -u
xmake require -y --info llvm-tools 21.1.0
```

The release archives intentionally contain only `bin/clangd` and
`bin/clang-format` to avoid pulling a full LLVM distribution into consumer
projects.


