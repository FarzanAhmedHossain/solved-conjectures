## Summary

Partial Lean formalization of [Mihaila–Thornburgh’s APN power exclude-multiplicity problem](results/dobbertin-exclude-multiplicities/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**Proved over `GaloisField 2 n`, $`n\ge3`$, with no hypotheses ([ALL-POWERS.md](results/dobbertin-exclude-multiplicities/ALL-POWERS.md)):**
- `DobbertinExcludeMultiplicities.apn_power_exclude_multiplicity`: for every APN power $`x^d`$ the graph is a maximal binary Sidon set, every off-graph point has exclude multiplicity at least one, and at least $`2^n/88-1/3`$ when its first coordinate is nonzero.
- `apn_power_vertical`: the same bound at $`(0,b)`$, $`b\ne0`$, when $`n`$ is odd or $`b`$ is not a cube.
- `apn_power_distance`: any other APN map differs from $`x^d`$ in at least $`\max\{2,\lceil 2^n/88+2/3\rceil\}`$ positions.

The Gold-type bound on the Walsh sum and the small cases $`n=3,4`$ are proved in the module, so no character-sum estimate enters as a hypothesis.

**Not formalized:** the Dobbertin asymptotic $`Q/6+O(Q^{9/10})`$ (Lang–Weil), the effective Dobbertin bounds of FINITE.md and the exact vertical count of MOMENT.md and TRANSFER.md.

## Checks

- `lake build Conjectures.DobbertinExcludeMultiplicities` succeeds, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`, with every submodule before its importers; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI, because the GitHub Markdown API is unreachable here.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
