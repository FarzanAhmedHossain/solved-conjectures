## Summary

Proves in Lean the power-bound consequence of the [written proof](https://github.com/1337isnot1337/solved-conjectures/blob/c3532342998a1e7faf37139d6473f21493b34776/results/erdos-loxton-chain-sums/PROOF.md) for [Erdős–Loxton's primorial chain sums](https://github.com/1337isnot1337/solved-conjectures/tree/c3532342998a1e7faf37139d6473f21493b34776/results/erdos-loxton-chain-sums).

Let $`m`$ be the product of the first $`h`$ primes and $`R(m)`$ the number of distinct integers at most $`m`$ that are sums of divisor chains. `primorial_power_lower_bound` proves that for every fixed $`0\lt\delta\lt1`$ and all large $`h`$, $`R(m)\ge m^\delta`$. It has the same statement as the goal of the [primorial powers mission](https://github.com/1337isnot1337/solved-conjectures/blob/c3532342998a1e7faf37139d6473f21493b34776/integrations/prove2me/missions/erdos-loxton-primorial-powers). The mission files are not changed.

**What is not covered:** the estimate for $`\log(m/R(m))`$, the maximum-length count, the finite bounds and the root asymptotic, so the status is **partial** (🟡). The Lean proof uses a coarser counting step than the written one; see [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c3532342998a1e7faf37139d6473f21493b34776/results/erdos-loxton-chain-sums/FORMALIZATION.md). No gap turned up in Sections 1–3; the later sections were not checked.

## Checks

- `lake build Conjectures.ErdosLoxtonChainSums` succeeds under the default lakefile (`-M4500`), about 590 lines, with narrow imports.
- The theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosLoxtonChainSums` with the theorem required, passes: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the landing and review pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests and the math check on the changed pages pass locally.
- An agent reviewed the statement adversarially against the written page, without building. It found the theorem and definitions faithful, with wording fixes that are applied. This is not independent human review.

## Search for existing Lean

Before starting I checked upstream `main`, pull requests and issues, the research branch by file name, `lean/`, `integrations/` and public Lean code. The only Lean found was the mission goal files with proof placeholders.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
