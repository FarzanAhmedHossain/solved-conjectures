## Summary

Proves in Lean the written results on [the maximum number of isosceles triangles in space](https://github.com/1337isnot1337/solved-conjectures/tree/4ed542a521f918753b9f2ad57b59040ebc861337/results/erdos-purdy-isosceles-triangles), on a question of Erdős and Purdy.

An equilateral triangle counts once, and a point with two others symmetric about it on a line does not count.

- In dimension three, for all large n, the maximum is the largest value of m·C(c,2) + c·J(m) + T(c) with c + m = n, with explicit J and T. Every maximizing set lies on a circle and its perpendicular axis.
- In every fixed dimension at least four there is a formula of the same kind. The maximizing sets lie on circles of equal radius in orthogonal planes, with the common center in even dimension and an axis in odd dimension.
- In dimension three, a set with nearly 2n³/27 triangles is close to this shape. There are similar statements in the other dimensions.
- The maximum is eventually a quasipolynomial in n for each fixed dimension at least three.

The status is **complete** (✅). No published theorem is assumed. The thresholds for n are not explicit. The variant that also counts the collinear triples is covered as far as the written proof treats it. One remark is not formalized: that two different radii also reach the limiting fraction in even dimension. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4ed542a521f918753b9f2ad57b59040ebc861337/results/erdos-purdy-isosceles-triangles/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosPurdyIsoscelesTriangles` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
