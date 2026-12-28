## Summary

Proves in Lean the written results on [periodic decomposition for one-parameter semigroups](https://github.com/1337isnot1337/solved-conjectures/tree/36315a75f5253ef66610f02a6c66f3bc922a395f/results/periodic-decomposition-semigroups). They answer parts 1 and 2 of Problem 3.33 of Farkas and Révész.

Let T(t) be a bounded strongly continuous semigroup on a Banach space. A sum of vectors with periods t₁, …, tₙ is annihilated by (T(t₁) − I)⋯(T(tₙ) − I). The problem asks whether every vector that this product annihilates is such a sum.

- The answer is yes for every real or complex Banach space, all t₁, …, tₙ ≥ 0 and every n.
- The same holds for bounded strongly continuous groups and all real parameters.
- If all parameters are nonzero, then the orbit of every such vector is relatively compact.
- Two examples show that boundedness and norm continuity are needed.

The status is **complete** (✅). No published theorem is assumed. Part 3 of the problem, on weaker topologies in general, is not answered in the written proof either. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/36315a75f5253ef66610f02a6c66f3bc922a395f/results/periodic-decomposition-semigroups/FORMALIZATION.md).

## Difference from the written proof

Limits of averages along one ultrafilter replace the Banach limit, the mean ergodic projections and Weyl's theorem.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PeriodicDecompositionSemigroups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
