## Summary

Completes the partial formalization of [order-three symmetry in quadratic 3-to-1 functions](https://github.com/1337isnot1337/solved-conjectures/tree/1378bd643cd6ad7f75e56c9092674831d9abfb15/results/quadratic-triplicate-functions). All theorems of the two written proofs are now proved, so the status row moves from partial to **complete** (✅). No published theorem is assumed. The two general conjectures of Budaghyan, Ivkovic and Kaleyski remain open.

**Proved in this pull request**

- Condition 4 implies condition 2 of the radical test, in dimension at least six. If one nonzero input has fewer than a quarter of all partners failing, the function has a linear symmetry of order three. This was the missing step.
- The equivalence of all four conditions, as one theorem.
- Without the symmetry, at least a quarter of all partners fail at every nonzero input.
- Each failing pair has exactly Q witnesses. The sum of the radical sizes is zero or at least Q²(Q − 1)/2.
- The bound on the density of compatible pairs when one of the conjectured properties fails.
- The cube map on the field with 64 elements satisfies the hypotheses, so the theorems in dimension at least six are not vacuous.
- The compatibility relation used in the earlier modules agrees with Definition 6 of the source.

**Differences from the text**

- The stability lemma for quadratic maps has a different proof. It counts subgroups and uses neither the minimum weight theorem for Reed–Muller codes nor the case analysis in the exterior square.

**Not covered**

- The two Python checks. The proofs do not depend on them.

The earlier modules are unchanged. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1378bd643cd6ad7f75e56c9092674831d9abfb15/results/quadratic-triplicate-functions/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.QuadraticTriplicateRadicalTest` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems beyond our own earlier partial modules.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
