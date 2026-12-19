## Summary

Partial Lean formalization of [four-valued binary Niho decimations](results/niho-four-values/). One of the entry's three results, the necessary parity test, is formalized in full. The two infinite classification statements are not, apart from one closing lemma from each proof.

**Setting:** any finite field `E` of characteristic two with `Fintype.card E = 2^(2m)`, so `GaloisField 2 (2*m)` is one instance. The module defines the absolute trace, the Walsh sum `walsh m d a`, the unit circle `U`, the subfield $`\mathbb F_q`$, `lineCount` and `parityLhs`, as in README.md and SIEVE.md.

**Proved ([SIEVE.md](results/niho-four-values/SIEVE.md)):**
- `parity_test`: let $`d=1+s(q-1)`$. Suppose every nonzero $`a`$ has $`W_d(a)\in\{-q,0,q,2^jq\}`$, with $`j\ge2`$ and $`2j\mid m`$, and $`r\equiv1-2s\pmod{q+1}`$. Then for every $`k\lt q`$, the number of sign vectors $`\varepsilon`$ with $`q+1\mid\mathrm{parityLhs}`$ is divisible by four. That is, it is even modulo global sign reversal.
- `parity_test_mod_sign`: the fixed-sign version.
- `walsh_eq_lineCount`: the identity between Walsh values and line counts on the circle, which the test rests on.
- `lineCount_mem_Fq`, `frac_linear_eq_pow` and `overlap_powers`: closing lemmas of the two classification proofs.

**Not formalized:** the classification of the maximal fourth value ($`t=\sqrt q\Rightarrow r\equiv\pm\sqrt q`$); the exclusion of the second infinite family ($`r\equiv\pm2^l\Rightarrow t=\sqrt q`$); and the bounded C++ sieve through half-degree 24.

## Checks

- `lake build Conjectures.NihoFourValues` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated. The entry is not in the ranked README table, so no emoji changes.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
