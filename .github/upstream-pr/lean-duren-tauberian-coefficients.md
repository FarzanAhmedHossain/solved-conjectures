## Summary

Proves in Lean the written results on [Duren's Tauberian estimate](https://github.com/1337isnot1337/solved-conjectures/tree/e9e831c07643c00acaff3b02d32f16513f5bf049/results/duren-tauberian-coefficients) for the coefficients of univalent functions. They answer Problem 6.31 of Hayman and Lingham.

Let f(z) = z + a₂z² + ⋯ be univalent in the unit disc, with (1−r)²f(r) = λ + O((1−r)^δ) as r → 1, λ ≠ 0 and δ > 0.

- Then aₙ/n = λ + O(n^(−σ)) with σ = min(δ, 1)/2. Duren had proved the error O(1/log n).
- For every δ > 0 there is such a function for which aₙ/n − λ is not O(n^(−σ)(log n)^(−3)). So the exponent σ is best possible.

The status is **complete** (✅). No published theorem is assumed. The written proof cites the growth theorem, Bazilevich's theorem and the first Lebedev–Milin inequality. The bounds that are needed from them are proved here, with the existing Grinshpan modules as a source for Milin's inequalities. Bazilevich's theorem is proved with the constant 1 in place of 1/2, which is enough.

The remarks in Section 6 of the written proof are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e9e831c07643c00acaff3b02d32f16513f5bf049/results/duren-tauberian-coefficients/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DurenTauberianCoefficients` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
