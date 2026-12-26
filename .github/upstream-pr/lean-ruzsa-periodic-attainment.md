## Summary

Proves in Lean part of the explicit table of [Ruzsa's finite attainment problem](https://github.com/1337isnot1337/solved-conjectures/tree/15f25b205a469e086a1f20325e8ab7501d52c4cb/results/ruzsa-periodic-attainment) for $`x+y=kz`$. The entry had no Lean work before. The status is **partial**.

Residues modulo $`m`$ are `Finset.range m`. A set is free when $`x+y\equiv kz \pmod m`$ has no solution in it, with repetitions allowed. `rk k m` is the largest free set, and `ratioSet k` the densities `rk k m / m` over $`m\ge2`$.

- `density_le_half` and `rk_le_half`: every free set has density at most $`1/2`$, for all $`k`$ and $`m`$, because it and $`kz-A`$ are disjoint.
- `R_odd`: for odd $`k`$ the maximum density is $`1/2`$ and it is attained at modulus 2.
- `R_two`: for $`k=2`$ the maximum density is $`0`$.
- `rk_four_five` and `two_fifths_mem_ratioSet_four`: $`r_4(5)=2`$, so the density $`2/5`$ occurs for $`k=4`$.

**What is not covered:** the upper bound $`R_4\le2/5`$ (the written proof uses Kneser-type reasoning, not in Mathlib), the exact formulas for even $`k`$ with a prime divisor $`p\equiv3\pmod 4`$, the twice-an-odd-number and multiples-of-four rows, and the general Fourier criterion. None is assumed. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/15f25b205a469e086a1f20325e8ab7501d52c4cb/results/ruzsa-periodic-attainment/FORMALIZATION.md).

## Checks

- `lake build Conjectures.RuzsaPeriodicAttainment` succeeds under the default lakefile (`-M4500`), with narrow imports.
- The five audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RuzsaPeriodicAttainment` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. The entry is not in the README results table, so the README is unchanged. `CONTENTS.md`, `docs/lean-status.md`, `docs/lean-status-written.md`, the landing page, the verification guide and `HISTORY.md` are updated. The Markdown checks, the site build and site check and the math check on the changed pages pass locally.
- I read the Lean statements against the written table. This has had no independent human review.

## Search for existing Lean

Before starting and again before submitting I checked upstream `main`, the open pull requests, `integrations/mission-proofs` and `integrations/prove2me`. Other Ruzsa targets there are different problems. No Lean file or open pull request covers this entry.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
