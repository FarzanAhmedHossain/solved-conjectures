## Summary

Proves in Lean the written results on [size thresholds for the intersecting shadow inequality](https://github.com/1337isnot1337/solved-conjectures/tree/fd6a356a2f9ea2544ab193e07feb2b2c48695171/results/intersecting-shadow-threshold), which answer Problem 7.4 of Frankl and Katona.

- For 1 ≤ j < t and k > t+w+1, the least sufficient constant is the finite maximum in formula (3) of the written proof. It is rational and does not depend on k.
- For k = t+w+1, the largest size of a counterexample is eventually the integer in formula (14).
- That integer at the largest width is also the least constant that works for all widths at once.
- For t = 2, j = 1, w = 5 and k ≥ 9 the least constant is 3007 + 1/35.
- For j = t, and at the width k−t, no size condition is needed.

The status is **complete** (✅). No published theorem is assumed. Katona's intersecting shadow theorem is not in Mathlib and is proved here. The Kruskal–Katona theorem comes from Mathlib. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/fd6a356a2f9ea2544ab193e07feb2b2c48695171/results/intersecting-shadow-threshold/FORMALIZATION.md).

## Difference from the written proof

In the example, the Lovász form of Kruskal–Katona and the case distinction are replaced by a double count, a bound from the binomial representation and a finite check in the Lean kernel.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.IntersectingShadowThreshold` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
