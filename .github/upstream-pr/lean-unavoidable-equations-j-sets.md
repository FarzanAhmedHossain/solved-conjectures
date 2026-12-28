## Summary

Proves in Lean the written results on [unavoidable polynomial equations in J-sets](https://github.com/1337isnot1337/solved-conjectures/tree/249a863cf55bfa72d67d6079bc62b3e2efbb69b2/results/unavoidable-equations-j-sets). They answer Questions 20, 21 and 22 of Goswami, Luperi Baglini and Patra.

Let R be a polynomial with integer coefficients in s variables. A set A solves R if it contains x₀, …, xₛ, not all equal, with R(x₁ − x₀, …, xₛ − x₀) = 0.

- Every J-set solves R exactly when R vanishes on a rational line through the origin.
- If the tests use polynomials of degree at most d, the condition is that R vanishes on a nonzero rational polynomial curve of degree at most d through the origin. For PP-rich sets the degree is not bounded. The criterion also holds for finite systems.
- Some C-set is not PP-rich and contains no b, b + t, b + t² with t ≥ 1.
- Some PP-rich set is not a J-set, and its differences miss all finite sums of some sequence.

The status is **complete** (✅). No published theorem is assumed. The coloring theorem cited from Bergelson, Johnson and Moreira is replaced by a proof from the polynomial van der Waerden theorem in the existing module PolynomialJSets, and the partition regularity of PP-rich sets is proved. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/249a863cf55bfa72d67d6079bc62b3e2efbb69b2/results/unavoidable-equations-j-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.UnavoidableEquationsJSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
