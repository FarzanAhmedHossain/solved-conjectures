## Summary

Formalizes part of the written result on [nonnegative numerators](https://github.com/1337isnot1337/solved-conjectures/tree/8958e21c37d2465860b421036991aaee374c1d29/results/bbk-nonnegative-numerators), Conjecture 5.4 of Banerjee, Bringmann and Keith: every G_{k,n} = (q^(2k−1); q²)_n/(q; q²)_(n+1) is a sum of terms z_j(q)/(1 − q^(2j+1)) with polynomials z_j that have nonnegative integer coefficients.

**Proved without hypotheses**

- The conjecture for n ≤ 15 or k ≤ 17, and for pairs in which one parameter is large compared with the other (k ≥ n + 1 with 2n² + n ≤ 2k + 1, or 2 ≤ k ≤ n with 2(k−2)² + (k−2) ≤ 2n + 5).
- Lemmas 1 and 2, Proposition 3 and the reduction of Theorem 3 to Theorem 4.

**Not proved**

The status is **partial** (🟡). The general statement is derived from two explicit hypotheses:

- `FiniteCheck`, the computation of Section 4 for 16 ≤ a ≤ 80. The written proof does it with programs. We estimate that a kernel check would be too large, and we did not carry it out.
- `FirstProofEstimates`, the estimates for a ≥ 81 that Section 5 takes from the written proof of Conjecture 5.2. That proof has no Lean formalization yet.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/8958e21c37d2465860b421036991aaee374c1d29/results/bbk-nonnegative-numerators/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BbkNonnegativeNumerators` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
