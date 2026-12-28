## Summary

Proves in Lean the written results on [pairs of entries of Gorenstein Hilbert functions](https://github.com/1337isnot1337/solved-conjectures/tree/c36ce16511787ec0045b05f39cf3cfb61131a35c/results/gorenstein-hilbert-minima). They answer Question 12 of Migliore, Nagel and Zanello.

Consider standard graded Artinian Gorenstein algebras of socle degree e over a field k, and let 1 ≤ i < j ≤ e/2.

- Among those with h_i = n ≥ 1, the possible values of h_j are all integers from an explicit minimum to Macaulay growth. Neither endpoint depends on the field, which may be finite.
- The minimum is given by a finite formula in Macaulay growth.
- This classifies the Hilbert functions in socle degrees four and five.
- The lower bound of Migliore, Nagel and Zanello for h₂ is proved, with an exact test for when it is attained. For e = 4 the bound for h₁ = 10 is not attained and the bound for h₁ = 13 is.

The status is **complete** (✅). No published theorem is assumed. The needed parts of Macaulay's theorem are proved here. In place of the cited theorem of Fortin and Reutenauer, a rank statement over a specific division ring is proved. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c36ce16511787ec0045b05f39cf3cfb61131a35c/results/gorenstein-hilbert-minima/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GorensteinHilbertMinima` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
