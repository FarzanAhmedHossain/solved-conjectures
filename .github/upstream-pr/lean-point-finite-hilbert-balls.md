## Summary

Formalizes the written proof on [point-finite ball coverings of Hilbert spaces](https://github.com/1337isnot1337/solved-conjectures/tree/0a375a19cf9dc183291724e225bd64efc35ee0cb/results/point-finite-hilbert-balls). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- No infinite-dimensional real or complex Hilbert space, of any density, can be covered by closed balls of positive radius so that each point lies in only finitely many of them. The same holds for indexed families in which balls may repeat.
- The case of ℓ₂(Γ) for every infinite Γ. With Γ = ℝ this is the negative answer to Problem 6.3 of De Bernardi, Russo and Somaglia.
- Lemmas 2 to 7 of the note, and Remark 3 on balls of radius zero.
- In addition to the note: every finite-dimensional space has such a covering, so a Hilbert space has one if and only if its dimension is finite.

**Not covered**

- The spaces ℓₚ(Γ) with p ≠ 2, which the note leaves open, and the earlier theorems cited as background. The proof does not use them.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0a375a19cf9dc183291724e225bd64efc35ee0cb/results/point-finite-hilbert-balls/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PointFiniteHilbertBalls` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
