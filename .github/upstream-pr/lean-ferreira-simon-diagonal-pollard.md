## Summary

Completes the Lean proof of [Ferreira and Simon's diagonal Mittag-Leffler conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/5ccd1c9ba25c19d010373436f2258577fdd1487b/results/ferreira-simon-diagonal), Remark 5(b) of arXiv:2512.04940. The existing module proves it under the hypothesis `PollardRepresentation`. The new module proves that hypothesis.

- `diagonal_strictMono`: $`a\mapsto E_{a,a}(-1)`$ is strictly increasing on $`(0,1)`$. `strict_increase` is the same statement in the form of the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/5ccd1c9ba25c19d010373436f2258577fdd1487b/integrations/prove2me/missions/ferreira-simon-diagonal/goal.lean). I checked separately that it proves the goal with the mission's own definition.
- `pollard_formula`: $`E_a(-x^a)=\int_0^\infty e^{-xr}g_a(r)\,dr`$ for $`0\lt a\lt1`$ and every $`x\ge0`$, with the explicit density $`g_a`$.
- `diagonal_tendsto_zero` and `diagonal_tendsto_exp_neg_one`: the limits $`0`$ and $`1/e`$ at the two ends of the interval.

**Proof of Pollard's formula:** the written proof cites it. In Lean, Cauchy's theorem on rectangles gives $`\int_0^\infty g_a(r)/(s+r)\,dr=s^{a-1}/(s^a+1)`$. For $`s\gt1`$ this is also the Laplace transform of $`x\mapsto E_a(-x^a)`$, and a uniqueness theorem for continuous functions gives the formula.

**Not formalized:** the bound for the crossing point at the end of Section 5, which also uses two results of the source paper. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5ccd1c9ba25c19d010373436f2258577fdd1487b/results/ferreira-simon-diagonal/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 11 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (311) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module with its local imports passes.
- An agent reviewed the formalization adversarially against the written proof and checked the statements, hypotheses and definitions. It reported two outdated status sentences on the result pages, which this PR updates, and no issue in the module. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `FerreiraSimonDiagonal` has the strict comparison and the conditional theorem | imported |
| Pinned Mathlib | Cauchy's theorem on rectangles, Gamma integrals and complex moment generating functions, no Mittag-Leffler function | used |
| `integrations/mission-proofs`, submission `b1834127-f32b-445f-a9e6-a8c300a23868` by `@soup`, Apache 2.0 | uniqueness of a measure from its generating function on an interval | one lemma adapted, with credit in the module and on the scope page |
| [TauCeti](https://github.com/TauCetiProject/TauCeti) and PaperLib, as far as the folder pages could be read | the Laplace transform of the Mittag-Leffler series, no Pollard density | not copied; proved directly |
| [mittag-leffler-zeros-lean](https://github.com/IOK71/mittag-leffler-zeros-lean) | a Stieltjes representation for orders between 2 and 6, not in $`(0,1)`$ | not used |
| OpenAI's collection, Lean Pool, Prove2Me collection, GitHub repository search, web search | nothing found; several of these pages show only part of their lists | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
