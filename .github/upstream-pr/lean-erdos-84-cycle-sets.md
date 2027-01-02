## Summary

Formalizes the written proofs on [the number of sets of cycle lengths (Erdős 84)](https://github.com/1337isnot1337/solved-conjectures/tree/8e9cce5d81bf7ec6a2d0e8927ae23f84a38672fa/results/erdos-84-cycle-sets). The status is **complete** (✅) for the theorems of that page, which are partial progress on the problem. No published theorem is assumed.

**Proved**, where f(n) is the number of sets of cycle lengths of graphs on n vertices

- `power_saving`: f(n) ≤ 2^(n − n^θ) for every θ < 1/α and all large n, where α is the root of x³ − 4x + 2 in (1, 2). `power_saving_explicit` is the case θ = 0.5969.
- `lower_bound`: f(n) ≥ 2^(n/2) for even n ≥ 4.
- `weighted_cover` and `weighted_cover_sharp`: the covering estimate for Hamiltonian graphs with at least n + p edges, and a proof that its exponent √p has the right order.
- The named lemmas: the support, thinning and cut lemmas, the encoding bound and the count of exceptional sets.

**Also proved, because the argument needs it**

- `katz_tao`: the projection theorem of Katz and Tao with exponent α, for rational slopes, by an entropy argument.

**Differences from the written proofs**

- The square-root bound is derived from the power bound. The encoding bound, which the written proof uses for it, is proved separately.
- The cut lemma needs no upper bound on the number of links.

**Not covered**

- The computed value f(11) = 247 of another author.
- The open question whether f(n)/2^(n/2) tends to infinity.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8e9cce5d81bf7ec6a2d0e8927ae23f84a38672fa/results/erdos-84-cycle-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos84CycleSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
