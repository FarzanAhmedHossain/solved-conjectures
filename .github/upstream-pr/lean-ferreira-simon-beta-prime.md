## Summary

Adds a complete Lean proof of [Ferreira and Simon's beta-prime conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/122b9bc490bd6cdb65f03073c105eb0ed78100df/results/ferreira-simon-beta-prime), Conjecture 1 of arXiv:2108.09244, for every $`a\gt0`$ and $`0\lt b\lt1/2`$.

- `self_convolution`: the sum of two independent beta-prime variables with parameters $`a,b`$ has the law of $`X\,(1+\sqrt{U/V})`$. Here $`X`$, $`U`$ and $`V`$ are independent, $`X`$ is beta-prime with parameters $`2a,b`$, $`U`$ is beta with parameters $`a,1/2`$, and $`V`$ is beta with parameters $`b,1/2-b`$. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/122b9bc490bd6cdb65f03073c105eb0ed78100df/integrations/prove2me/missions/ferreira-simon-beta-prime-convolution/goal.lean). I checked separately that the theorem proves it with the mission's own definitions.
- `laws_isProbabilityMeasure`: the four laws are probability measures. `isProbabilityMeasure_betaPrime` and `isProbabilityMeasure_beta` prove this for all positive parameters.

**Differences from the written proof:** both compare the moments of order $`-t`$ for $`0\lt t\lt2a`$. The written proof evaluates them with hypergeometric transformations from the DLMF. The Lean proof uses no hypergeometric function. It writes the moments as integrals over the real line in logarithmic coordinates and compares them with gamma integrals, Tonelli's theorem, a Gaussian mixture formula for the exponential and the duplication formula. It then proves that the moments determine the law.

**Not formalized:** the explicit $`{}_3F_2`$ formulas for the Mellin transforms. Conjectures 2 and 3 of the source are not part of this result. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/122b9bc490bd6cdb65f03073c105eb0ed78100df/results/ferreira-simon-beta-prime/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 4 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (256) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md` (moved from `docs/lean-status-written.md`), CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module pass.
- An agent reviewed the formalization adversarially against the written proof and read the proof. It found no issues. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | no beta-prime law and no form of the theorem | |
| Pinned Mathlib | gamma and beta integrals, the duplication formula and complex moment generating functions, no beta-prime law | used |
| `integrations/mission-proofs`, submission `b1834127-f32b-445f-a9e6-a8c300a23868` by `@soup`, Apache 2.0 | uniqueness of a positive law from its moments of order $`s`$, $`0\lt s\lt1`$ | seven private declarations copied, with credit in the module and on the scope page |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) | the beta-prime law and its moments, the Macdonald integral, some quadratic transformations, for another Lean version. Nothing on sums in the files read | not copied; proved directly |
| PaperLib, OpenAI's collection, Lean Pool, Prove2Me collection, GitHub repository search, web search | nothing found; several of these pages show only part of their lists | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
