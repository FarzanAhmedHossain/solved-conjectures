## Summary

Formalizes the written proofs on [strong colorability at fixed partition width](https://github.com/1337isnot1337/solved-conjectures/tree/1fa15cd35e6caeb2d0c73d5a38a62d86ea814854/results/strong-colorability). The status is **complete** (✅) for the theorems of that page, which are a partial result. **The strong colorability conjecture, with exactly 2d colors at width 2d, stays open.** No published theorem is assumed.

F(k, d) is the largest number of colors needed over all finite graphs of maximum degree at most d and all partitions into parts of at most k vertices, where each part must get distinct colors.

**Proved**

- `F_asymptotic`: max(k, 2d) ≤ F(k, d) ≤ (1 + o(1))·max(k, 2d), uniformly for 1 ≤ d ≤ k as k grows. In particular F(2d, d) = 2d + o(d).
- `lower_example`: explicit graphs for the lower bound.
- `local_sampling`: random partial independent transversals in which every vertex of a part has the same average probability and each decision uses only nearby independent inputs.
- `packing`: a strong coloring with at most (1 − η/4)k colors outside a set that is small in every part and every neighborhood.
- `extra_palette`: a strong coloring in which few vertices of each part and each neighborhood use a color beyond the first max(k, 2d).

**Differences from the written proof**

- Random color classes replace continuous priorities in the local search.
- Samples of a part are drawn with replacement.
- Random rounding to a grid replaces continuous noise.

The fixed point theorem and the local lemma are reused from merged modules.

**Not covered**

- The exact conjecture.
- The finite diagnostic script and the literature comparisons.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1fa15cd35e6caeb2d0c73d5a38a62d86ea814854/results/strong-colorability/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.StrongColorability` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
