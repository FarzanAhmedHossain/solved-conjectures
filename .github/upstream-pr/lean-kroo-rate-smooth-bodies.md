## Summary

Proves in Lean the written results on [the rate of homogeneous approximation on smooth convex bodies](https://github.com/1337isnot1337/solved-conjectures/tree/24f390e81510c0d7ccff73fd59eccd187a9b2ae6/results/kroo-rate-smooth-bodies). They answer Problem 2 of Kroó's 2023 survey.

The problem asks how well a Lipschitz function on the boundary of a symmetric convex body can be approximated by a sum of a homogeneous polynomial of degree n and one of degree n + 1.

- If the boundary is of class C², or only of class C¹·¹, then the uniform error is at most C/n times the supremum plus the Lipschitz constant of the function. The constant C depends only on the body.
- The order 1/n is optimal. On the unit sphere in every dimension at least 2, the error for |x₁| is at least 1/(48n) for every n ≥ 1.

The status is **complete** (✅). No published theorem is assumed. The written proof quotes a theorem of Bernstein for the optimal order, and a direct argument replaces it here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/24f390e81510c0d7ccff73fd59eccd187a9b2ae6/results/kroo-rate-smooth-bodies/FORMALIZATION.md).

## Difference from the written proof

The integral operator integrates over a shell around the boundary and not over the boundary itself, so no surface measure is needed.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KrooRateSmoothBodies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
