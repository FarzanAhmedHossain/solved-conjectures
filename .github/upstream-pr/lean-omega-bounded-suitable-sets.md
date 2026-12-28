## Summary

Proves in Lean the written results on [an ω-bounded group without a suitable set](https://github.com/1337isnot1337/solved-conjectures/tree/781b05128bc0bbf0f98b009ca6a9ef4f700cf94d/results/omega-bounded-suitable-sets). They answer Problems 2.3 and 2.4 in the 1997 survey of Tkachenko, in ZFC.

A subset S of a topological group is suitable if it is discrete, S together with the neutral element is closed, and S generates a dense subgroup. A space is ω-bounded if the closure of every countable subset is compact.

- There is an ω-bounded Hausdorff group G of cardinality 𝔠, in which every element has order at most two, such that no power of G with a nonempty exponent has a suitable set.
- The same group has a closed subgroup N such that N and G/N have suitable sets. So having a suitable set is not preserved by extensions. This gives a negative answer to Problem 3.1 for this class of groups and to Question 5.10 on paratopological groups.
- The coherent sequence of finite-to-one functions on ω₁ that the written proof quotes as standard is proved.

The status is **complete** (✅). No published theorem is assumed. The module imports `EGHShelahGraphAvoidance`, which is already on `main`, for the type ω₁. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/781b05128bc0bbf0f98b009ca6a9ef4f700cf94d/results/omega-bounded-suitable-sets/FORMALIZATION.md).

## Difference from the written proof

One closure argument replaces Fodor's lemma, and the functionals in the last step are constructed directly.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OmegaBoundedSuitableSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
