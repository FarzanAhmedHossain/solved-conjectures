## Summary

Formalizes the written proof on [the largest family of congruent or similar triangles in even dimensions](https://github.com/1337isnot1337/solved-conjectures/tree/0c7f8ecd895b3cbf9e455f57f9094bc63d36641c/results/erdos-purdy-triangle-shapes), which answers two questions of Erdős and Purdy (1971) in even dimensions at least six. The status is **complete** (✅): no published theorem is assumed. The equilateral counts of Clemen, Dumitrescu and Liu are proved as part of the development.

**Proved**, for every even dimension d = 2r ≥ 6 and all sufficiently large n

- The exact maximum for congruent triangles. Only equilateral triangles reach it.
- The exact maximum for similar triangles. Only equilateral triangles reach it, except in dimension six when n = 12k ± j with k composite and 1 ≤ j ≤ 3. There an isosceles triangle with unequal base and legs wins, and the formula with the least prime factor of k is proved.
- Every optimal point set lies on r circles with a common centre in mutually perpendicular planes. For equilateral triangles all optimal sets are described exactly.
- In the exceptional cases: the winning shapes, their number, and that each has one optimal point set up to similarity. The number of shapes is unbounded.
- The table of minimizing size vectors in Section 6.

The modules reuse the checked `ErdosPurdyIsoscelesTriangles` development that is already on main.

**Not covered**

- Explicit thresholds in n, odd dimensions, and even dimensions below six, as in the written proof.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0c7f8ecd895b3cbf9e455f57f9094bc63d36641c/results/erdos-purdy-triangle-shapes/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPurdyTriangleShapes` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
