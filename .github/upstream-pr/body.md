## Summary

Partial Lean formalization of the [Erdős–Turán additive basis entry](results/erdos-turan-additive-basis/). The reflected-patterns theorem is fully proved.

**Proved ([reflected patterns](results/erdos-turan-additive-basis/REFLECTED-PATTERNS.md)), with no hypotheses:**
- `reflected_patterns_self_cap_four`: there is an infinite $`D\subseteq\mathbb N`$ with $`r_{D,D}(s)\le4`$ for every $`s`$. For every $`U`$ and $`k`$ with $`r_{D,U}\le k`$, and all $`x,d`$, $`\lvert U\cap[x,x+2^d)\rvert\le8(d+1)^3\sum_{i<k}\binom di`$. No basis of order two with bounded representation function contains $`D`$. No such basis contains a translate of $`D`$ with finitely many elements removed.
- `reflected_patterns_self_cap_six`: the variant with $`r_{D,D}\le6`$ and the exact bound $`\sum_{i<k}\binom di`$.

Here $`r_{D,U}(s)`$ counts pairs $`(a,b)\in D\times U`$ with $`a+b=s`$. The proof follows the written argument: the reflection lemma for increasing and decreasing gaps, the Pascal-sum bound by induction, block placement, a carry-free mixed-radix encoding and a greedy Sidon sequence. FORMALIZATION.md records the small differences from the written construction.

**Not formalized:** the multiple context-free grammar growth theorem and the branching-program counting theorem. See [FORMALIZATION.md](results/erdos-turan-additive-basis/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`0f68c6610`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every open PR head through #2689 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
