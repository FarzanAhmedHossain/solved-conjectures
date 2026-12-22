## Summary

Completes the Lean proof of the [Mazák–Zrubák conjecture on complete graphs minus an edge](https://github.com/1337isnot1337/solved-conjectures/tree/4d70295ea0ca99a1b31014893bef76dfd6a2111f/results/circular-index-complete-minus-edge), Conjecture 2 of arXiv:2603.08822. The 41 existing modules prove Steps 1–4 of the written proof and Lemma 5. The new module proves the rest.

- `index_after_one_deletion`: for every even $`d\ge6`$ and all $`u\ne v`$, the graph $`K_{d+1}`$ minus the edge $`uv`$ has circular chromatic index $`d+1`$. This is the [Prove2Me mission goal](https://github.com/1337isnot1337/solved-conjectures/blob/4d70295ea0ca99a1b31014893bef76dfd6a2111f/integrations/prove2me/missions/circular-index-complete-minus-edge/goal.lean). I checked separately that the theorem proves it with the mission's own definitions.
- `circularChromaticIndex_graph`: the same for every finite vertex type with $`d+1`$ elements, with the repository's definitions.
- `no_staircase_system`: Steps 6–8 as a statement about functions on the natural numbers. The positions of each vertex form a staircase in the table, and two of the staircases are forced to have two common positions.

No step is assumed. In particular the needed direction of Guichard's theorem is proved in the earlier modules.

**Differences from the written proof:** of the boundary statement (B), only the injectivity and the range of the rows are proved and used. In Lemma 7(2) only the rows of the unwrapped vertices are proved, since Step 8 uses no others.

**Not formalized:** the exceptional case $`d=4`$, where the value is $`9/2`$, and the separate results on graphs with several deleted edges. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4d70295ea0ca99a1b31014893bef76dfd6a2111f/results/circular-index-complete-minus-edge/FORMALIZATION.md).

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in about 10 seconds. The imports are narrow, not `import Mathlib`.
- All 10 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (326) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `9e935b7aa5`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. `verify.py` and a kernel replay of the new module with all its local imports pass.
- An agent reviewed the formalization adversarially against the written proof and checked the definitions, the hypotheses and the steps of the final module. It found four wording issues in the documentation and none in the code. Three are corrected on the scope page and in a docstring; the outdated status lines of the result pages are updated here. This is not independent human review.

## Search for existing Lean

Made before writing, partly through the public web pages of the projects.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | the 41 modules for Steps 1–5, the definition of the index and its upper bound | imported |
| `integrations/mission-proofs`, circulant mission | `CirculantBridge.colorable_iff`, which links the mission's definition to the repository's | short proof copied, with credit in the docstring and on the scope page |
| Pinned Mathlib | no circular chromatic index and no Guichard theorem | elementary lemmas used |
| Prove2Me collection and mission page | mission open, no submission shown | its goal is restated and proved |
| OpenAI's collection, TauCeti, CSLib Frontier and PaperLib, as far as the pages could be read | nothing on circular edge colouring | |
| GitHub repository search and web search | circular chromatic numbers of distance graphs, a different subject | not used |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of the final steps.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
