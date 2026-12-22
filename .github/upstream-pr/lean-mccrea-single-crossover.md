## Summary

Complete Lean formalization of the [proof of McCrea’s conjecture](results/mccrea-single-crossover/) (Conjecture 9.2 of [arXiv:2609.12005v2](https://arxiv.org/abs/2609.12005v2)), with no assumed theorem.

The perimeter of a partition is its largest part plus its number of parts minus one. Among the partitions of perimeter $`n`$, $`\mathrm{FD}_{j,k}(n)`$ counts those with exactly $`j`$ distinct part sizes of multiplicity at least $`k`$, and $`\mathrm{FO}_{j,k}(n)`$ those with exactly $`j`$ distinct part sizes divisible by $`k`$.

- `mccrea_single_crossover`: for every $`k\ge3`$ there is exactly one real $`c`$ with $`2^{-k-1}\lt c\lt1/(4k)`$ such that, with $`j=\lfloor xn\rfloor`$ and $`n`$ large, $`\mathrm{FD}`$ exceeds $`\mathrm{FO}`$ at every fixed density $`x`$ in $`(2^{-k-1},c)`$ and $`\mathrm{FO}`$ exceeds $`\mathrm{FD}`$ at every fixed density in $`(c,1/(4k))`$.
- `unique_crossover`: the same statement for multiplicity vectors.
- `exists_rate_FD` and `exists_rate_FO`: each count has an exponential growth rate at every density in $`(0,1/(k+1))`$. Each rate is continuous, increases strictly up to its own density ($`2^{-k-1}`$ for $`\mathrm{FD}`$, $`1/(4k)`$ for $`\mathrm{FO}`$), where it equals $`\log2`$, and decreases strictly afterwards.

`unique_crossover` closes the repository's own Prove2Me goal for this result (`integrations/prove2me/missions/mccrea-single-crossover/goal.lean`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Differences from the written proof:**

- There is no local limit theorem. The generating functions are bounded above and below at three nearby points, and the counts are nondecreasing in $`n`$ for $`j\ge1`$. Together this gives the growth rates.
- The source's generating function identities are not assumed. The bounds are derived from the definition of a partition.

**Not formalized:** the coefficient asymptotics (6) with their constant, the power series identities (1) and (3), and the derivative formulas (12) and (13). The conjecture does not need them. See [FORMALIZATION.md](results/mccrea-single-crossover/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (313) and changes from ⬜ to ✅. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `fbc6bdd318`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `results/mccrea-single-crossover/verify.py` passes.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with two follow-up rounds. The reviews found a few comments that were inaccurate or ambiguous; they are corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | no form of the target. `SpanningCubeLaw` has finite product laws, and `NemethSeberryShuCoreCountBounds` counts vectors by total length with the weight 1/2 | not needed in the end |
| Pinned Mathlib | multiset counts, sums over product sets, geometric series, the intermediate value theorem; no partition perimeter | used |
| [PaperLib `PartitionPerimeter`](https://github.com/google-deepmind/formal-papers/tree/main/PaperLib/Combinatorics/Enumerative/PartitionPerimeter) | the perimeter of a partition, and the count $`2^{k-1}`$ of partitions of perimeter $`k`$. Neither statistic and no asymptotics | same definition of the perimeter; not used |
| PaperLib and [TauCeti](https://github.com/TauCetiProject/TauCeti) folders on large deviations and enumeration | Cramér's theorem and Chernoff bounds for probability measures, upper bounds for lattice points in boxes | not used |
| Formalized papers by arXiv number, Formal Conjectures | no folder for arXiv:2609.12005 in the part of the 2026 list that could be read | |
| [OpenAI's collection](https://github.com/openai/math) catalogue, web search and GitHub repository search | no Lean proof of the target | |
| `integrations/prove2me` and `integrations/mission-proofs` | the goal, with no solution | proved here |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
