## Summary

Formalizes the written proof of [Hall and Tenenbaum's conjecture on the mean minimum of the divisor function](https://github.com/1337isnot1337/solved-conjectures/tree/d5b109fc593d9ba3f5c594aedd415481e85936c3/results/hall-tenenbaum-minimum). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- **The conjecture.** For every fixed k, the sum over n ≤ x of the smallest of τ(n), …, τ(n+k−1) lies between constant multiples of x (log x)^(k(2^(1/k)−1)) (log log x)^(−(k−1)/2).
- **General theorem.** The corresponding order for distinct integer shifts, unequal multiplicative functions and intervals of length at least x^δ, including positive powers of τ.
- **Comparison theorem.** The average of a slowly growing monotone function of the shifted values is comparable, uniformly in the function, to its expectation at independent Poisson variables.
- The sieve estimate, the evaluation of the Poisson expectation and the classical inputs (Mertens estimates, the Brun sieve, Stirling bounds).

The page lists where the Lean argument differs from the text, for example a single application of the upper comparison instead of a dyadic summation.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/d5b109fc593d9ba3f5c594aedd415481e85936c3/results/hall-tenenbaum-minimum/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HallTenenbaumMinimum` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
