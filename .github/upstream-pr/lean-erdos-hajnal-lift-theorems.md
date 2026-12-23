## Summary

Proves in Lean the two lift theorems used in the [Erdős–Hajnal purity work](https://github.com/1337isnot1337/solved-conjectures/tree/5d7e65ddfdb79ff458fae6cf380a2a8e0cdd0044/results/erdos-hajnal-lifts). This is a **partial** formalization: the equivalence of purity with the polynomial clique or stable set bound, which is the headline of that result, is not formalized.

- `EHLifts.relaxed_lift_theorem` ([free-lifts.md](https://github.com/1337isnot1337/solved-conjectures/blob/5d7e65ddfdb79ff458fae6cf380a2a8e0cdd0044/results/erdos-hajnal-lifts/free-lifts.md)): for a graph $`H`$ on at least three vertices and a vertex $`v`$, there are $`m`$ and $`N`$ such that any $`N`$ successive relaxed lifts of a graph containing the $`m`$-fold lexicographic power of $`H-v`$ contain an induced copy of $`H`$.
- `EHLifts.iterated_lift_theorem` ([iterated-lifts.md](https://github.com/1337isnot1337/solved-conjectures/blob/5d7e65ddfdb79ff458fae6cf380a2a8e0cdd0044/results/erdos-hajnal-lifts/iterated-lifts.md)): for every finite graph $`H`$ there is $`N`$ such that $`N`$ successive ordinary lifts of any nonempty graph contain an induced copy of $`H`$.

Both follow the written arguments: the pair-replay induction, stabilization and compactness. No theorem is assumed. 28 new modules under `lean/Conjectures/ErdosHajnalLifts/`.

**Not formalized:** [sparse-reduction.md](https://github.com/1337isnot1337/solved-conjectures/blob/5d7e65ddfdb79ff458fae6cf380a2a8e0cdd0044/results/erdos-hajnal-lifts/sparse-reduction.md), which also relies on published results not available here (polynomial Rödl and viral-graph theorems of Bucić, Fox and Pham; Rödl's theorem); effective bounds. The README entry stays in the partial-results section, and its Lean status becomes partial.

## Checks

- `scripts/verify_lean_target.py` on the new root passes: every file in the closure compiles with warnings as errors, every declaration is audited and the kernel replay succeeds.
- Both theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list, and `lean_delta.select` picks delta mode. I did not run the full project audit locally; it is left to CI.
- The status row moves from `docs/lean-status-written.md` to `docs/lean-status.md`; CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `e7623cef6c`. The local repository validators pass, and the comparison of `check_github_math.py` with GitHub's renderer passes on the changed result pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh.
- An agent reviewed the two statements adversarially against the written proofs, including that their hypotheses are satisfiable. It found no defect in the statements; its wording notes are applied. This is not independent human review.

## Search for existing Lean

Coverage of external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package and `integrations/` | Erdős–Hajnal files on other problems only | written here |
| Pinned Mathlib | no lift theorem | written here |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
