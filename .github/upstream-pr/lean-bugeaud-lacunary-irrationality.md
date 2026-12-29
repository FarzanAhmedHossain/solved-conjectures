## Summary

Formalizes part of the written results on [the irrationality exponent of lacunary binary sums](https://github.com/1337isnot1337/solved-conjectures/tree/cf7f9a16cd34e049501b22b22e6d9d348dbe95be/results/bugeaud-lacunary-irrationality). The status is **partial** (🟡): nothing is assumed, but only the lower bound in the main formula is proved.

**Proved without assumptions** for ξ = Σ 2^(−n_j) with n_j strictly increasing and liminf n_(j+1)/n_j > 1

- Both right-hand sides of the main formula are at most the irrationality exponent of ξ: the supremum over fixed window sizes H ≥ 8, and every choice H(m) ≥ 8 with H(m)³/m → 0.
- The approximation estimate behind this, with the constant 8H² of the text.
- ξ is irrational, and its exponent is at least 2 and at least limsup n_(j+1)/n_j.
- The irrationality part of the theorem on recurrence positions, for nonzero eventually periodic rational coefficients in any integer base.
- Lemmas from the supplementary texts: the Hankel determinant bound, the gap bound for the reflection rule, a leading-term estimate and a height inequality.

**Not covered**

- The upper bound in the main formula, which uses the Subspace Theorem.
- The upper bound in the ratio test, the theorem on bounded shifts, the upper inequality of the uniform estimate, and algebraicity and computability for recurrence positions.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cf7f9a16cd34e049501b22b22e6d9d348dbe95be/results/bugeaud-lacunary-irrationality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BugeaudLacunaryIrrationality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
