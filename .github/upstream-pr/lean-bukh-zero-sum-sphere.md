## Summary

Proves in Lean the written bounds for [zero-sum triples on the sphere](https://github.com/1337isnot1337/solved-conjectures/tree/485c528968da299f17c813d955ebb5e3315f2309/results/bukh-zero-sum-sphere). They are partial progress on Bukh's Problem 9. The question itself, whether the density is always one half, stays open and is not claimed.

Let m_d be the largest area fraction of a measurable subset of the unit sphere in ℝᵈ that contains no x, y, z with x + y + z = 0.

- 1/2 ≤ m_d ≤ 1/2 + C (log d)⁴/d² for d ≥ 3, with an absolute constant C.
- m_3 < 5/8 on the ordinary sphere, and eight more bounds from m_5 < 23/40 to m_24 < 31/60. Each holds in all larger dimensions as well.
- The bounds are compared with earlier ones, as numbers, for d = 3 and 5 ≤ d ≤ 29.
- The numbered formulas of both written notes are proved.

The status is **complete** (✅) for the written results. No published theorem is assumed. Spherical harmonics are replaced by orthogonal complements of polynomials of bounded degree, and the page says which intermediate estimates differ. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/485c528968da299f17c813d955ebb5e3315f2309/results/bukh-zero-sum-sphere/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BukhZeroSumSphere` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
