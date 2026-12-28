## Summary

Proves in Lean the written results on [Kalai's generalized upper bound conjecture for Eulerian lattices](https://github.com/1337isnot1337/solved-conjectures/tree/1bb7552bcb42d9f64aa1a70490b4d65ab771f729/results/eulerian-lattice-upper-bound).

- There is an Eulerian lattice of rank 6 with face numbers (784, 5880, 27440, 35280, 12938). The cyclic polytope C(5,117) has fewer facets, 12882, but more edges, 6786.
- The conjecture fails for d = 5, d = 7 and all d ≥ 9, by an arbitrarily large factor.
- It holds for d ≤ 4, so rank 6 is the smallest rank with a counterexample.

The cases d = 6 and d = 8 are open in the written proof and stay open. The conjecture for convex polytopes is not affected.

The status is **complete** (✅). No published theorem is assumed. The finite check of the 16-vertex complex runs in the Lean kernel, without `native_decide`. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1bb7552bcb42d9f64aa1a70490b4d65ab771f729/results/eulerian-lattice-upper-bound/FORMALIZATION.md).

## Definitions

The face numbers of C(d,n) are counts of exposed faces of the convex hull of n points on the moment curve in ℝ^d, with parameters 0, …, n−1. That other parameters give the same numbers is not proved.

## Differences from the written proof

- Lemma 5 uses a different surface with the same bounds.
- Lemma 7 has an explicit constant that is larger than the written one and is enough for Theorem 2.
- The exact number of facets of C(d,n) for general d is replaced by an upper bound.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.EulerianLatticeUpperBound` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
