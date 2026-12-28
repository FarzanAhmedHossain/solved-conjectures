## Summary

Proves in Lean the written results on [paths of finite length that end at a non-peak point](https://github.com/1337isnot1337/solved-conjectures/tree/42533d00c23c3cce94861e1435ca01e34b11023c/results/non-peak-points-finite-paths). They answer Øksendal's question, Problem 7.47 of Hayman and Lingham.

Let K be a compact subset of the plane and R(K) the algebra of uniform limits on K of rational functions with poles outside K.

- Let the probability measure μ on K represent x₀. Then there is a random path in K that starts at x₀, whose end has the law μ and whose mean length is at most 2√(area(K)/π).
- Every point of K that is not a peak point is the end of a simple arc of finite length in K.
- Two points of the same Gleason part are joined by a path of finite length in K that has length zero outside the part and stays in its closure.

The status is **complete** (✅). No published theorem is assumed. The description of peak points by representing measures and Bishop's theorem on Gleason parts, which the written proof cites, are proved here. Weighted distances, separation of convex sets and Prokhorov's theorem replace the flow of Dacorogna and Moser.

The remarks on earlier work, such as the consequence for R(K) = C(K), are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/42533d00c23c3cce94861e1435ca01e34b11023c/results/non-peak-points-finite-paths/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.NonPeakPointsFinitePaths` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
