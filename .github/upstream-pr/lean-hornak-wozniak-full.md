## Summary

Proves both [Horňák–Woźniak conjectures](https://github.com/1337isnot1337/solved-conjectures/tree/6cb76194d22a6701160008d038cd763f6b38a5ac/results/hornak-wozniak) in Lean, with no assumed theorem. The existing modules covered partitions with a large part, two consecutive sizes and one smaller extra part. The case where every part is small and the four-arm case were open.

- `admissible_tripods`: if the five arithmetic tests hold for $`2\le a\le b\le c`$ at every index up to $`a+b-2`$, the tripod with these arm orders is arbitrarily vertex decomposable. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/6cb76194d22a6701160008d038cd763f6b38a5ac/integrations/prove2me/missions/hornak-wozniak/goal.lean).
- `admissible_four_arms`: the same for the four-arm tree with one more arm of a single edge, when both arm sequences pass the tests. This is the [companion statement](https://github.com/1337isnot1337/solved-conjectures/blob/6cb76194d22a6701160008d038cd763f6b38a5ac/integrations/prove2me/missions/hornak-wozniak/admissible-four-arms.lean).
- `avd_trees_with_prescribed_arm`: the [existence theorem](https://github.com/1337isnot1337/solved-conjectures/blob/6cb76194d22a6701160008d038cd763f6b38a5ac/results/hornak-wozniak/EXISTENCE.md), which gives both kinds of trees for every prescribed shortest regular arm.
- `avd_tripod_of_threeTests` and `avd_four_arms_of_threeTests`: tests 1, 2 and 5 suffice.

I checked separately that the module proves both mission statements with the mission's own definitions.

**Proof:** the written proof quotes the reduction to parts of nearly equal size from Barth and coauthors. Here a reduction of this kind is proved. It repeatedly moves a small and a largest part one step towards each other, or merges two small parts. Each step turns a packing of the new list into one of the old list. The lists that remain are handled by the existing modules and a short argument for two arms.

**Not formalized:** the quoted reductions as separate equivalences, the necessity of tests 1, 2 and 5, and the asymptotic size of the smallest trees in the existence theorem. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6cb76194d22a6701160008d038cd763f6b38a5ac/results/hornak-wozniak/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 17 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (306) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py`, the optional `verify_symbolic.py` and a kernel replay of the new module with all its local imports pass.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found three inexact descriptions in comments and on the scope page, which are corrected, and no defect in the code. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | 38 `Hornak*` modules: graph realization, two sizes, one smaller extra part, large parts, merging | those that fit are imported |
| Pinned Mathlib | nothing on decomposable trees | basic lemmas used |
| Prove2Me mission files and first page of the collection | both statements, unproved | restated and proved |
| PaperLib, TauCeti, CSLib Frontier, OpenAI's collection, Lean Pool | nothing on partitions of trees into connected parts of given sizes in the parts that could be read; several lists are cut off | not used |
| GitHub repository search, web search | no Lean formalization | |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
