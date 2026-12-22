## Summary

Complete Lean formalization of the [answer to Kovalev’s linear Lipschitz clustering questions](results/kovalev-lipschitz-clustering/), with no assumed theorem.

- `linear_retraction`: for every real normed space $`E`$ and all $`1\le k\lt n`$, there is a map from the nonempty subsets of $`E`$ with at most $`n`$ points to those with at most $`k`$ points. It fixes every set with at most $`k`$ points, sends each set into its convex hull, and is Lipschitz with constant $`2+32(n-1)`$ for the Hausdorff distance.
- `linear_retraction_sharper`: the same with the constant $`1+28(n-1)`$.
- `linear_retraction_complex`: the theorem for complex normed spaces.

`linear_retraction` closes the repository's own Prove2Me goal for this result (`integrations/prove2me/missions/kovalev-lipschitz-clustering/goal.lean`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Differences from the written proof:**

- The tree is a fold over the list of labelled pairs sorted by distance. Averages over cut heights are finite sums, so there is no integral.
- Two merges of equal height commute, so ties need no contraction argument.
- The estimate compares two configurations by exact finite differences instead of derivatives.
- The estimate is applied once, to a relation with at most $`2n-1`$ pairs. This gives the better constant.

**Not formalized:** the last sentence of the Theorem (a lower bound of order $`n`$, which the proof cites), the extension to metric spaces with a Lipschitz barycenter, and the separate construction in `CONSECUTIVE.md`, whose existence statement follows from this theorem. See [FORMALIZATION.md](results/kovalev-lipschitz-clustering/FORMALIZATION.md).

**A later paper:** version 2 of Kovalev's paper, [arXiv:2610.31555v2](https://arxiv.org/abs/2610.31555v2) of 28 November 2026, states the constant $`6n-8`$ for all $`1\le k\lt n`$. It appeared four days after this repository's proof. The audit and the written proof cite only version 1. The scope page mentions version 2, and the Lean module does not prove its sharper constant.

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 40 seconds. The imports are narrow, not `import Mathlib`.
- All 3 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (129) and changes from ⬜ to ✅. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `6d16e30092`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with two follow-up rounds. The findings were descriptions in the comments and the scope page and outdated status lines, all corrected here. This is not independent human review.

## Search for existing Lean

The project and web searches were made before writing. The search of the large libraries was made afterwards, through their public web pages.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package: Kruskal, single linkage, finite subset spaces, Lipschitz retractions | no match for the target or the merge tree | nothing reused |
| Pinned Mathlib: Hausdorff distance, `convexHull`, `List.insertionSort`, `LocallyFinite` | available | used |
| Pinned Mathlib: spanning trees by weight, dendrograms, finite-subset retractions | no match | written here |
| Web search: a Lean proof of the target or of single-linkage stability | mathematical papers only | |
| `integrations/prove2me` and `integrations/mission-proofs` | the goal, with no solution | proved here |
| [PaperLib `FiniteSubset.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Topology/MetricSpace/FiniteSubset.lean) | the same objects: retractions between spaces of finite subsets and their best Lipschitz constant. No bound for a general normed space in the first four fifths of the file, which is what could be read | not a proof of the target; nothing reused |
| [PaperLib `SingleLinkage.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Statistics/Clustering/SingleLinkage.lean) | single-linkage clusters and their ultrametric, with no merge tree and no stability under perturbation | nothing reused |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) folder listings, GitHub repository names | no finite-subset retraction; two unfinished Lean projects on Kruskal's algorithm | nothing reused |
| [OpenAI's collection](https://github.com/openai/math), [Lean Pool](https://github.com/LeanPool/lean-pool), Open Math Agents, Principia Math, Formalpedia: catalogues and README files | no matching title | weak evidence, since the files themselves were not searched |
| [Solved by Cinna on Prove2Me](https://prove2.me/collections/solved-by-cinna), 22 December 2026 | this mission is open, with no submission | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
