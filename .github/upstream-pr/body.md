## Summary

Partial Lean formalization of [Erdős–Faudree–Ordman’s clique-partition ratio](results/erdos-faudree-ordman-clique-ratio/), README rank 10. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses (lower half of [PROOF.md](results/erdos-faudree-ordman-clique-ratio/PROOF.md)):** let $`R_n`$ be the maximum of $`\mathrm{cp}(G)/(n^2\,\mathrm{cc}(G))`$ over graphs on $`n`$ vertices with an edge.
- `ErdosFaudreeOrdmanCliqueRatio.R_seven_mul_ge`: $`R_{7t}\ge1/56+11/(392t)`$ for every $`t\ge1`$, via the four-periphery graph (a $`3t`$-clique joined to four disjoint $`t`$-cliques). Its cover number is four, and every clique partition has at least $`(7t^2+11t)/2`$ members.
- `strict_infinitely_many`: $`\mathrm{cp}/\mathrm{cc}\gt n^2/56`$ for infinitely many $`n`$, the strict form the original question asks for.
- `R_eventually_ge` and `lower_half`: $`R_n\ge1/56-\varepsilon`$ for all large $`n`$.

**Not formalized:** the computer-assisted upper bound $`\limsup R_n\le1/56`$ (profile rounding, the limiting dual, and the star, four-cycle, packing and slope certificates), so $`\lim R_n=1/56`$ is not kernel-checked.

## Checks

- `lake build Conjectures.ErdosFaudreeOrdmanCliqueRatio` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
