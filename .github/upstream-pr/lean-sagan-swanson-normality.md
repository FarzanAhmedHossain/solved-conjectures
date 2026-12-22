## Summary

Complete Lean formalization of the [proof of the Sagan–Swanson conjecture](results/sagan-swanson-normality/) (Conjecture 7.8 of *q-Stirling numbers in type B*, [arXiv:2205.14078](https://arxiv.org/abs/2205.14078)), with no assumed theorem.

- `sagan_swanson_conjecture_7_8`: if $`n,k\to\infty`$ and $`k/n\to\alpha`$ with $`0\lt\alpha\lt1`$, then the coefficient distributions of $`S[n,k]`$, $`c[n,k]`$, $`S_B[n,k]`$ and $`c_B[n,k]`$, centered by their own means and divided by their own standard deviations, converge to the standard normal law. The four polynomials are defined by their recurrences.
- `common_theorem_elementary` and `common_theorem_complete`: the common theorem of the written proof, for elementary and complete homogeneous symmetric polynomials of the $`q`$-integers in an arithmetic progression.
- `stirling_eq_recurrence`: for $`k\le n`$ the four recurrences give the symmetric function expressions.
- `elementary_eq_esymm` and `homogeneous_eq_hsymm`: these symmetric functions are Mathlib's.
- `four_normal_limits`: the limits for the symmetric function expressions.

`four_normal_limits` closes the repository's own Prove2Me goal for this result (`integrations/prove2me/missions/sagan-swanson-q-stirling-normality/goal.lean`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Differences from the written proof:**

- The limit is taken for the moment generating functions. It gives the limits of all moments and of the distribution functions together, so the change from an auxiliary centering to the actual mean and variance needs no separate argument.
- The Fourier integral is compared, for each $`n`$, with the Gaussian integral that has the same quadratic coefficients. So bounds for these coefficients are enough, and no Riemann sums are needed.

**Not formalized:** the uniform lattice local limit in [LOCAL-LIMIT.md](results/sagan-swanson-normality/LOCAL-LIMIT.md), which is a supplement to the conjecture. See [FORMALIZATION.md](results/sagan-swanson-normality/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about a minute. The imports are narrow, not `import Mathlib`.
- All 7 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (261) and changes from ⬜ to ✅. The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md`. CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `a221c339a6`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `results/sagan-swanson-normality/verify_model.py` passes.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file, with one follow-up round. The review found docstrings that misdescribed or left out part of what their theorems state; they are corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | no $`q`$-Stirling polynomials and no form of the target. The `LineSize…` and `PomeranceSarkozy…` modules have Fourier integrals and factor bounds for other limit theorems | not used; the module has its own short proofs of the Fourier formulas and factor bounds |
| Pinned Mathlib | Lévy's theorem, the portmanteau theorem, Gaussian integrals, dominated convergence, `MvPolynomial.esymm` and `hsymm`. The central limit theorem covers independent, identically distributed sums only | used |
| [PaperLib `MgfConvergence.lean`](https://github.com/google-deepmind/formal-papers/tree/main/PaperLib/Probability/CentralLimitTheorem) | convergence of moment generating functions implies the normal limit with the actual mean and variance | not copied; that step is proved from Mathlib by comparing power series coefficients |
| PaperLib `BenderLocal.lean`, `LatticeLocal` | central and local limits for real-rooted polynomials, and a lattice local limit criterion | not applicable: $`c[4,1]=(1+q)(1+q+q^2)`$ is not real-rooted |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) probability folders, by file name | local limits for independent, identically distributed integer summands; no conditional limit seen | not used |
| [OpenAI's collection](https://github.com/openai/math) catalogue, web search and GitHub repository search | no Lean proof of the target | |
| `integrations/prove2me` and `integrations/mission-proofs` | the goal, with no solution | proved here |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
