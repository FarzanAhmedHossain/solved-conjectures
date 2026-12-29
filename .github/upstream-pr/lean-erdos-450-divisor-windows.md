## Summary

Formalizes the written result on [quantitative bounds for Erdős 450](https://github.com/1337isnot1337/solved-conjectures/tree/f2607f681f94c8a325f1e3c9b23a7f54602ea54c/results/erdos-450-divisor-windows). The status is **partial** (🟡), because two published estimates of Ford are assumed as explicit hypotheses.

Mark each integer with a divisor strictly between n and 2n. Let D_n(y) be the largest number of marks in a window (x, x + y), over all starts x ≥ 0, divided by y. Put H = min(n, y/n).

**Proved from the two hypotheses**

- **Density.** For large H, D_n(y) is within absolute factors of (log H)^(−δ)(log log H)^(−3/2), where δ = 1 − (1 + log log 2)/log 2. The lower bound already holds at x = 0. The upper bound also holds for half-open windows at every real start.
- **Threshold.** Let Y be the least length from which on D_n(y) ≤ ε. Then log(Y/n) has the order ε^(−1/δ)(log(1/ε))^(−3/(2δ)) for small ε and large n. The range of n is uniform in the form given in the review.

**Hypotheses**

- `FordDivisorLogSum`: the bound for a sum over squarefree integers in Ford's paper on integers with a divisor in (y, 2y].
- `FordCorollary2Lower`: the lower half of Corollary 2 in Ford, Annals of Mathematics 168 (2008), for the interval (y, 2y].

**Proved without hypotheses**

- The sieve bound for integers without small prime factors, the local bound, the decomposition at the stopping prime and the sum over primes.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f2607f681f94c8a325f1e3c9b23a7f54602ea54c/results/erdos-450-divisor-windows/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.Erdos450DivisorWindows` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
