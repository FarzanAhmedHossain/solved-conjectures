## Summary

Partial formalization (🟡) of the [results on interior prime windows for Gilbreath's conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/b39244ff0fb5073135b58d939975e236a21445a6/results/gilbreath-prime-window-sieve). **The two analytic theorems are derived in Lean from two published theorems that are explicit hypotheses:**

- `SelbergPrimeTupleUpperBound`: the Selberg upper bound for prime K-tuples with the singular series, in the form that follows from Green and Tao, Proposition 3.1(i) and Lemma 4.1.
- `BFTConsecutivePrimesInTuples`: Theorem 1 of Banks, Freiberg and Turnage-Butterbaugh (arXiv:1311.7003).

**Proved from the first hypothesis**

- `sieve_bound`: the bound for the number of windows that satisfy conditions at distinct right endpoints.
- `block_fraction_bound` and `two_valued_fraction_bound`: at a fixed depth the fraction of starts with a small or two-valued block is at most a negative power of log X, up to triple logarithms.
- `typical_entry_large`: at a fixed depth almost all entries exceed any given bound.

**Proved from the second hypothesis**

- `lacunary_windows`: there are arbitrarily late windows in which all entries are large, all entries of positive depth are divisible by a given q, and every absolute difference has a fixed sign.

**Proved without hypotheses**

- `readme_witness`: the 969 consecutive primes from 1693182318736717 to 1693182318771707 give the value 4 at depth 968. The kernel checks the primality certificates and the differences.
- The singular-series estimate, the count of gap templates and the bound for long spans.

**Not covered**

- Proofs of the two published theorems.
- The reported verification of Gilbreath's conjecture for primes below 10¹⁶.
- Gilbreath's conjecture itself, which concerns the left diagonal and stays open.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b39244ff0fb5073135b58d939975e236a21445a6/results/gilbreath-prime-window-sieve/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GilbreathPrimeWindowSieve` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
