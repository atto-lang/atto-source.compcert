# CompCert licensing review (open)

CompCert is distributed by INRIA under a licence that permits evaluation, research and teaching but restricts commercial use; commercial licences are sold by AbsInt. Some CompCert files are dual-licensed under the GPL. Exact terms must be read from the CompCert distribution being used.

Until an owner-approved review concludes otherwise, this repository:

1. Does **not** vendor, fork or redistribute CompCert sources or binaries.
2. Treats `ccomp` as an external tool the user installs separately, recording its exact version in evidence.
3. Keeps Atto-authored Rocq proofs and the OCaml driver under the organization's own licence, independent of CompCert.
4. Does not claim that Atto programs are "verified" end to end: CompCert's theorem covers C-to-assembly only.

Open questions for the review: redistribution of generated C, use in CI on commercial infrastructure, and whether a GPL-only subset suffices.
