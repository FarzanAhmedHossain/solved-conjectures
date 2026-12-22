## Summary

Completes the Lean proof of [Jeffries's hypertournament theorem](https://github.com/1337isnot1337/solved-conjectures/tree/ca359107116653b9a4e8f3fe0fbc7b507a881224/results/jeffries-hypertournaments). The written theorem gives two face counts for the dice. The count $`g(r)\cdot n!`$ of Conjecture 6.27 was already in Lean. The new module proves the polynomial one.

- `jeffries_conjecture_6_27_polynomial`: there is a function $`C`$ such that for all $`n\ge1`$ and $`r\ge2`$ some $`F`$ with $`0\lt F\le C(r)n^r`$ works for every prescription of weak orders on the groups of two to $`r`$ players. There are $`n`$ dice with $`F`$ faces and pairwise distinct positive labels whose win counts have exactly the prescribed order in every group. $`F`$ is chosen before the prescription.
- `exists_dice_exact_polynomial`: the exact score formula of the written theorem with the same $`F`$. Each layer uses $`n`$ consecutive labels, one per die, and ties in a prescription give equal win counts.
- `short_balance`: the block of $`q^r(r!)^{r-1}`$ layers from Section 2 of the written proof is balanced on every arithmetic progression of layers.

**How it is built:** the older module uses blocks of length $`(q^r r!)^{r-1}`$, which give $`O_r(n^{r(r-1)})`$ faces. The new module restates the layout, the switches and the scores for an abstract balanced block and then supplies the short one. For a fixed polynomial, Prouhet's digit-sum classes average over the slot orders (`sum_perm`). For a fixed slot index, a power of the layer number is expanded in the digits, and the polynomial values at the at most $`r`$ points involved are uniform by interpolation (`monomial_symm`, `sum_coeff`).

**Not formalized:** nothing of the written theorem. The statements count winning face tuples and are not restated in measure-theoretic language. The header of the older module still says that the polynomial bound is not formalized. I left it as it is because a change to an existing module makes CI check the whole Lean package. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ca359107116653b9a4e8f3fe0fbc7b507a881224/results/jeffries-hypertournaments/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 15 seconds. The imports are narrow, not `import Mathlib`.
- All 9 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (120) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module with its imports from this repository pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no error in the statements or proofs. Its remarks were about wording in the module header and on the scope page, which is corrected, and about older pages that this PR updates. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | `JeffriesHypertournaments` has the Prouhet classes, the uniform polynomial values, the share of the maximum and the switches | imported and not changed; declarations that mention its block length are restated |
| Pinned Mathlib | digit expansions, powers of sums, interpolation, Galois fields. No Prouhet partitions, no k-wise or min-wise independent families, no nontransitive dice | used |
| [CSLib Frontier](https://github.com/cslib-community/cslib-frontier) and [TauCeti](https://github.com/TauCetiProject/TauCeti) | an injective linear hash for a small set, and files on secret sharing and Reed–Solomon codes. The folder lists were cut off by the page | not needed |
| PaperLib, OpenAI's collection, Lean Pool, the Prove2Me missions, GitHub repository search and web search, as far as the pages could be read | no Lean proof of the theorem. Universal hash families are formalized in Isabelle | nothing copied |

No external code is copied.

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
