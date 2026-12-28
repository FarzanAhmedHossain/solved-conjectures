## Summary

Proves in Lean the written results on [partitions of polynomial J-sets](https://github.com/1337isnot1337/solved-conjectures/tree/f3143a5f5fde6191f9bca1f7da36873fa182adb4/results/polynomial-j-sets):

- **Two-coloring.** Some J_p-set of positive integers is the disjoint union of two ordinary J-sets, neither of which is a J_p-set. So the J_p-sets are not strongly partition regular (Question 17 of Goswami, Luperi Baglini and Patra).
- **Countable case.** In a countably infinite semigroup in Zhang's setting, every J_p-set is a disjoint union of infinitely many J_p-sets, and contains continuum many infinite J_p-sets with pairwise finite intersections.
- **General case.** Both assertions fail for a semigroup of size ℵ₂ in an integral domain (Zhang, Question 5.10).
- The positive statement quoted in the proof is included: every finite coloring of the whole semigroup has a J_p cell.

The status is **complete** (✅). The polynomial van der Waerden theorem along finite sums, which the text cites from the literature, is proved here and not assumed. The places where the Lean argument differs from the text are listed in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f3143a5f5fde6191f9bca1f7da36873fa182adb4/results/polynomial-j-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PolynomialJSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
