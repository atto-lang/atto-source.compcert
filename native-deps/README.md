# Archive session C emitter

This separate Linux host tool uses OCaml and the shared atto-source.llvm
session checker. It accepts only the regular archive_store session_blocking
profile. The checker restricts the digest to lowercase hexadecimal and
the plan to operation codes and decimal digits before C literal emission.
Keep this tool and the external launcher out of tenant distributions.

Build in the repository root with a trusted LLVM checkout and OCaml 5.

```sh
c++ -std=c++17 -Wall -Wextra -Werror -DATTO_SESSION_LIBRARY \
  -I"$LLVM/src/main/cpp" -c "$LLVM/native-deps/session-check.cpp" -o session.o
ocamlopt -o driver native-deps/check.c native-deps/session.ml session.o -cclib -lstdc++
export ATTO_SESSION_COMPCERT_PREVIEW="$PWD"
```

Run the atto-platform-conformance native-session-v1 suite. Preview builds
the emitted C with GCC and leaves CompCert execution pending. To use a
separately licensed and installed compiler, unset the preview variable,
set ATTO_SESSION_COMPCERT to this checkout, and provide CCOMP and
CCOMP_SHA256 as described there. No CompCert code is bundled. Even a
successful ccomp run covers only compilation of the emitted translation
unit. The checker, driver, linker, launcher and worker remain outside it.
