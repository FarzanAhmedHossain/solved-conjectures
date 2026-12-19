## Summary

Partial Lean formalization of [Cames van Batenburg–Kang’s bounded-codegree graph packing problem](results/packing-bounded-codegree/), README rank 10. Its README emoji changes from ⬜ to 🟡. The second theorem of the entry, the pair-codegree bound, is formalized in full with an explicit constant. The first theorem, the logarithmic bound under triple codegrees, is not.

**Definitions:**
- `Packs F H` says that there is a bijection `V ≃ W` mapping no edge of `F` onto an edge of `H`.
- `PairCodegreeLE F t` says that any two distinct vertices of `F` have at most `t` common neighbours.

**Proved, with no hypotheses ([PROOF.md](results/packing-bounded-codegree/PROOF.md)):**
- `PackingBoundedCodegree.theorem2`: for each $`t\ge1`$ there is $`C`$ (namely $`30000\,t`$) such that the following holds. Let `F`, `H` be simple graphs on $`n`$ vertices with maximum degrees at most $`D\ge1`$ and $`d\ge1`$, where `F` satisfies `PairCodegreeLE F t`. Then they pack whenever $`n\ge D+Cd^2`$. The graphs may be on arbitrary finite types.
- `packs_of_pairCodegree_explicit`: the same bound with the constant written out, without the unused hypothesis $`D\ge1`$.
- `packs_of_two_mul_lt`: graphs pack when $`n\gt2Dd+2`$. This is the switching criterion the written proof uses for bounded first degree.

**Differences from the written proof** (listed in [FORMALIZATION.md](results/packing-bounded-codegree/FORMALIZATION.md)):
- the small centres are placed greedily with exact counting instead of at random;
- the Case 2 construction is always used, which removes the $`D\le n/2`$ split;
- the completion step switches inside the pinned class instead of using Hall’s theorem.

**Not formalized:**
- Theorem 1, $`n\ge D+1+C_tDd/\log(D+2)`$ under triple codegrees, apart from its bounded-$`D`$ switching step;
- the sharpness examples.

## Checks

- `lake build Conjectures.PackingBoundedCodegree` succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
