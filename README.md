# atto-source.compcert

> **AI agent instructions (organization-wide):** Before working on code, issues, or pull requests, read and follow the [organization `AGENTS.md`](https://github.com/atto-lang/.github/blob/main/AGENTS.md) and this repository's [`AGENTS.md`](AGENTS.md).

AttoLang CompCert verified native compilation path.

## Design role

**Verified native compilation path.** Lower a restricted, safety-critical Atto subset to the C subset accepted by CompCert (Clight-compatible) so the C-to-assembly step is covered by CompCert's mechanized correctness proof, and connect Atto-side proofs (Rocq) to CompCert's semantics.

- **Implementation language:** OCaml 5 (driver) and Rocq (proofs)
- **Toolkit:** **CompCert** `ccomp` as an external, separately installed tool; **Rocq** (Coq) for proofs against CompCert's Clight semantics; dune for the driver.
- **Driver binary:** `attoc-compcert`

```text
Atto MIR (restricted subset) -> Clight-compatible C -> ccomp (verified) -> assembly -> link
```

This compiler is one of several independent `atto-source.*` implementations. Its value is that it is built on a **different toolkit** from the existing Java, Rust, LLVM, .NET, Cranelift, WASM and Forge compilers, so disagreements between implementations expose specification gaps and compiler bugs. See [`docs/architecture.md`](docs/architecture.md).

## Shared contracts (non-negotiable)

- **One language.** [atto-spec](https://github.com/atto-lang/atto-spec) defines observable semantics. Selecting this compiler must not change ownership, actor isolation, effects, suspension, failure or numeric behaviour. Unsupported constructs are **rejected with a diagnostic** (`ATTO-E-CAPABILITY-UNSUPPORTED` / `ATTO-E-BACKEND-*`), never emulated with weaker semantics.
- **Full AOT, zero guest GC.** The implementation language of this compiler may have its own runtime or GC; that runs only at compile time. Compiled guests link no tracing GC, interpreter or JIT in sealed AOT profiles.
- **Actors and continuations.** Actor-native execution, isolated actor heaps, stackless continuations, single-threaded and multithreaded parity, and the common native C ABI with the OresVM runtime root are required before any guest-execution claim.
- **Portable sources.** Core, alloc and std APIs come from [atto-common-source](https://github.com/atto-lang/atto-common-source); target constraints from [atto-target-profiles](https://github.com/atto-lang/atto-target-profiles). Do not fork them here.
- **Evidence.** Positive and negative guest results go to [atto-platform-conformance](https://github.com/atto-lang/atto-platform-conformance) and [atto-compilers-parity-testing](https://github.com/atto-lang/atto-compilers-parity-testing) as `passed`, `failed`, `unsupported` or `not executed`, with exact head, toolchain, target and nonzero executed steps. Host-only, parser-only and zero-step CI are NOT_EXECUTED.
- **Tooling.** Diagnostics follow [portable compiler diagnostics](https://github.com/atto-lang/atto-spec/blob/main/language/compiler-diagnostics-v1.md) and the structured `--diagnostics-v1/v2` transport. Editor support goes through the semantic provider interface proposed in [atto-spec#1062](https://github.com/atto-lang/atto-spec/pull/1062), not a second parser.
- **Naming.** Callables are `snake_case`, types `UpperCamelCase`. Source files use `.atto`.

## Current status

**Scaffold only.** The `attoc-compcert` stub prints its version and **refuses every compilation request** with exit code 2 and an `ATTO-E-CAPABILITY-UNSUPPORTED` message on stderr, so nothing can mistake it for a working compiler. Built and smoke-tested locally on macOS on 2026-12-25 with OCaml 5.5.2 + dune (CompCert not required by the stub); CI runs the same build and smoke test on Ubuntu (`.github/workflows/ci.yml`).

Capability state lives in [`atto-capabilities.json`](atto-capabilities.json): every feature is `not_executed`, certification `NOT_CERTIFIED`.

## Build and smoke test

```sh
dune build && ./tests/smoke.sh _build/default/bin/main.exe
```

## Roadmap (intent, not feature support)

- M0 scaffold, fail-closed stub and licensing note (this PR).
- M1 scalar subset emitted as CompCert-accepted C; run through `ccomp`; compare against atto-source.gcc and atto-source.llvm.
- M2 Rocq statement of Atto MIR scalar semantics and a proof that the emitter preserves it into Clight for the subset.
- M3 safety-critical profile in atto-target-profiles: no dynamic allocation beyond declared arenas, bounded recursion.
