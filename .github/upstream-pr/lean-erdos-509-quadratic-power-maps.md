## Summary

Proves in Lean part of the [power-map results](https://github.com/1337isnot1337/solved-conjectures/tree/18c3e01b6926e9c73719d0ed2f8042da47322dab/results/erdos-509-disk-covering) on the Erdős–Herzog–Piranian disk-covering problem. The entry had no Lean work in the shared package. The status is **partial**.

This does **not** prove the general bound of 2 for all monic polynomials. That has been solved outside this repository by Leo Gao, as the landing page records, and it is not part of this module. The sharper degree-dependent bound below is not implied by the constant 2.

Here $`H(E)`$ is the infimum of the total radius of finite disk covers of $`E`$.

- `diskCost_preimage_pow_le`: $`H(\{z:z^m\in E\})^m\le m H(E)`$ for bounded $`E`$ and $`m\ge2`$.
- `hasDiskCover_quadratic_composition`: the lemniscate of a composition of monic quadratics of degree $`n`$ has a disk cover of total radius at most $`2^{1-1/n}`$.
- `exists_quadratic_composition_sharp` and `isGreatest_diskCost_quadratic_composition`: the bound is attained for every number of quadratics.

**What is not covered:** optimality of the factor $`m`$, the rotational-symmetry corollary, and the collinear, strip and two-component results. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/18c3e01b6926e9c73719d0ed2f8042da47322dab/results/erdos-509-disk-covering/FORMALIZATION.md).

## Checks

- `lake build Conjectures.Erdos509QuadraticPowerMaps` succeeds under the default lakefile (`-M4500`), about 800 lines, with narrow imports.
- The five audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos509QuadraticPowerMaps` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the verification guide and `HISTORY.md` are updated. The entry is not in the README results table. The README, Markdown and site checks and the script tests pass on the current base; the Lean gate reproduction and the math check on the changed pages passed before the last update of the branch from `main`.
- An agent reviewed the statements adversarially against the written page, without running Lean. It found them faithful, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/` and public Lean projects for this problem. The public ones I found state the bound 2 or a bound slightly below 2; none states the degree-dependent bound, though I did not audit their internal lemmas.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
