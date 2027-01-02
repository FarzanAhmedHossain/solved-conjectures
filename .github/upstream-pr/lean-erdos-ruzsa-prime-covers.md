## Summary

Partial formalization (🟡) of the [results on Erdős–Ruzsa prime covers](https://github.com/1337isnot1337/solved-conjectures/tree/faf41fd43833820a403a5179d83388ab596c721f/results/erdos-ruzsa-prime-covers). **The theorems are derived in Lean from two published theorems that are explicit hypotheses:**

- `MertensProductTheorem`: Mertens' product theorem with relative error O(1/log x).
- `IwaniecLinearSieveCubeRoot`: Theorem 1 of Iwaniec, "On the error term in the linear sieve" (Acta Arithmetica 19, 1971), for one class and sieving limit y^(1/3).

**Proved from these hypotheses**, for one arbitrary residue class at each selected prime

- `main_theorem`: the lower sieve at √N, which measures the contribution of each prime below √N that is not selected.
- `bounded_cost` and `bounded_cost_eventually`: if the selected primes have reciprocal sum at most K, then classes at the primes up to N^(1/2 + c e^(−K)) leave at least c₁ e^(−2K) N integers of every interval of length N uncovered, for large N.
- `estimate_two`, `Momit_ge` and `cover_cost`: estimates (2), (3) and (5) of `sparse-gaps.md`. The last one bounds the reciprocal sum of a cover from below.

**Differences from the written proof**

- The derivative formula (9) is replaced by halving one probability at a time.
- Only the lower bound in (8) is proved. The argument does not use the upper bound.

**Not covered**

- Proofs of the two published theorems.
- Estimate (1) of `sparse-gaps.md` for primes up to N. The range up to N^(3/5), which the other estimates use, is proved.
- The bounds for Jacobsthal's function.
- Erdős problem 1200 with all primes up to N, which stays open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/faf41fd43833820a403a5179d83388ab596c721f/results/erdos-ruzsa-prime-covers/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosRuzsaPrimeCovers` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
