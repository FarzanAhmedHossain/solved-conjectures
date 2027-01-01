This formalizes part of the repository's own result on [path decompositions of uniform independent blow-ups](https://github.com/1337isnot1337/solved-conjectures/blob/8c4ec37dfb7c16488e3a4b99e8b2909c141a1cdd/results/gallai-uniform-independent-blowups/PROOF.md). The unrestricted Gallai conjecture remains open.

[`GallaiBlowups.lean`](https://github.com/1337isnot1337/solved-conjectures/blob/8c4ec37dfb7c16488e3a4b99e8b2909c141a1cdd/lean/Conjectures/GallaiBlowups.lean) proves:

- a partition of `G` into `r` simple paths lifts to one of `G[m]` into `m·r` paths, for every `m ≥ 1` (statement 1);
- a blown-up cycle `C[m]` splits into `m + 1` paths when the cycle is even or `m` is odd, and never into `m` or fewer;
- paths and cycles partitioning `G` give `m(p + q) + q` paths in `G[m]`, under the same parity condition on the cycles.

Not formalized: the cycle count for odd cycles with even `m`, and Lovász's theorem with the corollaries that use it. The status is partial. See the [scope](https://github.com/1337isnot1337/solved-conjectures/blob/8c4ec37dfb7c16488e3a4b99e8b2909c141a1cdd/results/gallai-uniform-independent-blowups/FORMALIZATION.md), which also records the search for existing Lean.

Checks run locally: `scripts/verify_lean_target.py` on the four main theorems (strict source, standard axioms only, stock-kernel replay), `check_readme_verification.py` and `check_lean_docs.py`. The full `scripts/verify_lean.sh` and hosted math rendering were not run locally. No independent review. No ranked README row changes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
