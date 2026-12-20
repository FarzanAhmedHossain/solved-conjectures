## Summary

Partial Lean formalization of [Hofstadter’s consecutive-sum sequence (Erdős 423)](results/erdos-423-hofstadter/).

**Proved ([omissions.md](results/erdos-423-hofstadter/omissions.md)):**
- `omission_lower_bound_of_shortIntervalPrimes`: if every sufficiently large element of $`A\subseteq\mathbb{N}`$ is a sum of at least two consecutive smaller elements of $`A`$, then $`A`$ omits at least $`\log X/(600\log\log X)`$ integers in $`[1,X]`$ for large $`X`$. It does not assume $`A`$ is infinite, so it is slightly stronger than the written statement.
- `hofstadter_sub_self_lower_bound_of_shortIntervalPrimes`: for Hofstadter’s sequence (A005243, defined concretely), $`a_n-n\ge\log n/(600\log\log n)`$ for large $`n`$.

The supporting modules under `Erdos423Hofstadter/` cover divisor-function bounds, progression counts, the divisor sum over a progression and the distant-hole count.

**Hypothesis:** `ShortIntervalPrimes 23`, a lower bound $`c\,x/(\log x)^{24}`$ for the number of primes in $`(x,x+x/(\log x)^{23}]`$. It follows from the prime number theorem with the de la Vallée Poussin error term, which is not in Mathlib.

**Not formalized:** the growth theorem (Koch’s lemmas and Bloom’s energy bound) and the open density question. See [FORMALIZATION.md](results/erdos-423-hofstadter/FORMALIZATION.md).

## Checks

- `lake build` of the modules succeeds under the default lakefile, and each file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with six new modules (the main module and five supporting modules under `Erdos423Hofstadter/`).
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, audit.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3794f408c`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
