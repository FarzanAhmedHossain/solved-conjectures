## Summary

Proves in Lean the [square-Pisot theorem](https://github.com/1337isnot1337/solved-conjectures/blob/9b4119c0941a5f71f518392ecf698ec85f886ec1/results/komornik-upper-gaps/square-pisot.md) from the [Komornik upper-gap entry](https://github.com/1337isnot1337/solved-conjectures/tree/9b4119c0941a5f71f518392ecf698ec85f886ec1/results/komornik-upper-gaps). The entry had no Lean work in the shared package. The status is **partial**, and the conjecture stays open.

For a Pisot number $`\beta\in(1,m+1]`$, its digit spectrum $`X_m(\beta)`$ and $`\lambda>0`$:

- `gaps_tendsto_zero` and `consecutive_gaps_tendsto_zero`: if $`\lambda\notin\mathbb Q(\beta)`$, the gaps of $`X_m(\beta)+\lambda X_m(\beta)`$ tend to zero.
- `uniformlySeparated_of_mem`: if $`\lambda\in\mathbb Q(\beta)`$, distinct points are uniformly separated.
- `gaps_tendsto_zero_of_sq_pisot`: if $`q^2`$ is Pisot with $`q^2\le m+1`$ and $`q`$ is not, the gaps of $`X_m(q)`$ tend to zero.

**Assumption:** `gaps_tendsto_zero_iff_of_feng`, the characterization of vanishing gaps for $`q\le\sqrt{m+1}`$, takes Feng's Theorem 1.4 as the explicit hypothesis `FengInput`, not as an axiom.

**What is not covered:** the other results in the folder (sparse remainders, universal expansions, expanding bases). Some proof steps take a different route from the written page; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9b4119c0941a5f71f518392ecf698ec85f886ec1/results/komornik-upper-gaps/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.KomornikSquarePisot` succeeds under the default lakefile (`-M4500`), about 2,000 lines, with narrow imports.
- The seven audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.KomornikSquarePisot` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, and `CONTENTS.md`, the landing page, the proof and audit pages' verification sentences, the verification guide and `HISTORY.md` are updated. The entry is not in the README results table. The README, Markdown, site and script tests pass on the current base; the Lean gate reproduction and the math check on the changed pages passed before the last update of the branch from `main`.
- An agent reviewed the statements adversarially against the written page and Feng's theorem, without building. It found them faithful and non-vacuous, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, `lean/`, `integrations/` and public Lean projects. No Lean proof of this theorem turned up.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
