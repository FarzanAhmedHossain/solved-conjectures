## Summary

Proves in Lean that [the Tutte growth rate of regular graphs with few short cycles](https://github.com/1337isnot1337/solved-conjectures/tree/77a8e93d0a4d428fdb5e13e4e4ad307a127b5ba5/results/random-cluster-regular) exists, which is the conjecture of Bencs and Csikvári after their Theorem 1.3, with no assumed theorem. The entry had no Lean work before.

Fix $`d\ge2`$. Along every sequence of simple $`d`$-regular graphs on $`n\to\infty`$ vertices with $`o(n)`$ cycles of each bounded length, $`T_G(x,y)^{1/n}`$ converges to a limit that does not depend on the sequence:

- `universal_limit`: for all $`x\gt0`$, $`y\gt0`$. This is the official goal of the Prove2Me mission `random-cluster-regular`, which follows from it in a scratch file.
- `universal_limit_bridgeless`: for all $`x\ge0`$, $`y\ge0`$ when the graphs are bridgeless, so both axes and the origin are included.

The proof follows the written arguments where it can. For $`(x-1)(y-1)\ge2`$ it replaces the cited Theorem 1.1 of Bencs, Borbényi and Csikvári by a direct two-spin argument, and it obtains the line $`y=1`$ and the case $`d=2`$ without the closed formulas.

**Not formalized:** every explicit formula for the limit away from the origin, and graphs with loops or multiple edges. See the new page [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/77a8e93d0a4d428fdb5e13e4e4ad307a127b5ba5/results/random-cluster-regular/FORMALIZATION.md). The entry is marked ✅ because the existence question is settled; if you read the entry as also claiming the formulas, Partial would be the alternative.

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- All 6 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with new Lean files only. I did not run the full project audit or the kernel replay of the registered tree locally; they are left to CI.
- The README entry keeps its rank (41) and changes from ⬜ to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `771568fb60`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the new module passes.
- An agent reviewed the formalization adversarially against the written proof and compared the definitions and statements with the source paper and recompiled every file. A second pass covered the axis results. It found no defect in the theorems; its wording notes are fixed. It also proved in a scratch file that the sequences assumed by the theorems exist for every degree. This is not independent human review.

## Search for existing Lean

Made before writing. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | no Tutte polynomial or random-cluster development | written here |
| Pinned Mathlib | no Tutte polynomial seen; tree and degree lemmas | lemmas imported |
| Web search | the analytic papers and a mention of unfinished matroid work, no usable proof | nothing copied |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
