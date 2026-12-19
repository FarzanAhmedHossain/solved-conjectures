## Summary

Partial Lean formalization of [Duke–Erdős–Rödl’s ten-cycle threshold](results/duke-erdos-rodl-ten-cycles/), README rank 10. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses ([positive.md](results/duke-erdos-rodl-ten-cycles/positive.md), Sections 1–3):**
- `DukeErdosRodlTenCycles.positive_theorem`: if $`n\ge10^9`$ and $`d=e(G)/n\ge0.99\sqrt n`$, then $`G`$ has a bipartite subgraph with at least $`d^2/50`$ edges, every two of whose edges lie on a common simple cycle of length at most ten, and every two incident edges on one of length at most six.
- `positive_threshold_ceil` and `positive_threshold_floor`: the quadratic guarantee for $`m=\lceil n^{2-\beta}\rceil`$ and $`\lfloor n^{2-\beta}\rfloor`$ edges, $`0\lt\beta\le1/2`$.

**Partly formalized:** for the negative direction, `negative_core_tenCycle` proves the deterministic counting of Sections 3–4 of [negative.md](results/duke-erdos-rodl-ten-cycles/negative.md), with the sampling properties as explicit hypotheses. The sampled line construction (Sections 1, 2 and 5), and with it the power loss for $`\beta\gt1/2`$, is not formalized. The sharpness remark of positive.md Section 4 is only partly covered.

## Checks

- `lake build Conjectures.DukeErdosRodlTenCycles` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
