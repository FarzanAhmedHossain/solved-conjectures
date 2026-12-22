## Summary

Complete Lean formalization of the [two-summand theorem on the Erdős similarity problem](results/erdos-120-similarity/) (Erdős 120), with no assumed theorem. This is a partial result. The similarity problem remains open.

- `exists_compact_avoiding_sumsets`: let $`X`$ contain finite blocks $`P`$ of unbounded size with $`\log R(P)=o(\lvert P\rvert^2/\log\lvert P\rvert)`$, where $`R(P)`$ is the diameter divided by the smallest gap, and let $`Y`$ be any infinite set of reals. For every $`\eta\gt0`$ there is one compact $`E\subseteq[0,1]`$ of measure greater than $`1-\eta`$ that contains no $`x+t(X+Y)`$ and no $`x+t(X-Y)`$, for all real $`t\ne0`$ and $`x`$.
- `hasSpreadBlocks_factorial` and `hasSpreadBlocks_two_rpow`: the hypothesis on $`X`$ for $`\{1/n!:n\ge1\}`$, and for $`\{2^{-n^\alpha}:n\ge1\}`$ with $`1\le\alpha\lt2`$.
- `exists_compact_avoiding_factorial_sumsets` and `exists_compact_avoiding_two_rpow_sumsets`: the conclusions for these two examples and every infinite $`Y`$.
- `hasSpreadBlocks_iff`: an equivalent form of the hypothesis without sequences.

**Differences from the written proof:**

- Probability over independent uniform digits is a count of functions.
- The deleted set only has to meet copies inside $`[0,1]`$, so finitely many intervals suffice and no average over translates is needed.
- The numerical constants differ.

**Not formalized:** the comparison with earlier criteria on the overview and audit pages. See [FORMALIZATION.md](results/erdos-120-similarity/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 80 seconds. The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The entry is outside the ranked README table, so no rank changes. The status is Complete for the stated theorem, whose name already says that it is partial. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `6d16e30092`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with one follow-up round. The findings were descriptions in the comments and the scope page and outdated status lines, all corrected here. This is not independent human review.

## Search for existing Lean

The project and web searches were made before writing. The search of the large libraries was made afterwards, through their public web pages.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package: similarity problem, affine copies, circle rotations | no version of the target; the matches are for other topics | nothing reused |
| Pinned Mathlib: `Set.infsep`, `Metric.diam`, accumulation points, measure of finite and countable unions, little-o of logarithms | available | used |
| Pinned Mathlib: the similarity problem, random frequencies | no match | written here |
| Web search: a Lean proof of the two-summand theorem | mathematical papers only | |
| [Formalized arXiv:1512.05607](https://github.com/google-deepmind/formal-papers-2015/tree/main/arxiv/1512.05607) (Chlebík), Theorem 15 | avoidance of one bounded set with $`\log R(P)=o(\lvert P\rvert)`$ | every copy of $`X\pm Y`$ contains a copy of $`X`$, so it covers that smaller range. This module allows $`o(\lvert P\rvert^2/\log\lvert P\rvert)`$ |
| [Lean check of the geometric case](https://github.com/intellectual-machines/lean-proof-checks/tree/main/erdos-similarity-geometric), which reports a full proof with standard axioms | avoidance of one geometric sequence | it covers sets $`X`$ that contain a geometric sequence, such as the example $`\{2^{-n^\alpha}\}`$ at $`\alpha=1`$. It does not cover $`\alpha\gt1`$ or the reciprocal factorials |
| [Formal Conjectures, Erdős 120](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/120.lean) | the open problem as a statement, with no version for sums | |
| [OpenAI's collection](https://github.com/openai/math), [Lean Pool](https://github.com/LeanPool/lean-pool), Open Math Agents, Principia Math, Formalpedia: catalogues and README files | no matching title | weak evidence, since the files themselves were not searched |
| [Solved by Cinna on Prove2Me](https://prove2.me/collections/solved-by-cinna), 22 December 2026 | no mission on this result | |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
