## Summary

Proves in Lean the new part of the written results on [stabbing triangles by flats of codimension two](https://github.com/1337isnot1337/solved-conjectures/tree/14ac3cc860dc49b138bbec739f286c311c13635c/results/stabbing-triangles-flats), which settle a constant of Bukh, Matoušek and Nivasch.

Proved without assumptions, for every d ≥ 2 and every n, with one set S of n points in general position in ℝᵈ:

- Every (d−2)-flat meets at most n³/24·(1 − 1/(2d−1)²) + (d−1)n² of the closed triangles spanned by S. So the constant c(d, d−2) is at most (1 − 1/(2d−1)²)/24.
- Every (d−2)-flat lies in a closed halfspace with at most (d−1)n/(2d−1) + 2d − 1 points of S.

The status is **partial** (🟡). The equality for c(d, d−2) also needs the lower bound of Bukh, Matoušek and Nivasch. This published theorem is not proved here. It is the explicit hypothesis `BukhMatousekNivaschLowerBound` of `stabbingConstant_eq`, and the module checks that it follows from the theorem as printed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/14ac3cc860dc49b138bbec739f286c311c13635c/results/stabbing-triangles-flats/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.StabbingTrianglesFlats` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
