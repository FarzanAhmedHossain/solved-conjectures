## Summary

Partial Lean formalization of [Dyer–Payne–Shalaby–Wicks’s Skolem pivot questions](results/rosa-skolem-pivots/), README rank 204. Its README emoji changes from ⬜ to 🟡.

**Proved without hypotheses:**
- `RosaSkolemPivots.windmill_not_pivot_labelable`: for every $`m\ge5`$, the windmill of order $`4m`$ has no labelling by base forms and pivots of one ordinary or hooked Skolem sequence. This is the negative answer to Question 2, for all $`m`$.
- `hub_label_zero`, `heavy_meets` and `disjoint_heavy_card_le`: the deterministic core of the Question 1 argument, giving the bound $`1+3\lvert E\rvert`$.
- `path_criterion_necessary` and `private_corner_necessary`: both coverage tests are necessary.

**Conditional only on a published theorem:**
- `rosa_linear_hub`: Rosa’s conjecture holds at a hub when $`n\ge50m+49`$, where $`m\ge1`$ triangles miss the hub, and the hub gets label $`0`$.
- The hypothesis `SimpsonExistence` is the existence half of Simpson’s 1983 theorem on Langford sequences, for $`L\ge2d-1`$, as in Dyer et al. Theorem 2.2.
- The repository’s own construction is proved for every $`n`$, with no finite enumeration.

**Definitions:**
- A cactus is presented by attachment: triangle $`k`$ is $`\{\mathrm{par}(k),2k+1,2k+2\}`$ with $`\mathrm{par}(k)\le2k`$.
- `IsRosaLabelling` is graceful or near-graceful according to $`n \bmod 4`$.

**Not formalized:**
- The exponential decay in Question 1 and the counting formula in Question 3.
- The sufficiency of the coverage tests, the small-order supplement and the case $`m=0`$.

## Checks

- `lake build Conjectures.RosaSkolemPivots` succeeds. All three files compile with `-DwarningAsError=true`.
- The axioms are `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, audit.md, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially, and a hooked-case restriction on pivot validity it found was fixed. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
