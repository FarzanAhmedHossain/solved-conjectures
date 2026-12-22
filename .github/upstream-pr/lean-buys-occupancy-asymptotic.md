## Summary

Completes the Lean formalization of [Conjecture 12 of Buys, van den Heuvel and Kang](results/buys-van-den-heuvel-kang-occupancy/) ([arXiv:2503.10002v2, p. 10](https://arxiv.org/pdf/2503.10002v2#page=10)). The pointwise strengthening, Conjecture 12 redux, was already in Lean. The new module deduces the asymptotic conjecture from it, with no assumed theorem.

Let $`G`$ be a finite triangle-free graph of average degree $`d`$, and let $`I`$ be a random independent set with weight $`t^{|I|}`$.

- `uniform_asymptotic`: for every $`\varepsilon\gt0`$ there is $`M`$ such that $`\mathbb E_t|I|/|V|\ge(1-\varepsilon)\log(td)/d`$ for all nonempty $`G`$ and all $`0\lt t\le1`$ with $`td\ge M`$.
- `conjecture12`: the case $`t=1`$, a uniformly random independent set. `conjecture12_logDeriv` has $`Z'(1)/Z(1)`$ on the left, as in the source.
- `occupancy_ge_of_threshold_le`: the uniform bound with the explicit value $`M=\max(e,(2/\varepsilon)^{2/\varepsilon})`$.
- `tendsto_lambert_quotient`: the value of the pointwise bound at $`d=2`$ is the limit of its general formula.

`Mission.pointwise` and `Mission.uniform_asymptotic` close both of the repository's own Prove2Me goals for this result (`goal.lean` and `uniform-asymptotic.lean` in `integrations/prove2me/missions/hard-core-average-degree-occupancy/`) as stated. This was checked in a scratch file. This PR does not change the mission files.

**Difference from the written proof:** `PROOF.md` integrates its variance bound to a free-energy inequality and compares it with the source's theorem on the partition function. The Lean proof starts from the pointwise bound instead and uses $`W(u)\ge\log u-\log\log u`$ for $`u\ge e`$.

**Not formalized:** the free-energy argument, which is a second proof of the same theorem, and the finite computations in the verifiers. See [FORMALIZATION.md](results/buys-van-den-heuvel-kang-occupancy/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in a few seconds. The imports are narrow, not `import Mathlib`.
- All 10 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (70) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. `check_github_math.py` is left to CI. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and `verify_pointwise.py` of the result pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. Its findings were two imprecise sentences on the scope page and an outdated remark on the review page; all are corrected here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `BuysOccupancyLambert` has the pointwise bound, monotonicity of $`W`$ and $`W(2)\le0.853`$. No module has the asymptotic form | imported |
| Pinned Mathlib | no Lambert function and no hard-core model | |
| [ShearerTriangleFreeInd](https://github.com/Pjotr5/ShearerTriangleFreeInd), the source author's Lean project | $`\log x-\log\log x\lt W(x)`$ for another definition of $`W`$. Its main theorems bound the independence number and the number of independent sets, not the mean size | not copied; the bound for $`W`$ follows in a few lines from the existing module |
| [OpenAI's collection](https://github.com/openai/math) catalogue | `OAI.CliqueFreeLog.logarithmic_independence_bound` bounds the largest independent set, with an unspecified constant | not used |
| [PaperLib](https://github.com/google-deepmind/formal-papers), [TauCeti](https://github.com/TauCetiProject/TauCeti) and [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) folders on graphs and special functions, as far as the lists could be read | nothing on the hard-core model, occupancy or the Lambert function | |
| Formalized papers by arXiv number, GitHub repository search and web searches | no Lean proof of the target | |
| `integrations/prove2me` and `integrations/mission-proofs` | both goals, with no solution | proved here |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
