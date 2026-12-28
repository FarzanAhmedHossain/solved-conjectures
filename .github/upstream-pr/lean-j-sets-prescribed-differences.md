## Summary

Proves in Lean the written results on [prescribed differences of J-sets](https://github.com/1337isnot1337/solved-conjectures/tree/e5819ed4409aa8ec87504ee8fa0a6c220aca3b11/results/j-sets-prescribed-differences), for sets of positive integers.

- A thick set is the difference set of a J-set if and only if it is IP*. It is the difference set of a combinatorially rich (CR) set if and only if it is IP_r* for some r.
- There is a C-set with arbitrarily small reciprocal sum for which no index bound works even for two sequences. So a J-set need not be a CR set, which answers the cited questions.
- The criterion of PATTERNS.md for C-sets and essential CR sets is proved in both directions, with its two examples.
- A multiplicative example of the same kind is added.

The status is **complete** (✅) for both written proofs, with no published theorem assumed. Partition regularity of J-sets and CR sets, which the text cites, is proved from the Hales–Jewett theorem in Mathlib. General semigroups are not treated. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e5819ed4409aa8ec87504ee8fa0a6c220aca3b11/results/j-sets-prescribed-differences/FORMALIZATION.md).

## Difference from the written proof

The uniform bound for CR sets uses a limit along an ultrafilter instead of a tree of colorings. Part 3 of the main theorem is deduced from the pattern criterion.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.JSetsPrescribedDifferences` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
