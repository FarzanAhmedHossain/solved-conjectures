## Summary

Proves in Lean the theorem of [PROOF.md](https://github.com/1337isnot1337/solved-conjectures/blob/a8edb2ddae372a9d4efdce334fedf9d91df34869/results/erdos-aggregate-power-sums/PROOF.md) for [Erdős's aggregate question on maximal power sums](https://github.com/1337isnot1337/solved-conjectures/tree/a8edb2ddae372a9d4efdce334fedf9d91df34869/results/erdos-aggregate-power-sums). The status is **partial** because the companion sharp limsup theorem is not formalized.

For every sequence on the unit circle and every $`n\ge1`$:

- `aggregate_max_bound` and `aggregate_prefix_bound`: the sum over $`k\le n`$ of the largest $`k`$th power-sum modulus exceeds $`n\log n/(2\pi)`$, both for the first $`n`$ prefixes and for suprema over all prefix lengths.
- `aggregate_limsup_bound`: the same bound for the limit superiors.
- `finite_estimate` and `rotation_upper_bound`: the underlying finite inequality, and the matching order for the rotation example.

`aggregate_prefix_bound` has the same statement as the goal of the [maximal prefix power sums mission](https://github.com/1337isnot1337/solved-conjectures/blob/a8edb2ddae372a9d4efdce334fedf9d91df34869/integrations/prove2me/missions/erdos-maximal-prefix-power-sums). The mission files are not changed.

**What is not covered:** the weighted minimum and limsup asymptotic of [SHARP.md](https://github.com/1337isnot1337/solved-conjectures/blob/a8edb2ddae372a9d4efdce334fedf9d91df34869/results/erdos-aggregate-power-sums/SHARP.md), and the best constant for the original suprema. One step of the proof is done differently; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a8edb2ddae372a9d4efdce334fedf9d91df34869/results/erdos-aggregate-power-sums/FORMALIZATION.md). No gap turned up in the written argument.

## Checks

- `lake build Conjectures.ErdosAggregatePowerSums` succeeds under the default lakefile (`-M4500`), about 1,300 lines, with narrow imports.
- The five audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosAggregatePowerSums` with those theorems required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker becomes 🟡 and its Lean count line is updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statements adversarially against the written page, without building. It found them faithful and non-vacuous, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, the open pull requests, the research branch, `lean/`, `integrations/`, GitHub issues and public Lean projects. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
