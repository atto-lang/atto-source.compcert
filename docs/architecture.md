# atto-source.compcert architecture

Status: **scaffold** (2026-12-25). Nothing here is implemented beyond the fail-closed stub.

## Pipeline

```text
Atto MIR (restricted subset) -> Clight-compatible C -> ccomp (verified) -> assembly -> link
```

## What is shared, what is unique

| Layer | Source |
|---|---|
| Grammar and semantics | atto-spec (normative) |
| Portable core/alloc/std `.atto` | atto-common-source |
| Target profiles and capability limits | atto-target-profiles |
| Runtime root, scheduler, actor heaps (C ABI) | OresVM / ores-scheduler, consumed through the common native C ABI |
| Intermediate representation | A versioned Atto MIR interchange; until one is ratified, consume the typed linked IR contract (`atto-spec/language/typed-linked-ir-v1.md`) and record the exact schema version |
| **Unique to this repository** | **CompCert** `ccomp` as an external, separately installed tool; **Rocq** (Coq) for proofs against CompCert's Clight semantics; dune for the driver. |

The long-term goal is that frontends and backends combine through the MIR interchange (for example an OCaml frontend with a GCC backend), so this repository should keep its frontend and backend halves separable.

## Milestones

0. M0 scaffold, fail-closed stub and licensing note (this PR).
1. M1 scalar subset emitted as CompCert-accepted C; run through `ccomp`; compare against atto-source.gcc and atto-source.llvm.
2. M2 Rocq statement of Atto MIR scalar semantics and a proof that the emitter preserves it into Clight for the subset.
3. M3 safety-critical profile in atto-target-profiles: no dynamic allocation beyond declared arenas, bounded recursion.

## Risks and constraints

- **Licensing:** CompCert is not open-source software in the usual sense; its INRIA non-commercial licence and AbsInt commercial licence restrict use, while some files are dual-licensed. This repository must **not vendor CompCert** and must treat it as an external tool until the licensing review in [`docs/licensing.md`](docs/licensing.md) is resolved.
- CompCert's proof covers C to assembly. The Atto frontend, the emitter and the runtime are not covered unless separately proved.

## Evidence rules

Each milestone is complete only with executed positive and negative fixtures recorded in atto-platform-conformance (exact head, toolchain, target, executed steps). Golden-file or host-only tests are useful but are not guest-execution evidence.
