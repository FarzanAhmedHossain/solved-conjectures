## Summary

Proves in Lean the written result on [a rate of equidistribution for self-similar measures](https://github.com/1337isnot1337/solved-conjectures/tree/cff80f5b020737acaf8d025f9bee8f474312f1f7/results/effective-self-similar-normality). It answers Problem 4.1 of Algom.

- **Rate.** Let μ be a self-similar probability on the line without atoms, let b ≥ 2 be an integer, and suppose that log|r_j|/log b is irrational for some contraction ratio r_j. For μ-almost every x the discrepancy of (b^n x) modulo one is O((log log N)^(−σ/8)). Here σ is any exponent for which intervals of length r have mass at most C r^σ, and such an exponent always exists.
- **Joint version.** The same holds for finitely many distinct bases together, each with its own smooth change of coordinates.
- **Power saving.** The discrepancy is O(N^(−δ)) under the written condition on approximations to the logarithms. The example with the maps 2x/3 and 1 − x/2 is included.
- **Test functions.** The error for a continuous function is bounded through its modulus of continuity, and for a function of bounded variation through its variation. No rate holds for all continuous functions at once.

The status is **complete** (✅). No published theorem is assumed. The written proof cites the Erdős–Turán–Koksma inequality. The Lean proof uses a weaker form that it proves, and the final exponents are unchanged. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cff80f5b020737acaf8d025f9bee8f474312f1f7/results/effective-self-similar-normality/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.EffectiveSelfSimilarNormality` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
