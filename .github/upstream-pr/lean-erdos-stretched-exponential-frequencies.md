## Summary

Proves in Lean the written results on [stretched exponential frequencies](https://github.com/1337isnot1337/solved-conjectures/tree/cd9fecb58bbd4044d1b1776127bc1bed3cdbcce2/results/erdos-stretched-exponential-frequencies), a problem of Erdős.

Let c > 1 and α > 0. Let m(k) be integers that differ from c^(k^α) by at most C·k^A, let θ(k) be arbitrary real phases, and let B ⊆ [0, 1) be a Borel set of positive measure.

- For x uniform on B, the sums √(2/N)·Σ cos(2πm(k)x + θ(k)) over k ≤ N converge in distribution to the standard normal law. The same limit is stated through distribution functions.
- This includes the frequencies ⌊c^(k^α)⌋, for cosines and for the sum of cosines and sines.
- The behaviour under the other printed normalizations is included, with the limiting variance 1/2 for the divisor √N and mean-square convergence to zero for the divisor N/√2.
- For every D > 0 the number of pairs of indices up to N with m(k) = D ± m(l) is at most of order N^ε, for every ε > 0.

The status is **complete** (✅). No published theorem is assumed. The needed form of the determinant method of Bombieri and Pila is proved. The written proof cites Murai's central limit theorem. The Lean proof replaces it by a direct block argument for these frequencies, so Murai's theorem for general frequency sets is not formalized. Erdős's separate question on signed representations of every order is not treated, as in the written proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cd9fecb58bbd4044d1b1776127bc1bed3cdbcce2/results/erdos-stretched-exponential-frequencies/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosStretchedExponentialFrequencies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
