package("llvm-tools")
    set_kind("binary")
    set_homepage("https://llvm.org/")
    set_description("clangd and clang-format binaries extracted from LLVM releases")
    set_license("Apache-2.0 WITH LLVM-exception")

    -- Add real hashes after publishing release assets. Example:
    -- add_versions("21.1.0", "<sha256>")

    if is_plat("windows") then
        add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-windows-x64.zip")
    elseif is_plat("linux") then
        add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-linux-x64.tar.xz")
    elseif is_plat("macosx") then
        if os.arch() == "arm64" then
            add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-macos-arm64.tar.xz")
        else
            add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-macos-x64.tar.xz")
        end
    end

    on_install(function (package)
        os.cp("*", package:installdir())
    end)

    on_test(function (package)
        local ext = package:is_plat("windows") and ".exe" or ""
        assert(os.isfile(path.join(package:installdir(), "bin", "clangd" .. ext)))
        assert(os.isfile(path.join(package:installdir(), "bin", "clang-format" .. ext)))
    end)
package_end()


