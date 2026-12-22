## Summary

Completes the Lean formalization of the [reciprocal growth theorem for consecutive sums](https://github.com/1337isnot1337/solved-conjectures/tree/e49854890c7066a8b40b25ca0cf245666868e666/results/erdos-consecutive-reciprocal-growth), which disproves a suggestion in [Erdős's 1992 paper, pp. 42–43](https://hrj.episciences.org/125/pdf#page=9). The construction was already in Lean, but it assumed a divisor estimate that the written proof quotes from Ford. The new module proves that estimate, so the theorem has no hypothesis any more.

- `erdos_consecutive_reciprocal_growth`: there is a strictly increasing sequence of positive integers, no term of which is the sum of two or more consecutive terms, whose reciprocal sum below $`x`$ lies between two positive constant multiples of $`(\log\log x)^2`$ for all large real $`x`$. `erdos_consecutive_reciprocal_growth_unbounded` is the corollary that the quotient by $`\log\log x`$ tends to infinity.
- `exists_fordBound`: with $`\delta=1-(1+\log\log2)/\log2`$ there is a constant $`C`$ such that at most $`CZ/(\log y)^\delta`$ positive integers up to $`Z`$ have a divisor in $`(y,8y]`$, for all $`y\ge2`$ and $`Z\ge y^2`$. This is display (1) of the written proof.
- `sum_pow_omegaLE_le` and `sum_pow_omegaLE_le_of_le_one`: upper bounds for the sum of $`v^{\Omega_y(m)}`$ over $`m\le Z`$, for fixed $`1\le v\lt2`$ and fixed $`0\lt v\le1`$. Here $`\Omega_y(m)`$ is the number of prime factors of $`m`$ up to $`y`$, with multiplicity.

**Difference from the written proof:** Ford's theorem is not used. The Lean proof of (1) is elementary. It splits the integers at $`\Omega_y(m)=\log\log y/\log2`$. Those above are counted by the first bound. For those below it writes $`m=rs`$ with $`y\lt r\le8y`$ and applies the second bound to both factors. This does not give Ford's further factor of order $`(\log\log y)^{-3/2}`$, which the theorem does not need.

**Not formalized:** the remark that the sequence has logarithmic density zero, and the finite checks in `check_reciprocal_growth.py`, which are diagnostics. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e49854890c7066a8b40b25ca0cf245666868e666/results/erdos-consecutive-reciprocal-growth/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 9 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (184) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `check_reciprocal_growth.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. One header comment omitted the condition $`Z\ge y^2`$, which is now stated. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | The estimate appears only as the hypothesis `FordHypothesis`. No bound for sums of multiplicative weights. `tail_bound`, `sum_inv_sq_le'` and `markov_card` in `Erdos1188CoveringSystems` | these three are imported |
| Pinned Mathlib | no Mertens theorem, Turán–Kubilius inequality or bound on divisors in an interval. It has Chebyshev's bound for $`\psi`$, `ArithmeticFunction.vonMangoldt_sum` and Euler products over smooth numbers | used |
| [`plby/lean-proofs`, Erdos446](https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos446.lean) | a proof of Ford's order of magnitude for the density of integers with a divisor in $`(n,2n)`$, in more than 100 files for Lean 4.33.0. Its axioms were not checked | not ported, since the weaker estimate has a short direct proof; cited on the scope page as related work |
| [Formal Conjectures, problem 446](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/446.lean) | the statement with `sorry` and a link to that proof | |
| [PaperLib](https://github.com/google-deepmind/formal-papers) and [TauCeti](https://github.com/TauCetiProject/TauCeti) | Turán–Kubilius inequalities and lower bounds for mean values, which do not save a power of $`\log y`$. Several files were seen by name only | nothing copied |
| OpenAI's collection, Lean Pool, the formalized papers of 2004, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the theorem or of the estimate | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
