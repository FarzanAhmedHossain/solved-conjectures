## Summary

Partial Lean formalization of [Mihaila–Thornburgh’s APN inverse-distance question](results/apn-inverse-distance/), which answers the inverse branch of their Open Problem 8.5. The entry is listed in CONTENTS, not the ranked README table, so no emoji changes; its landing page and CONTENTS bullet now record partial Lean status. Every explicit statement of the written proof is formalized. Mathlib has no Weil bound, so two of its special cases enter as explicit hypotheses.

**Setting:** any field `F` of characteristic two with $`Q=2^n`$ elements, $`n\ge3`$ odd. The inverse is Lean’s `x⁻¹` (so $`I(0)=0`$), distance is Mathlib’s `hammingDist`, and `ell F n` is $`\ell=\lceil(Q-5-M)/6\rceil`$ with $`M`$ the Kloosterman maximum.

**Hypotheses:**
- `WeilBound F n`: for a rational function with distinct simple poles and nonzero residues, $`\lvert\sum_{z\notin P}\chi(f(z))\rvert\le2(\lvert P\rvert-1)\sqrt Q+1`$.
- `KloostermanBound F n`: Kloosterman sums are at most $`2\sqrt Q+1`$ in absolute value, which is weaker than the classical $`2\sqrt Q`$.

**Proved ([PROOF.md](results/apn-inverse-distance/PROOF.md)):**
- `apn_inverse_distance`: for an APN map $`G\ne I`$ and $`d=d(I,G)`$, we have $`d\ge\ell+1`$, $`d\ge\ell+2`$, $`2\ell\le d+\sqrt{2Q+(6\sqrt Q+20)d}`$ and $`d\ge Q/3-9Q^{3/4}`$. The last bound only becomes nontrivial for $`n\ge21`$.
- `dist_ne_ell_add_one`: Theorem 1.3 is never attained.
- `ell_add_two_le_dist_of_small`: the cases $`n=3,5,7,9`$, proved without the hypotheses by certificates checked with `decide +kernel` (ordinary kernel evaluation, not `native_decide`).

**Not formalized:** Weil’s bound and the Kloosterman bound themselves; the other branches of Open Problem 8.5.

## Checks

- `lake build Conjectures.APNInverseDistance` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with twelve new modules (the root and eleven supporting files).
- The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`, after #2636). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
