#import "Basic";
#import "Bindings_Generator";
#import "Compiler";

#run {
    set_build_options_dc(.{do_output = false});
    if !build_bindings() {
        compiler_set_workspace_status(.FAILED);
    }
}

build_bindings :: () -> bool {
    opts: Generate_Bindings_Options;
    {
        using opts;

        array_add(*source_files, "include/git2.h");
        array_add(*include_paths, "include");


        #if OS == .WINDOWS {
            array_add(*libraries, .{"windows/git2", "libgit2"});
        }
        else #if OS == .LINUX {
            array_add(*libraries, .{"linux/libgit2", "libgit2"});
        }
        else #if OS == MACOS {
            array_add(*libraries, .{"macos/libgit2", "libgit2"});
        }

        // array_add(*strip_prefixes, "git_", "GIT_", "git", "GIT");

        strip_enum_prefixes = true;
        auto_detect_enum_prefixes = true;
        generate_compile_time_struct_checks = false;
        alias_original_enum_names = false;

        generate_library_declarations = false;
        footer = #string JAI
#if OS == .WINDOWS {
    libgit2  :: #library "windows/git2";
    winhttp  :: #library,system,link_always "winhttp";
    rpcrt4   :: #library,system,link_always "rpcrt4";
    crypt32  :: #library,system,link_always "crypt32";
    ws2_32   :: #library,system,link_always "ws2_32";
    advapi32 :: #library,system,link_always "advapi32";
    ole32    :: #library,system,link_always "ole32";
    uuid     :: #library,system,link_always "uuid";
    oldnames :: #library,system,link_always "oldnames";
} else #if OS == .LINUX {
    libgit2   :: #library "linux/libgit2";
    pthread   :: #library,system,link_always "libpthread";
    z         :: #library,system,link_always "libz";
    ssl       :: #library,system,link_always "libssl";
    crypto    :: #library,system,link_always "libcrypto";
} else #if OS == .MACOS {
    libgit2   :: #library "macos/libgit2";
    iconv     :: #library,system,link_always "libiconv";
    z         :: #library,system,link_always "libz";
}
JAI;
    }

    return generate_bindings(opts, "bindings.jai");
}