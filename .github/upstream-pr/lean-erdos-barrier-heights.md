## Summary

Formalizes the written proofs on [Erdős's barrier heights](https://github.com/1337isnot1337/solved-conjectures/tree/853ff81d19bc4a161d83b0ec46a65efeccbb9b13/results/erdos-barrier-heights). The status is **complete** (✅) for the theorems of that page, which are a partial answer to Erdős's questions. No published theorem is assumed.

For a function f, the height H_f(n) is the maximum of f(n − h) − h over 1 ≤ h < n.

**Proved for the numbers of prime factors ω and Ω**

- `barrier_joint_limit`: the scaled heights, their locations and the crossing count of Pomerance and Sárközy converge jointly in distribution. `barrierLimitLaw_spec` identifies the limit: one Gumbel, one exponential and one Gaussian variable, all independent.
- `common_unique_maximizer`: with probability tending to one, both heights are attained at a single common integer.
- `barrier_normalization`: H_f(n) = log log n + (1 + o(1)) √(log log n · log log log n) in natural density.
- `printed_product_tendsto_zero` and `printed_quotient_tendsto_atTop`: neither grouping of the printed normalization has a positive finite limit.

**Proved for the divisor function and similar multiplicative functions**

- `divisor_height_order`: the height has order (log X)^κ (log log X)^(−β) in probability, with explicit exponents.
- `divisor_function_height_density`: the height of the divisor function tends to infinity in natural density.
- `kappa_two_approx` and `betaExp_two_approx`: the decimal values of κ and β for the divisor function.

**Differences from the written proofs**

- The comparison with Poisson variables is reused from the merged Pomerance–Sárközy modules as a statement about laws. Displays (3) and (4) of the prime-factor note, which use one probability space, are not stated separately.
- A local limit theorem replaces the Poisson point process.

**Not covered**

- The second derivation of the divisor lower bound from Goudout's theorem.
- The questions that the page lists as open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/853ff81d19bc4a161d83b0ec46a65efeccbb9b13/results/erdos-barrier-heights/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py` with headline theorems required, passed for both roots, `Conjectures.ErdosBarrierHeights` (divisors) and `Conjectures.ErdosBarrierHeights.PrimeFactors`: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
