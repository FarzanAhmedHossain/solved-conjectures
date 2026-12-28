## Summary

Proves in Lean the written results on [Zanello's Interval Conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/914c4c1ed92e7df564aed765ba6ed05a22394350/results/zanello-level-interval) for level algebras, Conjecture 1.1(i).

A vector is level if it is the Hilbert function of a level algebra, a graded Artinian quotient of a polynomial ring whose socle is its last nonzero degree. The conjecture says that if two level vectors differ in one position only, every integer between the two values there also gives a level vector.

- The conjecture is false over every field. The vectors (1, 15, 16, 12, 2) and (1, 15, 18, 12, 2) are level and (1, 15, 17, 12, 2) is not.
- In a family of quartic vectors the middle entry takes exactly three values.
- In every socle degree from four on there are gaps of every length.
- In socle degree three the conjecture holds over every infinite field in which 2 ≠ 0. So in characteristic zero it holds in socle degree e exactly when e ≤ 3.

The status is **complete** (✅). No published theorem is assumed. The cases of Macaulay's growth theorem that the written proofs cite are proved here. Part (ii) of the conjecture, on Gorenstein algebras, is not treated. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/914c4c1ed92e7df564aed765ba6ed05a22394350/results/zanello-level-interval/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZanelloLevelInterval` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
