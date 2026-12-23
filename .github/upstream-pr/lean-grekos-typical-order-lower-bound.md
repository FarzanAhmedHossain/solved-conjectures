## Summary

Proves in Lean the lower-bound construction of [Grekos's typical order problem](https://github.com/1337isnot1337/solved-conjectures/tree/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order), so that $`S(3)=5`$ holds for subsets of $`\mathbb N`$ with no assumed theorem. Before this, the upper bound was proved and the construction entered only as a hypothesis (`S_three_eq_five_of_lowerBoundBasis`).

`GrekosTypicalOrder.S_three_eq_five`: $`S(3)=5`$, and some set $`A\subseteq\mathbb N`$ of order at most three has typical order exactly five. The proof formalizes the written argument of [lower.md](https://github.com/1337isnot1337/solved-conjectures/blob/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order/lower.md), [pairs.md](https://github.com/1337isnot1337/solved-conjectures/blob/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order/pairs.md), [gap.md](https://github.com/1337isnot1337/solved-conjectures/blob/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order/gap.md) and [finite.md](https://github.com/1337isnot1337/solved-conjectures/blob/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order/finite.md): a stage invariant with richness for all moduli coprime to a base, thinning by a compactness argument, a change of modulus, and a finite family of labels whose uniqueness and omission properties are proved as identities of formal forms and then realized numerically.

- The Prove2Me mission target `Prove2MeGrekosConstruction.infinitely_many_deletions` follows from `S_three_eq_five` by unfolding, in a scratch file.
- 86 new modules under `lean/Conjectures/GrekosTypicalOrder/`. The root file is unchanged.
- The design differs from the written proof in places: the richness invariant has a threshold depending on the modulus, and the modulus of each new stage is a power of a prime above everything earlier. These were needed to make the invariant re-establishable; they are described in [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0924a57db54aa9e3378f11295d269aa92d18b14c/results/grekos-typical-order/FORMALIZATION.md).

**Not formalized:** the reduction from sets of integers bounded below to subsets of $`\mathbb N`$, and the extension to infinite abelian groups. The README entry moves from 🟡 to ✅ because the statement of the Prove2Me mission and of the Lean upper bound is for subsets of $`\mathbb N`$; if you read the entry as also claiming the integer and group versions, 🟡 would be the alternative.

## Checks

- `lake build` of the new module succeeds under the default lakefile (`-M4500`) in a few minutes for the 86 new modules. The imports are narrow, not `import Mathlib`.
- All 2 audited theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The five root modules are imported in `lean/Conjectures.lean` and all modules are registered in `lean/ProofAudit.lean` (two audited theorems) and `scripts/verify_lean.sh`, by appending at the end of each list. `lean_delta.select` picks delta mode, with 86 new Lean files. I did not run the full project audit locally; it is left to CI.
- The README entry keeps its rank (96) and changes from 🟡 to ✅. Its status row in `docs/lean-status.md`, CONTENTS, the result pages, the verification guide and HISTORY are updated.
- The branch is cut from upstream `main` at `3936c8bb67`. The local repository validators pass. The comparison of `check_github_math.py` with GitHub’s renderer passes on the changed scope page; CI repeats it for the other changed pages. Lean PRs append to the same lists, so when several are open, whichever merges later will need a refresh. A kernel replay of the import closures of the five root modules passes. Every new file also compiles with warnings as errors.
- An agent reviewed the formalization adversarially against the written proof and read the whole Lean file. It found no defect in the theorem; its wording notes are fixed. This is not independent human review.

## Search for existing Lean

Made before writing. Coverage of the external libraries was incomplete.

| Searched | Found | Decision |
| --- | --- | --- |
| Shared package | only the root `GrekosTypicalOrder.lean` with the upper bound | reused |
| Pinned Mathlib | no additive basis or typical order development | written here |
| Web search | the source papers, no Lean proof | nothing copied |

Duplicate check: upstream `main`, `research` and the open PRs contain no other Lean proof of this theorem.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
