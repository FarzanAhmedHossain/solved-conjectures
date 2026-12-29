## Summary

Proves in Lean the written result on [the lower radial growth of Hadamard gap series](https://github.com/1337isnot1337/solved-conjectures/tree/1d8fa1df39a265a0bea3f1ed1a73636e6b09b35a/results/hadamard-gap-lower-growth). It answers a question of Gnuschke and Pommerenke, Problem 5.67 in the list of Hayman and Lingham.

- **Theorem.** Let f be analytic in the unit disc with Hadamard gaps, and let m₀(r) be the modulus of its largest term. If m₀(r) tends to infinity as r → 1, then the lower limit of |f(re^(iθ))|/m₀(r) is 0 for almost every θ. So the exceptional set of the question has measure 0.
- **Remarks.** The theorem also holds with a constant term. The largest term tends to infinity exactly when the coefficients are unbounded. The two forms of the growth condition of Gnuschke and Pommerenke are equivalent.
- **Exceptional radius.** For the series Σ k z^(2^k) the ratio tends to infinity on the radius θ = 0.
- Both lemmas of the written proof are included.

The status is **complete** (✅). No published theorem is assumed. A finite induction replaces the supermartingale of the written proof, and the maximum principle replaces the minimum principle for superharmonic functions. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/1d8fa1df39a265a0bea3f1ed1a73636e6b09b35a/results/hadamard-gap-lower-growth/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HadamardGapLowerGrowth` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
