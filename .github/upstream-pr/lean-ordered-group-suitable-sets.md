## Summary

Proves in Lean the written results on [an ordered group without a suitable set](https://github.com/1337isnot1337/solved-conjectures/tree/cfe5047e9a9d6ce915ffb1b356f7a85903c1b5a3/results/ordered-group-suitable-sets). They answer Problem 1.5 in the 1997 survey of Tkachenko, in ZFC.

A subset S of a topological group is suitable if it is discrete, S together with the neutral element is closed, and S generates a dense subgroup. The problem asks whether every linearly orderable topological group has a suitable set.

- The answer is no. There is a linearly ordered abelian group, free of cardinality ℵ₂, that has no suitable set in its order topology. The same holds for every regular cardinal κ ≥ ℵ₂.
- The linear product of κ copies of the integers has a closed subgroup without a suitable set. This answers a question of Sanchis and Tkachenko.
- Shelah's club guessing theorem for points of cofinality ω is proved, not assumed.
- The remarks of the written proof are covered too. The examples on ω₁ have the principle ◇ as a hypothesis, and the example with an ω^ω-base has the hypothesis 𝔟 ≥ ℵ₂, as in the text.

The status is **complete** (✅). No published theorem is assumed. The background facts that these two hypotheses are consistent are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/cfe5047e9a9d6ce915ffb1b356f7a85903c1b5a3/results/ordered-group-suitable-sets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OrderedGroupSuitableSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
