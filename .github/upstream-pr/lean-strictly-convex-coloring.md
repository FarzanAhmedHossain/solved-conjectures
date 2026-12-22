## Summary

Complete Lean formalization of the [counterexample to Frankl–Gehér–Sagdeev–Tóth’s strictly convex coloring conjecture](results/frankl-geher-sagdeev-toth-strict-convexity/), with no assumed theorem. Adam Benazouz contributed the written proof.

- `strict_convex_counterexample`: there are a strictly convex norm on real five-space and a bounded injective sequence of points such that every coloring of the space by natural numbers has a distance-preserving copy of the sequence that misses a color. The norm and the sequence are chosen before the coloring, and the coloring is arbitrary.
- `strictConvexSpace_counterexample`: the same theorem with Mathlib's `StrictConvexSpace`, `Module.finrank` and `Isometry`.

The first theorem closes the repository's own Prove2Me goal for this result (`integrations/prove2me/missions/strictly-convex-polychromatic-coloring/goal.lean`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Differences from the written proof:**

- The parameters are explicit: $`t_i=100^{-(i+1)}`$ with arc widths $`t_i^3`$, in place of a compactness choice.
- The arcs use rational direction vectors, so exact identities replace the Hessian bounds for the pairs that are close together.
- The norm is $`10^{-6}`$ times the $`\ell^4`$ norm plus a supremum of linear functionals, in place of the gauge of a convex body.

**Not formalized:** the earlier notes on strictly convex planes (`FINITE-SPHERES.md`) and polynomial norms (`POLYNOMIAL-NORMS.md`), which are separate positive results. The two-color question remains open. See [FORMALIZATION.md](results/frankl-geher-sagdeev-toth-strict-convexity/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`). It takes about two to four minutes. The imports are narrow, not `import Mathlib`.
- All 4 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (204) and changes from ⬜ to ✅. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `0ca80ff12b`. The local repository validators pass. `check_github_math.py` is left to CI. The other open Lean PRs (#2737, #2751) append to the same lists, so whichever merges later will need a refresh.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with two follow-up rounds. The findings were descriptions in the scope page and outdated status lines, all corrected here. This is not independent human review.

## Search for existing Lean

The search was made before writing.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package: gauges, `StrictConvexSpace`, polychromatic colorings, convex bodies | no version of the target; the matches are for other topics | nothing reused |
| Pinned Mathlib: `StrictConvexSpace`, `PiLp`, `NormedSpace.Core`, gauges | general theory | used, except gauges, which the new construction of the norm avoids |
| Pinned Mathlib: a strictly convex norm with prescribed unit vectors | no match | written here |
| Web search: a Lean proof of the target | no match | |
| `integrations/prove2me` and `integrations/mission-proofs` | the goal, listed as unformalized, and no solution | proved here |
| [Solved by Cinna on Prove2Me](https://prove2.me/collections/solved-by-cinna?status=completed), all 130 completed missions, 22 December 2026 | this mission is not among them | |

I did not search the external libraries in `docs/lean-sources.md`. No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
