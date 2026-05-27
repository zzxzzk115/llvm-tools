package("llvm-tools")
    set_kind("binary")
    set_homepage("https://llvm.org/")
    set_description("clangd and clang-format binaries extracted from LLVM releases")
    set_license("Apache-2.0 WITH LLVM-exception")

    if is_host("windows") then
        add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-windows-x64.zip")
        add_versions("21.1.0", "3ea0d6ee78ed6baeb2a8cacba3fa750dad518a864612e7b1b74882882a62e6f0")
    elseif is_host("linux") then
        add_urls("https://github.com/zzxzzk115/llvm-tools/releases/download/$(version)/llvm-tools-$(version)-linux-x64.tar.xz")
        add_versions("21.1.0", "f463100966cc646f76c45e8f90bbff6602b92be9bbeccc8b57b89a48319adad1")
    end

    on_install(function (package)
        local ext = is_host("windows") and ".exe" or ""
        os.mkdir(package:installdir("bin"))
        os.cp("clangd" .. ext, package:installdir("bin"))
        os.cp("clang-format" .. ext, package:installdir("bin"))
    end)

    on_test(function (package)
        local ext = is_host("windows") and ".exe" or ""
        assert(os.isfile(path.join(package:installdir(), "bin", "clangd" .. ext)))
        assert(os.isfile(path.join(package:installdir(), "bin", "clang-format" .. ext)))
    end)
package_end()
