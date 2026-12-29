## Summary

Formalizes components of the written result on [missing-digit measures in independent bases](https://github.com/1337isnot1337/solved-conjectures/tree/d503fe4bb66cae3220d2ff6a1340beea2bd38517/results/chow-yu-independent-bases). The status is **partial** (🟡), and **the three main results are not proved**: the count of visits to moving targets, the Fourier sum and the central limit theorem.

**Proved without hypotheses**

- The product bound (1) of FOURIER.md for every finite integer digit law whose support spans affinely.
- The step of DIGITS.md in which independence of the bases bounds the exponents in A p^u = F q^v, the formula for the exact power of q dividing p^v U, and the first count of words in Section 5.
- The decay of correlations and the second moment of orbit sums under Lebesgue measure for Lipschitz functions, estimate (3) of LIMIT.md.
- The dyadic summation step of FOURIER.md, from a dyadic bound.

**Proved from explicit hypotheses**

- The almost sure steps of TARGETS.md and LIMIT.md, from mean and variance bounds that are not derived for the digit measure.
- A lower bound for a linear form in three logarithms, from Matveev's theorem (`MatveevRational`).

**Not proved**

- The digit estimate (1) of DIGITS.md and everything that depends on it.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d503fe4bb66cae3220d2ff6a1340beea2bd38517/results/chow-yu-independent-bases/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ChowYuIndependentBases` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
